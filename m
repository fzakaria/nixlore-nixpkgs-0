From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: elaborate error when cross compiling hadrian ghcs
Date: Mon, 21 Jul 2025 13:27:36 +0000
Message-ID: <427133.rc2219218166@nixpkgs.nixlore.dev>
In-Reply-To: <427133.rc2219104168@nixpkgs.nixlore.dev>
References: <427133@nixpkgs.nixlore.dev> <427133.rc2219104168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427133#discussion_r2219218166
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -346,7 +346,8 @@ assert !enableNativeBignum -> gmp != null;
>  assert stdenv.buildPlatform == stdenv.hostPlatform || stdenv.hostPlatform == stdenv.targetPlatform;
>  
>  # It is currently impossible to cross-compile GHC with Hadrian.
> -assert stdenv.buildPlatform == stdenv.hostPlatform;
> +assert lib.assertMsg (stdenv.buildPlatform == stdenv.hostPlatform)
> +  "GHC >= 9.6 can't be cross-compiled. If you meant to build a cross-compiling GHC, use `buildPackages`.";

Makes sense!
