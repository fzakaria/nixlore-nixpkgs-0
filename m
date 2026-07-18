From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] quickemu: use architecture-specific UEFI firmware
Date: Sat, 18 Jul 2026 21:12:23 +0000
Message-ID: <543321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543321
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use host-architecture firmware when augmenting Quickemu firmware candidates:

- On x86_64, inject OVMF into the x86 guest list and use `OVMFFull.variablesMs` so Secure Boot gets the Microsoft keys.
- On aarch64, inject AAVMF into the ARM guest list.
- Cross-architecture guests continue to use the matching firmware bundled with QEMU.

This ports the Secure Boot VARS correction from quickemu-project/quickemu#1879 without inserting host-native firmware into a different guest architecture list.

## Validation

- `nixfmt --check pkgs/by-name/qu/quickemu/package.nix`
- Ran `nixpkgs-review` against nixos-unstable on x86_64-linux; `quickemu` and `quickgui` built successfully.
- Built the `passthru.tests` version test.
- Exercised all installed binaries using their help/version output or, for `quickreport`, report generation.
- Evaluated the Quickemu derivation on x86_64-linux, aarch64-linux, aarch64-darwin, riscv64-linux, and loongarch64-linux.
- Applied the generated `postPatch` to the source for x86_64 and aarch64 and verified the resulting OVMF/AAVMF pairs.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests`.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.
- [x] Follows the automation/AI policy.

## Automation disclosure

Assisted by Pi coding agent using gpt-5.6-sol. The resulting changes and PR text were manually reviewed before submission.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/543321
base-commit: c8cc2fc99c489e553a317d29fb90cae2413c20f4
