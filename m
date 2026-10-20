From: "jeanbono" <jeanbono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.openrazer: install modules through modules_install
Date: Tue, 20 Oct 2026 08:42:59 +0000
Message-ID: <576293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576293
X-GitHub-Login: jeanbono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver copied its `.ko` files by hand, so no single-module certificates (`.ko.cer`) were generated, and `aggregateModules` now fails when it merges the certificates of external modules:
```
cat: kernel/drivers/hid/razeraccessory.ko.cer: No such file or directory
cat: kernel/drivers/hid/razermouse.ko.cer: No such file or directory
cat: kernel/drivers/hid/razerkraken.ko.cer: No such file or directory
cat: kernel/drivers/hid/razerkbd.ko.cer: No such file or directory
```
The upstream Makefile has no Kbuild install target, so this runs `modules_install` on the kernel build directory, as suggested in #575192 and done in #575724. The modules keep their `kernel/drivers/hid` location and, like in-tree modules, are stripped (`INSTALL_MOD_STRIP=1`, as in #575724) and compressed.

Part of #575192.

Tested by building `linuxPackages.openrazer` (6.18.57) and `linuxPackages_zen.openrazer` (7.2.11): each module now ships a `.ko.cer`, and `aggregateModules` succeeds with both kernels. The same change, applied as an override on a desktop with `hardware.openrazer.enable` (the loaded `.ko.xz` files are byte-identical to this PR's build), loads all four `razer*` modules and runs `openrazer-daemon`, and Polychromatic can still change the lighting of two Razer devices.

This change was investigated, written and tested with Claude Code (Claude Opus 5.5), and the commit carries an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576293
base-commit: 43aa19d0b8ff855376a7db6472359932782c2529
