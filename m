From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sat, 01 Nov 2025 22:47:37 +0000
Message-ID: <445672.rc2483983747@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2483933249@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2483933249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2483983747
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -639,7 +639,7 @@ stdenv.mkDerivation (
>        "--with-ffi-includes=${targetLibs.libffi.dev}/include"
>        "--with-ffi-libraries=${targetLibs.libffi.out}/lib"
>      ]
> -    ++ lib.optionals (targetPlatform == hostPlatform && !enableNativeBignum) [
> +    ++ lib.optionals (!enableNativeBignum && !targetPlatform.isGhcjs && !targetPlatform.isWasm) [
>        "--with-gmp-includes=${targetLibs.gmp.dev}/include"
>        "--with-gmp-libraries=${targetLibs.gmp.out}/lib"

Oh hmmm.
Well, there's `pkgsStatic.haskell.packages.native-bignum` so it's not the case that `static -> gmp` but maybe we should add add `|| isStatic` to the default of `enableNativeBignum` so that `static -> !gmp` unless you go out of your way to toggle it in?
Or we could add an assert if we want to prevent the problematic licensing situation and you need to fork nixpkgs?
