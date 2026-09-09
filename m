From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xgboost: modernize, remove use of `cudatoolkit`
Date: Wed, 09 Sep 2026 13:56:59 +0000
Message-ID: <561363.rc3969254653@nixpkgs.nixlore.dev>
In-Reply-To: <561363.patch.4d8ed510d517@nixpkgs.nixlore.dev>
References: <561363@nixpkgs.nixlore.dev> <561363.patch.4d8ed510d517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561363#discussion_r3969254653
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
> @@ -28,9 +28,7 @@ let
> [...]
>    # #226165 rewrites cudaStdenv
> -  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
> -  # Ensures we don't use the stdenv value by accident.
> -  stdenv = throw "Use effectiveStdenv instead of stdenv in xgboost derivation.";
> +  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
>  in
>  
>  effectiveStdenv.mkDerivation rec {

Can you switch to `finalAttrs` as well pls?
