From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sat, 01 Nov 2025 21:32:06 +0000
Message-ID: <445672.rc2483933249@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2483933249
X-GitHub-Login: wolfgangwalther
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

Doesn't that imply gmp for static? Would that be a problem because of license?
