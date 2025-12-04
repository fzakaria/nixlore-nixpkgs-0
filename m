From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Thu, 04 Dec 2025 01:46:56 +0000
Message-ID: <445672.rc2587143012@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2573599721@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2573599721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2587143012
X-GitHub-Login: alexfmpe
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

This is one package I know of where *the executable* uses TH, so I was using it as a sanity check. 
Haven't found a case where TH libs work but an executable doesn't so I don't feel strongly about it.
