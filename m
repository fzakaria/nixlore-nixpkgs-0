From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: more pkgsCross.ucrt64 fixes
Date: Mon, 06 Oct 2025 02:34:33 +0000
Message-ID: <449004.rc2404822663@nixpkgs.nixlore.dev>
In-Reply-To: <449004.patch.b83fdf6232a0@nixpkgs.nixlore.dev>
References: <449004@nixpkgs.nixlore.dev> <449004.patch.b83fdf6232a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449004#discussion_r2404822663
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1224,7 +1224,6 @@ with haskellLib;
>    Cabal-ide-backend = dontCheck super.Cabal-ide-backend;
>  
>    # This package can't be built on non-Windows systems.
> -  Win32 = overrideCabal (drv: { broken = !pkgs.stdenv.hostPlatform.isCygwin; }) super.Win32;

According to https://gitlab.haskell.org/ghc/ghc/-/wikis/commentary/libraries/version-history this has long been a boot package on windows. Since we can't build it elsewhere anyway I left it as `Win32 = null;`
