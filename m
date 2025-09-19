From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Fri, 19 Sep 2025 18:55:27 +0000
Message-ID: <444249.rc2364145233@nixpkgs.nixlore.dev>
In-Reply-To: <444249.rc2362460446@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev> <444249.rc2362460446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#discussion_r2364145233
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -108,11 +105,7 @@ in
> [...]
>        ghc96 = compiler.ghc967;
>        ghc984 = callPackage ../development/compilers/ghc/9.8.4.nix {
> -        bootPkgs =
> -          if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isMusl then
> -            bb.packages.ghc984Binary
> -          else
> -            bb.packages.ghc963Binary;
> +        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc948 else bb.packages.ghc984Binary;

Feels odd to explicitly remove the conditional if we know it would build like that. If we decide we don't need i686, then we should probably just remove the bindist entirely?
