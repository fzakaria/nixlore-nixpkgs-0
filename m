From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 30 Nov 2025 11:31:27 +0000
Message-ID: <445672.rc2573599721@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.87ba7fbcb171@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.87ba7fbcb171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2573599721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -1259,9 +1259,6 @@ builtins.intersectAttrs super {
>        '';
>      }) (addBuildTool pkgs.buildPackages.makeWrapper super.cut-the-crap);
>  
> -  # Compiling the readme throws errors and has no purpose in nixpkgs
> -  aeson-gadt-th = disableCabalFlag "build-readme" super.aeson-gadt-th;
> -

This change doesn't make sense to me. Building the readme is still not required and we have plenty of other packages to build to verify that TH works, right?
