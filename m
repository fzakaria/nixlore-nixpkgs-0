From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sirius: remove cudaPackages.cudatoolkit
Date: Wed, 24 Jun 2026 22:57:55 +0000
Message-ID: <534828.rc3470794518@nixpkgs.nixlore.dev>
In-Reply-To: <534828.rc3470785889@nixpkgs.nixlore.dev>
References: <534828@nixpkgs.nixlore.dev> <534828.rc3470785889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534828#discussion_r3470794518
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cp2k/package.nix b/pkgs/by-name/cp/cp2k/package.nix
> @@ -158,7 +158,10 @@ stdenv.mkDerivation (finalAttrs: {
>      pkg-config
>      gfortran
>    ]
> -  ++ lib.optional (gpuBackend == "cuda") cudaPackages.cuda_nvcc;
> +  ++ lib.optionals (gpuBackend == "cuda") [
> +    cudaPackages.cuda_nvcc
> +    cudaPackages.libcufft

nice catch.

part 2/a follow up PR of this will be enabling `strictDeps` for both of these derivations which should catch stuff like this in the future

do you want me to make the change here or in the followup?
