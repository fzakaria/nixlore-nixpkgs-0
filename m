From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kvmtool: add riscv32-linux support
Date: Wed, 28 Oct 2026 23:12:02 +0000
Message-ID: <580284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580284
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds riscv32-linux to kvmtool's platforms, with libfdt as on riscv64, and fetches a fix I've sent to kvmtool without which lkvm can't start a guest on riscv32: libfdt refuses the guest's device tree with `FDT_ERR_ALIGNMENT`, as the stack buffer kvmtool builds it in isn't 8-byte aligned there.

https://lore.kernel.org/kvm/20261028190531.48302-1-mikatammi@gmail.com/

The fetchpatch can go once kvmtool has the fix. I'm not in a hurry with this, though: we can also wait for the upstream mailing list patch to get merged, and then simply bump kvmtool here and add riscv32-linux to this package's supported platforms. I understand not everyone tries to run virtual machines under KVM on riscv32 processors every day, at least not yet.

The patch aligns the same buffer for arm64 and powerpc too, so kvmtool rebuilds on every platform; nothing depends on kvmtool.

Built natively on x86_64-linux and aarch64-linux, and cross from x86_64-linux with `pkgsCross.riscv32`, `riscv64` and `aarch64-multiplatform`. `lkvm version` runs on x86_64-linux. On riscv32 and riscv64, lkvm built from this package with the same patch (statically against musl, for rv32ima/rv64ima harts without an FPU) starts a guest under KVM in QEMU with the H extension, runs a command in it and gets its poweroff back; the glibc riscv32 build here I've only built.

I used Claude Code (Claude Opus 5.5) to find the failure, write the kvmtool fix, both commits and this description, and run the builds and tests; I've reviewed the result.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
  - [x] riscv32-linux (cross from x86_64-linux)
  - [x] riscv64-linux (cross from x86_64-linux)
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580284
base-commit: aa2e5e3000755ebaf8c574d2c2966477d1d73a6a
