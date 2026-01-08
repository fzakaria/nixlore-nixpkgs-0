From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Thu, 08 Jan 2026 09:18:24 +0000
Message-ID: <477892.rc2671558681@nixpkgs.nixlore.dev>
In-Reply-To: <477892.patch.42d451bd1fc0@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev> <477892.patch.42d451bd1fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#discussion_r2671558681
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_search.nix b/pkgs/servers/sql/postgresql/ext/pg_search.nix
> @@ -0,0 +1,107 @@
> [...]
> +  meta = {
> +    description = "Transactional Elasticsearch alternative as a PostgreSQL extension";
> +    homepage = "https://paradedb.com";
> +    changelog = "https://github.com/paradedb/paradedb/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = [ lib.maintainers.lucperkins ];
> +    # https://github.com/paradedb/paradedb/blob/v0.21.0/pg_search/Cargo.toml#L14-L18
> +    broken = lib.versionOlder postgresql.version "14" || lib.versionAtLeast postgresql.version "19";

Imho it makes no sense to mark it as broken for a version that has not been released, yet.


```suggestion
    broken = lib.versionOlder postgresql.version "14";
```
