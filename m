From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 07:17:29 +0000
Message-ID: <520706.rc3252431367@nixpkgs.nixlore.dev>
In-Reply-To: <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3252431367
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +    EOF
> +  '';
> +
> +  # To find out DUCKDB_VERSION (which sets OVERRIDE_GIT_DESCRIBE), run `git describe --tags --long --match "v*.*.*"`
> +  # in pg_duckdb/third_party/duckdb (make sure that submodules are checked out)
> +  makeFlags = [
> +    "DUCKDB_BUILD=ReleaseStatic"
> +    "PG_CONFIG=${postgresql.pg_config or postgresql}/bin/pg_config"

Might have been needed for downstream packaging to support multiple Nixpkgs versions, but not anymore in Nixpkgs itself, I believe:

```suggestion
    "PG_CONFIG=${postgresql.pg_config}/bin/pg_config"
```
