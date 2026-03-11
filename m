From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] onnxruntime: enable ROCm/HIP execution provider
Date: Wed, 11 Mar 2026 19:35:08 +0000
Message-ID: <499005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499005
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `rocmSupport = true`, the onnxruntime package only enables the MIGraphX execution provider (`onnxruntime_USE_MIGRAPHX`) but not the ROCm/HIP execution provider (`onnxruntime_USE_ROCM`).

The ROCm EP is the primary GPU execution provider for AMD GPUs. It uses HIP directly and is the AMD equivalent of the CUDA EP. MIGraphX is a graph-level optimizer that sits on top of ROCm but has notable limitations:
- It compiles model nodes internally, which prevents ORT-level model serialization and caching
- It loads ROCm's bundled LLVM, which conflicts with system LLVM (e.g. Mesa VA-API), causing fatal `LLVM ERROR: Option already exists` crashes in mixed GPU workloads

This adds `onnxruntime_USE_ROCM` alongside the existing `onnxruntime_USE_MIGRAPHX` flag so that both execution providers are available when `rocmSupport = true`.

cc @puffnfresh @ck3d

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499005
base-commit: 1597d449f5b5e34eccb1b9d70e3c7a35ac7cbe7b
