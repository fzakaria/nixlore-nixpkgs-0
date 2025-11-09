From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sun, 09 Nov 2025 18:37:27 +0000
Message-ID: <460095.rc2508243591@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#discussion_r2508243591
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pg_search/package.nix b/pkgs/by-name/pg/pg_search/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [
> +    cargo-pgrx_0_15_0
> +    rustfmt
> +  ];
> +
> +  PGRX_PG_SYS_SKIP_BINDING_REWRITE = "1";
> +
> +  doCheck = false;

I assume this is a product of doing this on darwin only, where tests with postgresql are hard/impossible right now. Please see whether these can be run for Linux (should be included when moving to `buildPgrxExtension` anyway, IIRC).
