From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Wed, 14 Jan 2026 17:51:30 +0000
Message-ID: <479902.rc2691460932@nixpkgs.nixlore.dev>
In-Reply-To: <479902.patch.18b7ec148d76@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev> <479902.patch.18b7ec148d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#discussion_r2691460932
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -20,7 +20,9 @@ let
>    isCross = stdenv.buildPlatform != stdenv.hostPlatform;
>  
>    crossSupport = rec {
> -    emulator = stdenv.hostPlatform.emulator buildPackages;
> +    emulator =
> +      lib.optionalString stdenv.hostPlatform.isWindows "WINEPREFIX=$TMP "
> +      + stdenv.hostPlatform.emulator buildPackages;

Feels quite odd to add this to `emulator`. Should we just do a conditional `export WINEPREFIX="$TMP"` earlier in the wrapper script?
