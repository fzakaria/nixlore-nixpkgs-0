From: "kinkou" <kinkou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 16:37:01 +0000
Message-ID: <520706.rc3253127579@nixpkgs.nixlore.dev>
In-Reply-To: <520706.rc3252439471@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.rc3252439471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3253127579
X-GitHub-Login: kinkou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +    cat > /tmp/duckdb-httpfs.cmake <<EOF
> +    duckdb_extension_load(httpfs
> +      SOURCE_DIR ${finalAttrs.httpfsSrc}
> +      EXTENSION_VERSION v${finalAttrs.duckdbVersion}
> +    )
> +    EOF
> +  '';

Good point. Replaced with `writeText` and moved closer to where it is applied.
