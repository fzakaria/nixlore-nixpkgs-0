From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sirius: remove cudaPackages.cudatoolkit
Date: Wed, 24 Jun 2026 22:55:40 +0000
Message-ID: <534828.rc3470785889@nixpkgs.nixlore.dev>
In-Reply-To: <534828.patch.36b683a6df9a@nixpkgs.nixlore.dev>
References: <534828@nixpkgs.nixlore.dev> <534828.patch.36b683a6df9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534828#discussion_r3470785889
X-GitHub-Login: GaetanLepage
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

`libcufft` should go in `buildInputs`.
