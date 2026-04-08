From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Wed, 08 Apr 2026 13:49:16 +0000
Message-ID: <506489.rc3051776622@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#discussion_r3051776622
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2243,6 +2243,14 @@ builtins.intersectAttrs super {
>          }
>        );
>  
> +  duckdb-ffi = overrideCabal (drv: {
> +    librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [ pkgs.duckdb ];
> +    configureFlags = (drv.configureFlags or [ ]) ++ [
> +      "--extra-include-dirs=${lib.getDev pkgs.duckdb}/include"
> +      "--extra-lib-dirs=${pkgs.duckdb}/lib"

I doubt these flags are actually necessary.
