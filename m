From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {cudaPackages.nccl, onnxruntime}: remove reference to nvcc in binary
Date: Sun, 02 Nov 2025 13:53:34 +0000
Message-ID: <457803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457803
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Since CUDA 12.8, the `.nv_fatbin` section of `libnccl.so` contains a reference to the `cuda_nvcc` derivation:
```
❮ strings -td $(nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages.nccl)/lib/libnccl.so | grep -F -- "-L /nix/store"
282100688 &devrt -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-9
312945964 &devrt -L /nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-9

❮ nix-store --query --requisites "$(nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages.nccl)" | grep nvcc
/nix/store/ygd3s9zm1pf77n3q3ac63v58www5scbc-cuda12.8-cuda_nvcc-12.8.93
```
This makes `cuda_nvcc` (and `cudaPackages.stdenv.cc`, i.e. `gcc-wrapper`) a runtime dependency of `cudaPackages.nccl`.

Although not being desirable in principle, it actually breaks `firefox`, which has `disallowedRequisites = [ stdenv.cc ]`.

This patch simply removes all references to the `cuda_nvcc` out path from `cudaPackages.nccl`'s `libnccl.so` binary.

With this patch:
```
❮ strings -td $(nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages.nccl)/lib/libnccl.so | grep -F -- "-L /nix/store"
282100676 &devrt -L /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-9
312945944 &devrt -L /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-9

❮ nix-store --query --requisites "$(nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' -A cudaPackages.nccl)" | grep nvcc
```
Fixes #457406
Related: #457424

cc @SomeoneSerge @ConnorBaker

- Built on platform:
  - [ ] x86_64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/457803
base-commit: 353b4f16307b7a46fe4c0de82a2f55e0892ea50c
