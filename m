From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: 0.24.0 -> 0.26.0
Date: Tue, 06 Oct 2026 07:39:22 +0000
Message-ID: <570513.rc4192734889@nixpkgs.nixlore.dev>
In-Reply-To: <570513.patch.d03212f5dc7c@nixpkgs.nixlore.dev>
References: <570513@nixpkgs.nixlore.dev> <570513.patch.d03212f5dc7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570513#discussion_r4192734889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -638,11 +644,13 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
> [...]
>      VLLM_REQUIRE_RUST_FRONTEND = "1";
> +    VLLM_VERSION_OVERRIDE = "${finalAttrs.version}";
>    }
>    // lib.optionalAttrs cudaSupport {
>      VLLM_TARGET_DEVICE = "cuda";
>      CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
>      TRITON_KERNELS_SRC_DIR = "${lib.getDev triton-kernels}/python/triton_kernels/triton_kernels";
> +    TML_FA4_SRC_DIR = "${lib.getDev tml-fa4}";

```suggestion
    TML_FA4_SRC_DIR = (lib.getDev tml-fa4).outPath;
```
It's the same, I don't mind.
