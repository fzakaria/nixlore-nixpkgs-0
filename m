From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Sat, 30 Aug 2025 19:42:02 +0000
Message-ID: <436566.rc2312078524@nixpkgs.nixlore.dev>
In-Reply-To: <436566.patch.19f9395572cf@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev> <436566.patch.19f9395572cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#discussion_r2312078524
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/documentdb.nix b/pkgs/servers/sql/postgresql/ext/documentdb.nix
> @@ -74,17 +74,17 @@ postgresqlBuildExtension (finalAttrs: {
> [...]
>      '';
>  
> +  requiredExtensions = [
> +    "rum"
> +    "pg_cron"
> +    "pgvector"
> +    "postgis"
> +  ];

Instead of passing these as strings, you can actually pass packages. You can just add `rum`, `pg_cron` etc. to the function arguments at the top of the file. Similar to other package sets.

Maybe we should call this `requires = ...`, similar to how the field in `.control` files is called: https://www.postgresql.org/docs/current/extend-extensions.html#EXTEND-EXTENSIONS-FILES-REQUIRES - because that's essentially what it represents.
