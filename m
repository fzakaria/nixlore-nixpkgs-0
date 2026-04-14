From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Tue, 14 Apr 2026 19:20:52 +0000
Message-ID: <506489.rc3081858144@nixpkgs.nixlore.dev>
In-Reply-To: <506489.rc3051776622@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev> <506489.rc3051776622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#discussion_r3081858144
X-GitHub-Login: Ai-Ya-Ya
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

I was just following `libtorch-ffi`'s example, but I deleted them and tests worked. I guess these locations are "standard" enough for `librarySystemDepends` to catch it.
