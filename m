From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sat, 17 Jan 2026 22:27:58 +0000
Message-ID: <445672.rc2701752420@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2581468262@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2581468262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2701752420
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -636,7 +636,7 @@ stdenv.mkDerivation (
>        "--with-ffi-includes=${targetLibs.libffi.dev}/include"
>        "--with-ffi-libraries=${targetLibs.libffi.out}/lib"
>      ]
> -    ++ lib.optionals (targetPlatform == hostPlatform && !enableNativeBignum) [
> +    ++ lib.optionals (!enableNativeBignum) [

https://github.com/NixOS/nixpkgs/pull/481162
