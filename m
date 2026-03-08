From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages.llvm: fix infinite loop in llvm legalize for AVX512 targets between v64i8 <-> v32i16
Date: Sun, 08 Mar 2026 05:46:05 +0000
Message-ID: <497818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497818
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #497745

clang could get stuck looping between different ways of doing a vector shuffle.
```
Breakpoint 1, 0x00007ffff197c974 in llvm::SelectionDAG::getVectorShuffle(llvm::EVT, llvm::SDLoc const&, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#0  0x00007ffff197c974 in llvm::SelectionDAG::getVectorShuffle(llvm::EVT, llvm::SDLoc const&, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#1  0x00007ffff3b36689 in lowerShuffleAsLanePermuteAndPermute(llvm::SDLoc const&, llvm::MVT, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>, llvm::SelectionDAG&, llvm::X86Subtarget const&)::$_0::operator()(int) const () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#2  0x00007ffff3b329bd in lowerShuffleAsLanePermuteAndPermute(llvm::SDLoc const&, llvm::MVT, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>, llvm::SelectionDAG&, llvm::X86Subtarget const&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#3  0x00007ffff3b3b014 in lowerV64I8Shuffle(llvm::SDLoc const&, llvm::ArrayRef<int>, llvm::APInt const&, llvm::SDValue, llvm::SDValue, llvm::X86Subtarget const&, llvm::SelectionDAG&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#4  0x00007ffff3b0aa01 in lower512BitShuffle(llvm::SDLoc const&, llvm::ArrayRef<int>, llvm::MVT, llvm::SDValue, llvm::SDValue, llvm::APInt const&, llvm::X86Subtarget const&, llvm::SelectionDAG&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#5  0x00007ffff3a724a3 in lowerVECTOR_SHUFFLE(llvm::SDValue, llvm::X86Subtarget const&, llvm::SelectionDAG&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#6  0x00007ffff1843d3a in (anonymous namespace)::SelectionDAGLegalize::LegalizeOp(llvm::SDNode*) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#7  0x00007ffff1843393 in llvm::SelectionDAG::Legalize() () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#8  0x00007ffff19ce86b in llvm::SelectionDAGISel::CodeGenAndEmitDAG() () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
```
Backporting the following set of patches to resolve the hang:

- llvm/llvm-project@0e3a96d0ec01e3575674d72c4e23bf98affdca28
- llvm/llvm-project@8f5880d3ae4e5dfc748985d90e5413671028aa3e
- llvm/llvm-project@1b9fea021840f17c41ea980300d0fc45e7285909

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/497818
base-commit: cb8400b284ff1027ffb038d20066eb2bf797a62c
