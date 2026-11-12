From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cudaPackages.cccl: build from source
Date: Thu, 12 Nov 2026 23:22:32 +0000
Message-ID: <587421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **cudaPackages.cccl: move to a directory**
- **cudaPackages.cccl: build from source**
> CCCL is open source at https://github.com/NVIDIA/cccl and has tagged releases. Building from those tags replaces the CUDA EULA with the CCCL licenses.
>
> releases.nix maps each redistributable's version to its tag and includes ways for patches to be pulled in for builds to pass.
- **cudaPackages.cccl: add upstream's CMake package test**
> Runs upstream's `test/cmake/test_export` against the installed tree.
- **cudaPackages.cccl: add _81reap as maintainer**

Assisted-By: Claude Opus 5.5

fixes :: #224292

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
]$ for v in 12_6 12_8 12_9 13_0 13_1 13_2 13_3 13_4 13_5; do nix-instantiate --eval -A cudaPackages_$v.cccl.meta.unfree; done
false
false
false
false
false
false
false
false
false

$ nix-build --no-out-link $(for v in 12_6 12_8 12_9 13_0 13_1 13_2 13_3 13_4 13_5; do echo -A cudaPackages_$v.cccl; done)
/nix/store/nhw5f0smxd24hdp7kgzpw4jg1s82rrjm-cccl-2.5.0
/nix/store/2y4qsn86awjnwdc3ciq4c405zzwspwc1-cccl-2.7.0
/nix/store/gj0fr2kni8rnf5yv68gsymsq3mnvb5d7-cccl-2.8.2
/nix/store/1j1wd0vaw549p6i4cc0r0m6fh4lsp6cz-cccl-3.0.1
/nix/store/ga2lj8fyaxng1i4lpyfyr3pjw26j8yq2-cccl-3.1.4
/nix/store/j85r7jhzwpvv3g71k6yb3zp7iiw09h6f-cccl-3.2.0
/nix/store/r2p4jglbbazqncjis4dd2n53dbzi75yc-cccl-3.3.4
/nix/store/r23scz08szy3dl0ay5cva30a5l92l41l-cccl-3.4.3
/nix/store/b7znimqjjkzydf8hgfcp6q8a7zc78qn1-cccl-3.5.0

$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A cudaPackages_13_4.cudatoolkit -A cudaPackages_13_4.cutlass
/nix/store/dq0a2i7igjm9rmvxbh4xzi5ais501i9y-cuda-merged-13.4
/nix/store/26b8gvy27l12c83qgghnpj2g0jwpgjzr-cuda13.4-cutlass-4.8.1
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
# CCCL is header-only, so this compiles a Thrust program against it and runs it on an RTX 4000 SFF Ada.
$ cat thrust-sum.cu
#include <cstdio>
#include <thrust/device_vector.h>
#include <thrust/reduce.h>
#include <thrust/sequence.h>

int main() {
  thrust::device_vector<int> numbers(1000);
  thrust::sequence(numbers.begin(), numbers.end(), 1);
  std::printf("CCCL %d.%d.%d: sum of 1..1000 on the GPU is %d\n", CCCL_MAJOR_VERSION, CCCL_MINOR_VERSION,
              CCCL_PATCH_VERSION, thrust::reduce(numbers.begin(), numbers.end()));
}

$ for v in 12_6 13_4; do NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=. -p cudaPackages_$v.cuda_nvcc cudaPackages_$v.cuda_cudart --run "nvcc -arch=native -o thrust-sum-$v thrust-sum.cu"; done
Sourcing fix-elf-files.sh
Sourcing fix-elf-files.sh

$ for v in 12_6 13_4; do LD_LIBRARY_PATH=/run/opengl-driver/lib ./thrust-sum-$v; done
CCCL 2.5.0: sum of 1..1000 on the GPU is 500500
CCCL 3.4.3: sum of 1..1000 on the GPU is 500500
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 587421 --no-shell --print-result

