From: "aquanjsw" <aquanjsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.torch
Date: Tue, 04 Aug 2026 02:04:24 +0000
Message-ID: <549002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549002
X-GitHub-Login: aquanjsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Failed to build the latest torch (2.12.0) when:
```nix
pkgs = import nixpkgs {
  inherit system;
  config.allowUnfree = true;
  config.cudaSupport = true;
  config.cudaCapabilities = [ "6.1" ];
  overlays = [
    (final: prev: {
      cudaPackages = prev.cudaPackages_12_6;
    })
  ];
};
```
### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
nccl caused:
FAILED: [code=1] caffe2/CMakeFiles/torch_cuda.dir/__/torch/csrc/distributed/c10d/symm_mem/nccl_extension.cu.o
/nix/store/xa6b9k86cvsybw687pfi1j0ypj2zfw17-cuda12.6-cuda_nvcc-12.6.85/bin/nvcc -forward-unknown-to-host-compiler -ccbin=/nix/store/pf9xgrhhk0n30vwiv1xwkpb8pr7hj9ap-gcc-wrapper-13.4.0/bin/c++ -DAT_PER_OPERATOR>
/nix/store/d3kgxpyngpf92dw5nh2cyww0n3l7x8j4-cuda12.6-nccl-2.30.7-1-dev/include/nccl_device/impl/reduce_copy__types.h(26): error: no operator "+" matches these operands
            operand types are: const half + const half
      return a + b;
               ^
