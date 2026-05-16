From: "kinkou" <kinkou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 16:38:14 +0000
Message-ID: <520706.rc3253129076@nixpkgs.nixlore.dev>
In-Reply-To: <520706.rc3252440502@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.rc3252440502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3253129076
X-GitHub-Login: kinkou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +  '';
> +
> +  # To find out DUCKDB_VERSION (which sets OVERRIDE_GIT_DESCRIBE), run `git describe --tags --long --match "v*.*.*"`
> +  # in pg_duckdb/third_party/duckdb (make sure that submodules are checked out)
> +  makeFlags = [
> +    "DUCKDB_BUILD=ReleaseStatic"
> +    "PG_CONFIG=${postgresql.pg_config or postgresql}/bin/pg_config"
> +    "DUCKDB_VERSION=v${finalAttrs.duckdbVersion}-0-gd1dc88f950"

Moved to an attribute and supplied with a clearer comment on how to obtain it (for the future us).
