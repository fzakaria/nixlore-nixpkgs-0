From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen: Use OVMF-xen (`OvmfXen`) instead of generic OVMF `OvmfPkgX64`
Date: Sun, 17 May 2026 18:32:55 +0000
Message-ID: <521336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521336
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs #521333

Fixes #458070

Back when we switched from fat Xen, we linked the Xen package against SeaBIOS, OVMF and iPXE from Nixpkgs. But the OVMF from Nixpkgs, is intended for the KVM+QEMU combination, using it for Xen HVM will sometimes cause unexpected issues, due to incorrect handling of firmware personality.

I did some experiments with the current implementation:

- NixOS built elsewhere with `xen_blkfront` installed: ok
- NixOS Live CD: failed (DomU crash stop after OS selection and boot-loop)
- Windows 11 Installation CD: failed (BSOD with `0xc0000225`)
- Pre-installed Windows 11: failed (auto-repair, then BSOD with `0xc0000411`)
- Pre-installed Windows 11, PV driver installed: failed (same)

By pointing `--with-system-ovmf` to `OVMF-xen`, all issues mentioned above just disappear.

This issue was also [reported on Fedora Bugzilla](https://bugzilla.redhat.com/show_bug.cgi?id=2170730). They mentioned that the EDK2 upstream has removed Xen support from `OvmfPkgX64` in favor of `OvmfXen`, with version `edk2-stable202108`.

@NixOS/xen-project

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
GitHub: https://github.com/NixOS/nixpkgs/pull/521336
base-commit: e3dd232ba00b252027cb4d60100eb6960030e312
