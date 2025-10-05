From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: disable Blackwell GPU support to fix CUDA build
Date: Sun, 05 Oct 2025 23:00:40 +0000
Message-ID: <448965.rc2404708748@nixpkgs.nixlore.dev>
In-Reply-To: <448965.patch.b1cef6ca8d5d@nixpkgs.nixlore.dev>
References: <448965@nixpkgs.nixlore.dev> <448965.patch.b1cef6ca8d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448965#discussion_r2404708748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -438,6 +438,11 @@ buildPythonPackage rec {
>      (lib.cmakeFeature "CAFFE2_USE_CUDNN" "ON")
>      (lib.cmakeFeature "CAFFE2_USE_CUFILE" "ON")
>      (lib.cmakeFeature "CUTLASS_ENABLE_CUBLAS" "ON")
> +    # Disable SM100 kernels - requires CUTLASS v4.2.1+ but v0.11.0 uses v4.0.0
> +    # See: https://github.com/vllm-project/vllm/pull/24673
> +    (lib.cmakeFeature "ENABLE_SCALED_MM_SM100" "OFF")
> +    (lib.cmakeFeature "ENABLE_NVFP4_SM100" "OFF")
> +    (lib.cmakeFeature "ENABLE_CUTLASS_MOE_SM100" "OFF")

```suggestion
    (lib.cmakeBool "ENABLE_SCALED_MM_SM100" false)
    (lib.cmakeBool "ENABLE_NVFP4_SM100" false)
    (lib.cmakeBool "ENABLE_CUTLASS_MOE_SM100" false)
```
Nit: would this work?
