From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] treewide: reduce runtime closures of CUDA packages
Date: Wed, 14 Oct 2026 12:35:00 +0000
Message-ID: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **libnvidia-container: move debug symbols to a separate output**
- **python3Packages.onnxruntime: symlink bundled libraries to onnxruntime**
- **ucc: remove cuda_nvcc reference**
- **cudaPackages.nccl-ep: remove cuda_nvcc reference**
- **python3Packages.torch: remove cuda_nvcc reference from lib output**
- **python3Packages.bitsandbytes: remove cuda_nvcc reference**
- **suitesparse: remove cuda_nvcc and compiler references**

| Package (x86_64-linux, CUDA) | Before | After | Δ |
|---|---|---|---|
| `libnvidia-container` | 430 MB | 82 MB | −348 MB |
| `python3Packages.onnxruntime` | 6.75 GB | 6.37 GB | −380 MB |
| `ucc` | 1.25 GB | 0.57 GB | −680 MB |
| `openmpi` (via ucc) | 1.44 GB | 0.76 GB | −680 MB |
| `suitesparse` | 2.16 GB | 1.82 GB | −340 MB |
| `cudaPackages.nccl-ep`¹ | 1.62 GB | 0.65 GB | −970 MB |
| `python3Packages.torch` (`lib` output)¹ | 11.88 GB | 10.96 GB | −920 MB |
| `python3Packages.torch`¹ | 12.26 GB | 11.64 GB | −620 MB |

Closure sizes from NAR sizes on cache.nixos-cuda.org, CUDA 13.4 at master. ¹
CUDA 12.9 at 55b64f6f, because master's builds of these aren't cached yet. A
Python environment that includes triton still pulls in `cuda_nvcc` through
triton, which needs ptxas at runtime. For the same reason the `bitsandbytes`
change doesn't shrink its closure today.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573995
base-commit: 1c89083e451e891152365b799595cf7790a43325
