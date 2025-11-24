From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 24 Nov 2025 21:24:10 +0000
Message-ID: <445672.rc2557765092@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2483933249@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2483933249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2557765092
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

Adopted the suggestion in latest rebase

> Would need some blaming to figure out why this was added originally.

Added long ago with https://github.com/NixOS/nixpkgs/commit/398ac54593d1a1300f63d3a6d4869f66126b9e86#diff-240615864f2c3fd2d8493ca573d9ae7b5d4ff661196ca50111694ca2f21d7a74R106

@Ericson2314 do you still remember why? Maybe it's a leftover a-la https://github.com/NixOS/nixpkgs/pull/26799#discussion_r123865938 ?

> We did you end up enabling the flag again? Does this solve a specific problem?

Added to commit message the error that happens without this change.
