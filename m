From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.apex: fix CUDA capabilities selection in setup.py
Date: Fri, 29 May 2026 09:32:09 +0000
Message-ID: <525504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525504
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

On CUDA 13.2, building `python3Packages.apex` with `cudaCapabilities = [ "8.9" ]` (for example) fails with:
```
FAILED: [code=1] /build/apex/build/temp.linux-x86_64-cpython-313/fused_weight_gradient_mlp_cuda/csrc/megatron/fused_weight_gradient_dense_cuda.o
/nix/store/4afn4zvw26zcfl1ch0551qb731m38ccr-cuda13.2-cuda_nvcc-13.2.78/bin/nvcc -MD -MF /build/apex/build/temp.linux-x86_64-cpython-313/fused_weight_gradient_mlp_cuda/csrc/megatron/fused_weight_gradient_dense_cuda.o.d -I/build/apex/csrc -I/nix/store/n9078b8f3gn72xjhdg0m4s57lz21x6wd-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/include -I/nix/store/n9078b8f3gn72xjhdg0m4s57lz21x6wd-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/include/torch/csrc/api/include -I/nix/store/4afn4zvw26zcfl1ch0551qb731m38ccr-cuda13.2-cuda_nvcc-13.2.78/include -I/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/include/python3.13 -c -c /build/apex/csrc/megatron/fused_weight_gradient_dense_cuda.cu -o /build/apex/build/temp.linux-x86_64-cpython-313/fused_weight_gradient_mlp_cuda/csrc/megatron/fused_weight_gradient_dense_cuda.o -D__CUDA_NO_HALF_OPERATORS__ -D__CUDA_NO_HALF_CONVERSIONS__ -D__CUDA_NO_BFLOAT16_CONVERSIONS__ -D__CUDA_NO_HALF2_OPERATORS__ --expt-relaxed-constexpr --compiler-options ''"'"'-fPIC'"'"'' -O3 -U__CUDA_NO_HALF_OPERATORS__ -U__CUDA_NO_HALF_CONVERSIONS__ --expt-relaxed-constexpr --expt-extended-lambda --use_fast_math -DVERSION_GE_1_1 -DVERSION_GE_1_3 -DVERSION_GE_1_5 -gencode arch=compute_70,code=sm_70 -gencode arch=compute_80,code=sm_80 -gencode arch=compute_86,code=sm_86 -gencode arch=compute_90,code=sm_90 -gencode arch=compute_100,code=sm_100 -gencode arch=compute_120,code=sm_120 -DTORCH_API_INCLUDE_EXTENSION_H -DTORCH_EXTENSION_NAME=fused_weight_gradient_mlp_cuda -ccbin gcc -std=c++17
nvcc fatal   : Unsupported gpu architecture 'compute_70'
```

This is because `setup.py` will make sure to target older architectures no matter the value of `TORCH_CUDA_ARCH_LIST`.
I'm still wondering whether this is the intended behavior or not.

cc @NixOS/cuda-maintainers

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525504
base-commit: 3594f9576a1dfd30184131bc9fc12d17bbb4af26
