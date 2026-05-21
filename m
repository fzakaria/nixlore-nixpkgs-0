From: "honsunrise" <honsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ubootNanoPCT4: fix build
Date: Thu, 21 May 2026 03:19:53 +0000
Message-ID: <522462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522462
X-GitHub-Login: honsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix U-Boot for the FriendlyElec NanoPC-T4 single-board computer (Rockchip RK3399).

The previous derivation manually assembled `idbloader.img` from an old Armbian `rkbin` snapshot and Rockchip miniloader binaries. With the current U-Boot package, the `nanopc-t4-rk3399_defconfig` build already produces `idbloader.img` when BL31 is provided through `armTrustedFirmwareRK3399`, so this keeps the package on the standard `buildUBoot` path and removes the stale `rkbin` override and custom `postBuild`.

I booted a NixOS image using this U-Boot on a FriendlyElec NanoPC-T4 and successfully ran `nix run nixpkgs#fastfetch` on the board.

https://github.com/user-attachments/assets/71c75692-2956-4131-8826-b9ca610d718e

cc @lopsided98

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/522462
base-commit: 3fbd42c4076928d6694079f24c5ca3e7cce5a076
