From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow configuring gmp when cross compiling
Date: Sun, 18 Jan 2026 15:19:39 +0000
Message-ID: <481162.rc2702498847@nixpkgs.nixlore.dev>
In-Reply-To: <481162.rc2702293679@nixpkgs.nixlore.dev>
References: <481162@nixpkgs.nixlore.dev> <481162.rc2702293679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481162#discussion_r2702498847
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -50,7 +50,9 @@
>    # If enabled, GHC will be built with the GPL-free but slightly slower native
>    # bignum backend instead of the faster but GPLed gmp backend.
>    enableNativeBignum ?
> -    !(lib.meta.availableOn stdenv.hostPlatform gmp && lib.meta.availableOn stdenv.targetPlatform gmp)
> +    !(lib.meta.availableOn stdenv.hostPlatform gmp)
> +    || !(lib.meta.availableOn stdenv.targetPlatform gmp)
> +    || stdenv.targetPlatform.isStatic

I don't have a strong opinion myself. I did it this way based on https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2553884343 but whatever consensus you guys reach works for me. 
Current status is that we don't allow gmp for static builds because they're considered cross. More specifically, we allow `enableNativeBignum` but then skip the `--with-gmp` flags, so this seemed like the smallest relaxing of constraints that made it consistent and caused static TH to build
