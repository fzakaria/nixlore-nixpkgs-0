From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 03 Nov 2025 11:39:26 +0000
Message-ID: <445672.rc2486183883@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2483933249@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2483933249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2486183883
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

I'll defer to @sternenseemann on this one. I am happy with the remainder of the PR, I think, but am really unsure about the last commit.
