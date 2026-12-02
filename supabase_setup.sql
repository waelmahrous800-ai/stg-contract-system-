-- Run this entire script in Supabase Dashboard > SQL Editor.
create table if not exists public.stg_workspace (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{"customers":[],"contracts":[]}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.stg_workspace enable row level security;
drop policy if exists "Users can read their own STG workspace" on public.stg_workspace;
drop policy if exists "Users can insert their own STG workspace" on public.stg_workspace;
drop policy if exists "Users can update their own STG workspace" on public.stg_workspace;
create policy "Users can read their own STG workspace" on public.stg_workspace for select to authenticated using (auth.uid() = user_id);
create policy "Users can insert their own STG workspace" on public.stg_workspace for insert to authenticated with check (auth.uid() = user_id);
create policy "Users can update their own STG workspace" on public.stg_workspace for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
