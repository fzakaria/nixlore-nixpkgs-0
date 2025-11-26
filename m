From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_nvcc: wrap binary so NVCC can always find compiler
Date: Wed, 26 Nov 2025 20:41:41 +0000
Message-ID: <465329.rc2566437956@nixpkgs.nixlore.dev>
In-Reply-To: <465329.rc2566409030@nixpkgs.nixlore.dev>
References: <465329@nixpkgs.nixlore.dev> <465329.rc2566409030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465329#discussion_r2566437956
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
> @@ -144,13 +149,21 @@ buildRedist (finalAttrs: {
> [...]
> -
>          # Fix a compatible backend compiler
> -        PATH += "${backendStdenv.cc}/bin":
> +        compiler-bindir = ${backendStdenv.cc}/bin
>          EOF
> +
> +        nixLog "wrapping nvcc to add backendStdenv.cc to its PATH"
> +        mv "''${!outputBin:?}/bin/nvcc" "''${!outputBin:?}/bin/.nvcc-wrapped"

Whoops, used `makeBinaryWrapper` instead of `wrapProgramBinary`
