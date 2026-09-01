From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: Fix booting under qemu's IBM pSeries emulation
Date: Tue, 01 Sep 2026 22:54:56 +0000
Message-ID: <558934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558934
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qemu-system-ppc64 -machine pseries,x-vof=off` configures qemu to emulate an IBM pSeries machine with Slimline Open Firmware. By default, drives in that mode will be attached via IBM's Virtual SCSI interface, which requires the `ibmvscsi` kernel module to be usable.

To make `ibmvscsi` available during stage 1 of booting, build it into the kernel. The same was done with IDE support, for booting on Power Macintosh G5s with an IDE-attached optical drive.

---

Context in the Exotic Nix Targets room on Matrix: https://matrix.to/#/!pbdtvoHxUGLhcEvnlu:nixos.org/$vGXnasze4hX3jaN4WiNsE9jku8azwZuf1TuLlgHy_5o?via=nixos.org&via=matrix.org&via=nixos.dev

https://github.com/user-attachments/assets/86d81982-588d-4cc2-8b65-4eb3d0f5af46

Alternatively, ensuring that `ibmvscsi` is in the initrd on big-endian 64-bit POWER would also make this work.

## Things done

- Built on platform:
  - [x] x86_64-linux (no-op)
  - [ ] aarch64-linux
  - [x] powerpc64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
      See screenshot :)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/558934
base-commit: e88c6bc364fd275a07d097b8ab31d301cc2b5a70
