From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Thu, 28 Aug 2025 00:23:20 +0000
Message-ID: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!IMPORTANT]
>
> The addition of CUDA 13 **does not mean** packages will suddenly work with CUDA 13. Expect breakages.

Largely based on work done in https://github.com/ConnorBaker/cuda-packages.

Big changes:

- CUDA 13 support
- Introduced manifests for many redistributables in `_cuda.manifests`
  - cublasmp
  - cuda
  - cudnn
  - cudss
  - cuquantum
  - cusolvermp
  - cusparselt
  - cutensor
  - nppplus
  - nvcomp
  - nvjpeg2000
  - nvpl
  - nvshmem
  - nvtiff
  - tensorrt (NOTE: TensorRT doesn't have manifests but there is documentation and a helper script for generating them)
- Turned `_cuda.fixups` into full package expressions which exist as files, in-tree
- Introduction of additional NVIDIA licenses in `_cuda.lib.licenses`
- Updated `_cuda.lib.allowUnfreeCudaPredicate` to use `_cuda.lib.licenses`
- Updated CUDA docs showing how to use `_cuda.lib.allowUnfreeCudaPredicate` by having `config` take an attribute set containing `pkgs` as an argument
- ~~Enabling `config.cudaSupport` automatically adds NVIDIA's licenses to `config.allowlistedLicenses`, avoiding the need to set `config.allowUnfree`~~
  - This has been reverted; such a change is contested (see discussion in https://github.com/NixOS/nixpkgs/pull/437723#discussion_r2361011957) and not strictly required for this PR
- Module system evaluation as part of CUDA package set creation has been removed
- Consistent attribute sets across CUDA package set versions as a result of using package expressions for redistributables
- Removal of "feature" manifests (this information is now encoded directly in redistributable package expressions)
- Introduced `buildRedist` helper function
- Removed usage of `overrideAttrs`
- Introduced `tests.redists-unpacked` and `tests.redists-installed` to verify downloading all sources and unpacking and installing all redistributables work as intended
- `_cuda.lib.{_mkMetaBroken,_mkMetaBadPlatforms}` have been updated to use `builtins.traceVerbose` to avoid polluting output when doing whole-tree evaluations (e.g., during `nixpkgs-review` runs) and now take one argument instead of two
- Introduced `cudaPackages.tests.{cmake,cudnn-frontend,onnx-tensorrt}`

In the long run, I absolutely think that a database-backed approach like https://github.com/NixOS/nixpkgs/pull/406740 is the right way to handle package creation and generation. Unfortunately, it's not quite ready. In the interim, an expression per-redistributable package enables easily finding the relevant file in-tree (no flattening of deeply nested JSON), consistent package set members across versions (instead of adding attributes on the fly for supported systems), and avoiding runtime generation of package expressions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

As always with `nixpkgs-review`, part of the problem is the unfree packages aren't built or cached and so they're typically rebuilt. Using `allowUnfree` enables many more packages to be built than just the CUDA packages.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/437723
base-commit: b13c0b37823afd5c5164de72c4c2562447ec6258
