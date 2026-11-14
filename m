From: "clement-songis" <clement-songis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] refind: fix SetMem() calls with gnu-efi >= 3.0.18
Date: Sat, 14 Nov 2026 19:03:07 +0000
Message-ID: <588305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588305
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu-efi 3.0.18 made `SetMem()` an `EFIAPI` function, which is `ms_abi` on x86_64. rEFInd only defines `EFIAPI` as `ms_abi` for TianoCore builds, so our gnu-efi build calls `SetMem()` with the SysV ABI: the function reads its size from the register holding the value (0) and clears nothing.

The most visible effect is `showtools`: the default tool list is never cleared, so the configured tools only overwrite its first entries and the remaining defaults are still shown after them. With `showtools shutdown,firmware`, the tools row shows `shutdown, firmware, about, shutdown, reboot, firmware`. Volume UUIDs and nanojpeg's `memset` go through the same call.

Upstream fixed the `CopyMem()` half of that gnu-efi change in 189e4056 (`MyCopyMem()` through `gBS->CopyMem()`), but `SetMem()` is still called directly on master, and there has been no release since 0.14.2. This applies Gentoo's patch, which adds the matching `MySetMem()` wrapper through `gBS->SetMem()` (https://bugs.gentoo.org/934474), fetched from gitweb.gentoo.org at a fixed commit.

Tested by booting `refind_x64.efi` in QEMU/OVMF with the same ESP, `refind.conf` and theme: before the patch the tools row shows the duplicated defaults; after it, it shows only `shutdown, firmware`, and the screen is pixel-identical to the official SourceForge binary (built with TianoCore).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Booted `refind_x64.efi` in QEMU/OVMF (x86_64) and compared the menu with the official binary.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---

AI disclosure: the root-cause analysis, the QEMU reproduction, the commit and this description were produced with Claude Code (Claude Opus 5.5) and reviewed by me before submission. The commit carries the matching `Assisted-by:` trailer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588305
base-commit: 77afac0b5f97acecfb9dbb5cda1def950f61f1c1
