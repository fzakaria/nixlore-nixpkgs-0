From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Thu, 16 Apr 2026 20:23:53 +0000
Message-ID: <506489.rc3096156720@nixpkgs.nixlore.dev>
In-Reply-To: <506489.r4124191567@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev> <506489.r4124191567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#discussion_r3096156720
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2246,6 +2246,10 @@ builtins.intersectAttrs super {
>          }
>        );
>  
> +  duckdb-ffi = overrideCabal (drv: {
> +    librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [ pkgs.duckdb ];
> +  }) super.duckdb-ffi;
> +

This is completely unnecessary. The dependency is already tracked by Nix.
