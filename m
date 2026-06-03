From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-gemm: patch runtime cudatoolkit discovery logic
Date: Wed, 03 Jun 2026 22:52:13 +0000
Message-ID: <527498.rc3352375203@nixpkgs.nixlore.dev>
In-Reply-To: <527498.patch.b3853dea76e8@nixpkgs.nixlore.dev>
References: <527498@nixpkgs.nixlore.dev> <527498.patch.b3853dea76e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527498#discussion_r3352375203
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deep-gemm/default.nix b/pkgs/development/python-modules/deep-gemm/default.nix
> @@ -47,6 +49,23 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
> [...]
> +    (replaceVars ./patch-runtime-cuda-home-path.patch {
> +      cuda_home = symlinkJoin {
> +        name = "cuda-toolkit";
> +        paths = with cudaPackages; [
> +          (lib.getBin cuda_nvcc) # bin/nvcc, bin/ptxas, nvvm/, nvcc.profile
> +          (lib.getInclude cuda_cccl) # include/cuda/std/* (libcu++)
> +          (lib.getInclude cuda_cudart) # include/cuda_runtime.h, cuda_bf16.h, cuda_fp8.h
> +          (lib.getInclude cuda_cuobjdump) # bin/cuobjdump

This one says `bin/cuobjdump`, so getBin?
