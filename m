From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: wrap binary so NVCC can always find compiler
Date: Wed, 26 Nov 2025 21:36:29 +0000
Message-ID: <465329.rc2566549292@nixpkgs.nixlore.dev>
In-Reply-To: <465329.rc2566461778@nixpkgs.nixlore.dev>
References: <465329@nixpkgs.nixlore.dev> <465329.rc2566461778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465329#discussion_r2566549292
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
> @@ -144,13 +149,19 @@ buildRedist (finalAttrs: {
> [...]
>        + ''
> -        nixLog "adding backendStdenv.cc to nvcc.profile"
> +        nixLog "setting compiler-bindir to backendStdenv.cc in nvcc.profile"
>          cat << EOF >> "''${!outputBin:?}/bin/nvcc.profile"
> -
>          # Fix a compatible backend compiler
> -        PATH += "${backendStdenv.cc}/bin":
> +        compiler-bindir = ${backendStdenv.cc}/bin

`cc` is unspliced but `backendStdenv` is spliced and from `pkgsHostTarget` (the default package set drawn from by `callPackage`) so I would hope `cc` is also from `hostTarget`.
