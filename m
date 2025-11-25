From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pycuda: add maintainer and clean up
Date: Tue, 25 Nov 2025 20:12:11 +0000
Message-ID: <465047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465047
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rework `python3Packages.pycuda` and add myself as a maintainer. `pycuda` is required for `onnx-tensorrt` releases prior to 10.14.

- Fetch from GitHub with submodules so the vendored `compyte` is used, and drop the separately packaged `compyte.nix`.
- Build with `pyproject` and the CUDA `backendStdenv`, passing `configure.py` flags through `configureFlags`, against nixpkgs' boost (the vendored boost subset is removed).
- Replace the `symlinkJoin` "CUDA root" with explicit CUDA inputs. Link against the `libcuda` stub; the stub's runpath entry is rewritten to the driver path (`/run/opengl-driver/lib`), so `addDriverRunpath` is no longer needed.
- Patch `pycuda.compiler` so kernels compiled at runtime use an absolute `nvcc` and find the CUDA headers (including `cuda_crt` on CUDA 13+) and `libcudadevrt`.
- Stop propagating CUDA and drop stale dependencies (`pytest`, `decorator`, `appdirs`, `six`); add `platformdirs`, as required by `setup.py`.
- Add `pythonImportsCheck`, plus GPU tests in `passthru.tests` (driver, cumath, gpuarray) built on a reusable `passthru.testers.tester`.
- Fix the calling convention in `pkgs/top-level/python-packages.nix`.
- `xpra`: with `withNvenc`, add `cuda_cudart`. xpra's build compiles CUDA kernels with nvcc, and only found `cuda_runtime.h` because pycuda propagated `cuda_cudart`.

## Testing

- `python313Packages.pycuda` and `python314Packages.pycuda` build on x86_64-linux and aarch64-linux, and against `cudaPackages_12_9` on aarch64-linux. `reikna` with `withCuda = true` builds on both platforms.
- All four `passthru.tests` (driver, cumath, gpuarray-fast, gpuarray-slow) pass in the sandbox on an x86_64-linux NixOS machine with a GPU.
- On an NVIDIA GB10 (aarch64-linux, driver 615.71.09, not NixOS), the full test suite run through `nixglhost pycuda-tester`: 299 passed, 15 skipped (texture and surface references were removed in CUDA 12; inducer/pycuda#163), 5 xfailed.
- `xpra` with `withNvenc = true` builds on x86_64-linux once a pre-existing bug in `cudaPackages.cuda_cudart`'s `cuda.pc` is worked around. That file points `-lcuda` at `lib/stubs/stubs`, which affects master as well and will be fixed separately.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/465047
base-commit: de0f0e74a89490451d72a9731c805780f96c6879
