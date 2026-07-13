From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mistral-rs: fix build with LLVM 21
Date: Mon, 13 Jul 2026 21:39:56 +0000
Message-ID: <541607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541607
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the `mistral-rs` build on x86_64 with nixpkgs' LLVM 21 toolchain.

The vendored Candle revision uses the `VPDPBUSD` intrinsics in its AVX-VNNI and AVX512-VNNI kernels. LLVM 21 defines incorrect argument types for these intrinsics and fails during instruction selection with errors such as:
```text
rustc-LLVM ERROR: Cannot select: intrinsic %llvm.x86.avx512.vpdpbusd.256
```
LLVM fixed the 128-, 256-, and 512-bit variants in [llvm-project@94e2c19](https://github.com/rust-lang/llvm-project/commit/94e2c19f86a699d7a19ff0f4130b696699189c8d). Until nixpkgs uses LLVM 22 or later, this change disables Candle's x86 repack module and lets its existing generic quantized matrix multiplication path handle these operations. This prevents LLVM from compiling the broken intrinsics without replacing or modifying any computation kernels. The workaround is limited to x86_64 and LLVM versions older than 22, so the upstream optimized paths are restored automatically with a fixed toolchain.

This may reduce CPU inference performance because it also disables the repack module's AVX2 and AMX optimizations, but does not affect correctness.

AI disclosure: Codex (GPT-5) assisted with debugging, implementation, testing. I reviewed and verified the resulting changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/541607
base-commit: a8b81d3cc8d35af7bc98694696bea61ad4f8fca7
