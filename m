From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.vllm: 0.9.1 -> 0.10.1.1
Date: Thu, 04 Sep 2025 15:14:16 +0000
Message-ID: <429117.c3254188657@nixpkgs.nixlore.dev>
In-Reply-To: <429117@nixpkgs.nixlore.dev>
References: <429117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429117#issuecomment-3254188657
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building on NixOS unstable, I first needed to add the `pythonRemoveDeps` to the flashinfer package (like PR #438056 does) with the following overlay:
```nix
          (final: prev: {
            python312Packages = prev.python312Packages.overrideScope (pySelf: pySuper: {
              flashinfer = pySuper.flashinfer.overridePythonAttrs (old: {
                pythonRemoveDeps = (old.pythonRemoveDeps or []) ++ [
                  "cuda-python"
                  "nvidia-cudnn-frontend"
                ];
              });
            });
          })
```
Then, building vllm 0.10.1.1 failed with:
```
FAILED: [code=1] vllm-flash-attn/CMakeFiles/_vllm_fa3_C.dir/hopper/instantiations/flash_fwd_hdim128_bf16_sm90.cu.o 
/nix/store/8kyv8ffbfvksnqmm1kaz0llysg7dpn9z-cuda_nvcc-12.8.93/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/6vrcp951l610c63wl6n151m1vw8rfzlm-gcc-wrapper-14.3.0/bin/c++ -DCUTE_SM90_EXTENDED_MMA_SHA>
/nix/store/iwq5b12zsm0mzcjh8f7gvggnk7yl70kx-vllm-flash-attn-2.7.4.post1/hopper/epilogue_fwd.hpp(100): error: no instance of function template "cutlass::epilogue::collective::detail::sm90_get_smem_store_op_for_ac>
          decltype(cutlass::epilogue::collective::detail::sm90_get_smem_store_op_for_accumulator<StrideO, Element>()),
                   ^
/nix/store/iwq5b12zsm0mzcjh8f7gvggnk7yl70kx-vllm-flash-attn-2.7.4.post1/csrc/cutlass/include/cutlass/epilogue/collective/builders/sm90_common.inl(42): note #3327-D: candidate function template "cutlass::epilogue>
  sm90_get_smem_store_op_for_accumulator() {
  ^
```
This seems to be an incompatibility between flash-attention 2.7.4.post1 and cutlass 4.0.

The corresponding upstream issue https://github.com/vllm-project/vllm/pull/20460 references the required code changes to fix compilation, which are https://github.com/Dao-AILab/flash-attention/pull/1719 and then also https://github.com/Dao-AILab/flash-attention/pull/1723 (a syntax fix for the change introduced in the first PR).

I applied the patches with a custom overlay:
```nix
(final: prev: {
  python312Packages = prev.python312Packages.overrideScope (pyFinal: pyPrev: {
    vllm = pyPrev.vllm.override {
      vllm-flash-attn = final.stdenv.mkDerivation {
    pname = "vllm-flash-attn";
    # https://github.com/vllm-project/flash-attention/blob/${src.rev}/vllm_flash_attn/__init__.py
    version = "2.7.4.post1";

    # grep for GIT_TAG in the following file
    # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/vllm_flash_attn.cmake
    src = pkgs.fetchFromGitHub {
      owner = "vllm-project";
      repo = "flash-attention";
      rev = "57b4e68b9f9d94750b46de8f8dbd2bfcc86edd4f";
      hash = "sha256-c7L7WZVVEnXMOTPBoSp7jhkl9d4TA4sj11QvOSWTDIE=";
    };

    patches = [
          (final.fetchpatch {
            url = "https://patch-diff.githubusercontent.com/raw/Dao-AILab/flash-attention/pull/1719.patch";
            hash = "sha256-JSgXWItOp5KRpFbTQj/cZk+Tqez+4mEz5kmH5EUeQN4=";
          })

          (final.fetchpatch {
            url = "https://patch-diff.githubusercontent.com/raw/Dao-AILab/flash-attention/pull/1723.patch";
            hash = "sha256-NkCEowXSi+tiWu74Qt+VPKKavx0H9JeteovSJKToK9A=";
          })
        ];

        dontConfigure = true;

        buildPhase = ''
          rm -rf csrc/cutlass
          ln -sf ${cutlass} csrc/cutlass
        '';

        installPhase = ''
          cp -rva . $out
        '';
      };
    };
  });
})
```
…and that resulted in a working vllm build.

Hopefully this helps someone else, and/or the maintainers. Thanks for your work!
