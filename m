From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Wed, 02 Sep 2026 19:18:15 +0000
Message-ID: <559250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Modular's official stable Mojo 1.0.0 release as `mojo-bin` (the executable remains `mojo`) from fixed-output PyPI wheels for `x86_64-linux` and `aarch64-linux`.

Note that unlike https://github.com/NixOS/nixpkgs/pull/557600, this derivation is conservatively unfree and contains upstream binary/bytecode artifacts, but provides the released toolchain, both published Linux architectures, and CUDA/MAX functionality. The source-built proposal is free, x86_64-only, tracks a post-release snapshot, but does not have GPU/MAX support. I wasn't aware of #557600 when starting this. ~~Would be worth having some discussion as to which direction we want to go. Assuming GPU/MAX support could be added to the source build I think that would be the clear winner.~~ Done, decided to keep separate mojo and mojo-bin packages. See https://github.com/NixOS/nixpkgs/pull/557600#issuecomment-5595877787.

The package combines Mojo's compiler, standard library, LLDB/LSP tooling, formatter, and the minimal MAX runtime required for accelerator compilation. Optional distributed MAX SHMEM and NIXL transport plugins are not included for now.

Homepage: https://www.modular.com/mojo

Validation included:

- Building the package and all seven passthru tests on `x86_64-linux`.
- Interpreted and compiled CPU programs, real CUDA PTX generation, LLDB/LSP/DAP initialization, formatting, driver RUNPATH inspection, and no-GPU behavior.
- A complete AArch64 cross-build and inspection of its ELF files and driver RUNPATHs. Did not run on AArch64.
- Before the package-name-only rename to `mojo-bin`, GPU/MAX support was tested on an RTX 4090 with NVIDIA driver 595.71.05: the exact package output detected `nvidia:sm_89` and executed a Mojo GPU kernel with output `0` while `LD_LIBRARY_PATH` was unset.

The package is marked unfree and records both native-code and bytecode source provenance.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: 5.6 sol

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
GitHub: https://github.com/NixOS/nixpkgs/pull/559250
base-commit: 2efeee1c3bb5289dded0d14cc7156467bed8e3fe
