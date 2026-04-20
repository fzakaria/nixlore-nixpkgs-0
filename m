From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Mon, 20 Apr 2026 13:02:00 +0000
Message-ID: <506489.rc3110806985@nixpkgs.nixlore.dev>
In-Reply-To: <506489.patch.85b05720d343@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev> <506489.patch.85b05720d343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#discussion_r3110806985
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2106,6 +2115,11 @@ with haskellLib;
>      ];
>    }) super.duckdb-ffi;
> 
> +  # 2026-03-30: too strict bounds on quickcheck <=2.15
> +  # https://github.com/Tritlo/duckdb-haskell/pull/10
> +  # TODO: remove after PR is merged
> +  duckdb-simple = doJailbreak super.duckdb-simple;

This also removes the constraint on `duckdb-ffi` which wants 0.1.5 to match duckdb 1.5.0. Given that duckdb-simple 0.1.5.* claims to add support for duckdb 1.5.0, it seems to me that we can no longer downgrade it.
