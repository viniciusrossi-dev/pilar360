-- Espelho dos posts do Instagram exibido no blog (seção "Do nosso Instagram").
-- Aplicada no Supabase em 05/12/2026.
create table public.instagram_post (
  id serial primary key,
  titulo text not null,
  tipo text not null default 'post' check (tipo in ('post','reel')),
  permalink text not null unique,
  imagem_url text not null,
  publicado_em date not null,
  ativo boolean not null default true,
  created_at timestamptz default now()
);
alter table public.instagram_post enable row level security;
create policy instagram_post_select on public.instagram_post for select to public using (ativo = true);
create policy instagram_post_select_admin on public.instagram_post for select to authenticated using (true);
create policy instagram_post_insert on public.instagram_post for insert to authenticated with check (true);
create policy instagram_post_update on public.instagram_post for update to authenticated using (true);
create policy instagram_post_delete on public.instagram_post for delete to authenticated using (true);