/nix/store/d3kgxpyngpf92dw5nh2cyww0n3l7x8j4-cuda12.6-nccl-2.30.7-1-dev/include/nccl_device/impl/ptr__funcs.h(139): note #3327-D: candidate function template "operator+(ncclSymPtr<T>, Int)" failed deduction
  __attribute__((host)) __attribute__((device)) __inline__ __attribute__((always_inline)) ncclSymPtr<T> operator+(ncclSymPtr<T> p, Int d) {
                                                                                                        ^
/nix/store/rjnh4c2m909w1a4bgakir13nml09chkb-cuda12.6-cuda_cudart-12.6.77/include/cuda_bf16.hpp(353): note #3322-D: number of parameters of function "operator+(const __nv_bfloat162 &)" does not match the call
  __attribute__((host)) __attribute__((device)) __inline__ __attribute__((always_inline)) __nv_bfloat162 operator+(const __nv_bfloat162 &h) { return h; }
                                                                                                         ^
/nix/store/rjnh4c2m909w1a4bgakir13nml09chkb-cuda12.6-cuda_cudart-12.6.77/include/cuda_bf16.hpp(319): note #3326-D: function "operator+(const __nv_bfloat162 &, const __nv_bfloat162 &)" does not match because ar>
  __attribute__((host)) __attribute__((device)) __inline__ __attribute__((always_inline)) __nv_bfloat162 operator+(const __nv_bfloat162 &lh, const __nv_bfloat162 &rh) { return __hadd2(lh, rh); }
                                                                                                         ^
/nix/store/rjnh4c2m909w1a4bgakir13nml09chkb-cuda12.6-cuda_cudart-12.6.77/include/cuda_bf16.hpp(234): note #3322-D: number of parameters of function "operator+(const __nv_bfloat16 &)" does not match the call
  __attribute__((host)) __attribute__((device)) __inline__ __attribute__((always_inline)) __nv_bfloat16 operator+(const __nv_bfloat16 &h) { return h; }
                                                                                                        ^
/nix/store/rjnh4c2m909w1a4bgakir13nml09chkb-cuda12.6-cuda_cudart-12.6.77/include/cuda_bf16.hpp(202): note #3326-D: function "operator+(const __nv_bfloat16 &, const __nv_bfloat16 &)" does not match because argu>
  __attribute__((host)) __attribute__((device)) __inline__ __attribute__((always_inline)) __nv_bfloat16 operator+(const __nv_bfloat16 &lh, const __nv_bfloat16 &rh) { return __hadd(lh, rh); }
                                                                                                        ^
/nix/store/d3kgxpyngpf92dw5nh2cyww0n3l7x8j4-cuda12.6-nccl-2.30.7-1-dev/include/nccl_device/impl/reduce_copy__types.h(26): note #3328-D: built-in operator+(<promoted arithmetic>, <promoted arithmetic>) does not>
      return a + b;
               ^
/nix/store/d3kgxpyngpf92dw5nh2cyww0n3l7x8j4-cuda12.6-nccl-2.30.7-1-dev/include/nccl_device/impl/reduce_copy__types.h(26): note #3328-D: built-in operator+(<pointer to object>, <ptrdiff_t>) does not match becau>
      return a + b;
               ^
/nix/store/d3kgxpyngpf92dw5nh2cyww0n3l7x8j4-cuda12.6-nccl-2.30.7-1-dev/include/nccl_device/impl/reduce_copy__types.h(26): note #3328-D: built-in operator+(<ptrdiff_t>, <pointer to object>) does not match becau>
      return a + b;
               ^
          detected during instantiation of "T nccl::utility::OpSum<T>::operator()(const T &, const T &) const [with T=half]" at line 811 of /nix/store/d3kgxpyngpf92dw5nh2cyww0n3l7x8j4-cuda12.6-nccl-2.30.7-1-de>

1 error detected in the compilation of "/build/pytorch/torch/csrc/distributed/c10d/symm_mem/nccl_extension.cu".
^M[3690/7697] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/torch/csrc/distributed/c10d/symm_mem/ops/nccl_reduce_scatter_offset.cu.o

cudnn caused:
error: Refusing to evaluate package 'cuda12.6-cudnn-9.22.0.52' in /nix/store/lj0fr41wwbrx2mwq2378jg8qrns7b93d-source/pkgs/development/cuda-modules/packages/cudnn.nix:107 because it is not available on the requested hostPlatform
```
### Additional context

With config `cudaPackages = cudaPackages_12_6` and `cudaCapabilities = ["6.1"]`, `cuDNN 9.13` and `NCCL 2.30.x` are selected by default, which results the failure.

`sm_61` depends on at most `cudnn 9.10` (https://docs.nvidia.com/deeplearning/cudnn/backend/v9.10.2/reference/support-matrix.html), and `nccl 2.24.3-1` is the last official build version for `cuda 12.6` according to https://developer.nvidia.com/nccl/nccl-legacy-downloads

Lastly, `sm_61` is not supported by `nvshmem`, so `withNvshmem` needs to be `false` in `torch`.

Here is the final flake snippet:
```nix
{
  description = "test";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-cudnn980.url = "github:nixos/nixpkgs?ref=29ce0536172258b788030698d1b9f06736fbf23e";
  };

  outputs =
    inputs@{ nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
      pythonPackages =
        ps: with ps; [
          torch
        ];
    in
    {
      devShells = forAllSystems (system: {
        legacy =
          let
            pkgs-cudnn980 = import inputs.nixpkgs-cudnn980 {
              inherit system;
              config.allowUnfree = true;
              config.cudaSupport = true;
            };
            pkgs = import nixpkgs {
              inherit system;
              config.allowUnfree = true;
              config.cudaSupport = true;
              config.cudaCapabilities = [ "6.1" ];
              overlays = [
                (final: prev: {
                  cudaPackages = prev.cudaPackages_12_6.overrideScope (
                    cfinal: cprev: {
                      cudnn = cprev.cudnn.overrideAttrs (prevAttrs: {
                        passthru = prevAttrs.passthru // {
                          release = pkgs-cudnn980._cuda.manifests.cudnn."9.8.0".cudnn;
                        };
                      });
                      # You can find the suitable nccl version for a specific CUDA version in
                      # https://developer.nvidia.com/nccl/nccl-legacy-downloads
                      nccl = cprev.nccl.overrideAttrs (prevAttrs: rec {
                        version = "2.24.3-1";
                        src = pkgs.fetchFromGitHub {
                          owner = "NVIDIA";
                          repo = "nccl";
                          tag = "v${version}";
                          hash = "sha256-TpZDy9lae1zZ38IJid6h893gk8OFPaSCZoeegLoYq9Y=";
                        };
                      });
                    }
                  );
                })
              ];
            };
            python = pkgs.python3.override {
              packageOverrides = self: super: {
                torch =
                  (super.torch.overrideAttrs (prevAttrs: {
                  })).override
                    (prevArgs: {
                      withNvshmem = false;
                    });
              };
              self = python;
            };
            pythonEnv = python.withPackages pythonPackages;
          in
          pkgs.mkShellNoCC {
            name = "test-dev";
            buildInputs = [
              pythonEnv
            ];
            shellHook = ''
              mkdir -p .dev
              ln -sf ${pythonEnv}/bin/python .dev/python
            '';
          };
      });
    };
}

```
Since I'm not familiar with the internal `cuda-modules` abstraction in nixpkgs, I'm providing this as a verified workaround and a suggestion for future improvements.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549002
