From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sun, 17 May 2026 09:19:42 +0000
Message-ID: <520706.rc3254372392@nixpkgs.nixlore.dev>
In-Reply-To: <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev> <520706.patch.56614748bef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#discussion_r3254372392
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix b/pkgs/servers/sql/postgresql/ext/pg_duckdb.nix
> @@ -88,6 +89,10 @@ postgresqlBuildExtension (finalAttrs: {
>        "PG_CONFIG=${postgresql.pg_config}/bin/pg_config"
>        "DUCKDB_VERSION=v${finalAttrs.duckdbVersionFull}"
>        "EXTENSION_CONFIGS=${httpfsCmake};../pg_duckdb_extensions.cmake"
> +    ]
> +    # Needed to build httpfs extension on Darwin
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      "LDFLAGS_SL=-Wl,-undefined,dynamic_lookup"
>      ];

This requires more of an explanation than just "needed to build httpfs". Why is this happening and why is this the correct solution?

I also found https://github.com/duckdb/pg_duckdb/issues/943, which seems like it could be related. So maybe that's a better fix.