https://pastebin.com/QzgbmU0k
```
there were some failures but they seem unrelated to cccl

| Package | Error | Cause | Issues and PRs |
|---|---|---|---|
| xgboostWithCuda | `namespace "thrust" has no member "pair"` | xgboost uses `thrust::pair`, `thrust::get` and `thrust::make_reverse_iterator` without including their headers. CCCL 3 no longer includes them through other headers. Master ships the same thrust headers. | https://github.com/NixOS/nixpkgs/pull/589675 https://github.com/NixOS/nixpkgs/pull/453110 |
| katagoTensorRT | `'class nvinfer1::ILayer' has no member named 'setPrecision'` | TensorRT 11 removed `setPrecision`, `BuilderFlag::kFP16` and `kEXPLICIT_BATCH`. | https://github.com/lightvector/KataGo/issues/1207 |
| xmrig-cuda, xmrig-cuda-mo | `nvcc fatal : Unsupported gpu architecture 'compute_50'` | CUDA 13 dropped GPUs older than compute capability 7.5, and the upstream CMake files ask for `compute_50`. | https://github.com/NixOS/nixpkgs/pull/589722 |
| llrCUDA | `nvcc fatal : Unsupported gpu architecture 'sm_61'` | The upstream Makefile hard-codes `-arch sm_61`. | https://github.com/NixOS/nixpkgs/pull/588739 |
| opensplatWithCuda | `nvcc fatal : Unsupported gpu architecture 'compute_70'` | The upstream CMake default is `70;75;80`, and the package does not set `CMAKE_CUDA_ARCHITECTURES`. | https://github.com/NixOS/nixpkgs/pull/589194 |
| cudaPackages.nccl-ep | `make: *** No rule to make target 'lib'` | NCCL 2.32.6 moved `contrib/nccl_ep` to NVIDIA/nccl-extensions. Only a `README.md` is left. | https://github.com/NixOS/nixpkgs/pull/588778 |
| python313Packages.nvidia-dali | `ModuleNotFoundError: No module named 'clang'` | The stub generator runs with Python 3.13, but the `clang` module comes from the Python 3.14 that `cudaPackages.dali` uses. `python314Packages.nvidia-dali` built. | https://github.com/NixOS/nixpkgs/pull/588831 |
| python313Packages.gpu-rir, python314Packages.gpu-rir | `No package metadata was found for gpu-rir` | `pythonMetadataCheckPhase` fails after the build: the upstream project is named gpuRIR, but pname is `gpu-rir`. | #588725 |
| dcgm | all 411 tests: `Unrecognised token: --colour-mode;ansi` | The tests pass `--colour-mode ansi` to Catch2 as one argument. This derivation is built without `cudaSupport`. | https://github.com/catchorg/Catch2/issues/3239 |
| prometheus-dcgm-exporter | dependency failed | Depends on dcgm. | https://github.com/catchorg/Catch2/issues/3239 |
| mathematica-cuda, mathematica-webdoc-cuda | dependency failed | Needs the Wolfram installer added to the store by hand. | https://github.com/Mic92/nixpkgs-review/issues/138 |

  - [x] [Package tests] at `passthru.tests`.
```bash
$ nix-build --no-out-link $(for v in 12_6 12_8 12_9 13_0 13_1 13_2 13_3 13_4 13_5; do echo -A cudaPackages_$v.cccl.tests.export; done)
/nix/store/xlsh2ng26fw1k08gnyiciis6mpm8vp72-cccl-2.5.0-export-test
/nix/store/6xxra69ap7qmsj52gs9vajb3x8rrvhhz-cccl-2.7.0-export-test
/nix/store/29db2i1zsi7rpl8dnaq9wvyjhzj24nhr-cccl-2.8.2-export-test
/nix/store/p990p2ng519p8cmw3iqid8jwvz9iqxgw-cccl-3.0.1-export-test
/nix/store/9rk4vmfqr9j5smbbj1f17pxmdqy0n68q-cccl-3.1.4-export-test
/nix/store/jg4k162g0zaw8p0i42jyglx7fzv55g2s-cccl-3.2.0-export-test
/nix/store/kp2bcz4lbnzjmj9zymc6kd0rbxzl5a8g-cccl-3.3.4-export-test
/nix/store/6ygzpyjf7vsrkv4k8ch199ig1brf6i0p-cccl-3.4.3-export-test
/nix/store/vclf1a8brs1xj44gcdxdv8gbpsirpydd-cccl-3.5.0-export-test

$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A cudaPackages_13_4.cuda_nvcc.passthru.tests
/nix/store/qg4n35n65iiv4xbh8n9qbsxyzl2f9ppk-cuda13.4-cuda_nvcc-13.4.92-nvcc-compressed
/nix/store/nfhrbxhlhr1yad8qkrxbyzbr4pvmxx25-cuda13.4-cuda_nvcc-13.4.92-nvcc-device-link-object
/nix/store/vji2k5x2cly38x7chxpf1c0ybk0zmdpz-cuda13.4-cuda_nvcc-13.4.92-nvcc-empty-environment
/nix/store/51cfplgczmn8vv7r94m6prs62yy0lcyi-cuda13.4-cuda_nvcc-13.4.92-nvcc-library-dir
/nix/store/rz7rasfnd7yp2xz3a0cdsmb7wy0j364f-cuda13.4-cuda_nvcc-13.4.92-nvcc-lto
/nix/store/3nirixsyfyxyrn50i1lv7hgy2md9knfx-cuda13.4-cuda_nvcc-13.4.92-nvcc-options-file
/nix/store/0y21334q9sjyqjgv2vmgjf11xy4dibir-cuda13.4-cuda_nvcc-13.4.92-nvcc-static-executable
/nix/store/l9671rhpdq1gpbffaiyk0n5vm3j1r51p-cuda13.4-cuda_nvcc-13.4.92-nvcc-whole-program
/nix/store/7aid9b6sb50hh1pfpnlgm0l0wrqlcyy0-testBuildFailure-cuda13.4-cuda_nvcc-13.4.92-nvlink-error
/nix/store/7ajdh9465rl2m1gi3b5hkwjawbcy1cn2-cuda13.4-cuda_nvcc-13.4.92-nvlink-input-notes
/nix/store/m8d2c6in6b9xdzxa7gncxcwfphr9j250-cuda13.4-cuda_nvcc-13.4.92-nvlink-output
/nix/store/10xvbid4h7k2c2d0nvpv499v62zs4i61-cuda13.4-cuda_nvcc-13.4.92-nvlink-stream-output
/nix/store/8c6bhz5mrn15illmn3lp9n3jkm21lbaj-cuda13.4-cuda_nvcc-13.4.92-wrapper
```
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587421
base-commit: 26ae7dedaa25414370c6aa7678be9d33f8a8b37d
