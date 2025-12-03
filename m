From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycuda: add maintainer and clean up
Date: Wed, 03 Dec 2025 23:29:55 +0000
Message-ID: <465047.rc2586927353@nixpkgs.nixlore.dev>
In-Reply-To: <465047@nixpkgs.nixlore.dev>
References: <465047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465047#discussion_r2586927353
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuda_nvcc.nix b/pkgs/development/cuda-modules/packages/cuda_nvcc.nix
> @@ -144,13 +149,21 @@ buildRedist (finalAttrs: {
> [...]
>          # Fix a compatible backend compiler
> -        PATH += "${backendStdenv.cc}/bin":
> +        compiler-bindir = ${backendStdenv.cc}/bin
>          EOF
> +
> +        nixLog "wrapping nvcc to add backendStdenv.cc to its PATH"
> +        mv "''${!outputBin:?}/bin/nvcc" "''${!outputBin:?}/bin/.nvcc-wrapped"
> +        makeBinaryWrapper \

Why not using `wrapProgram` here?
