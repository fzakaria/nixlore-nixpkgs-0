From: "elfenermarcell" <elfenermarcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rtl8761b-firmware: rtk1395 -> 162105963
Date: Mon, 02 Feb 2026 17:42:27 +0000
Message-ID: <486340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486340
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This firmware is a mess, there isn't really an "official" release, there are just a bunch of files floating around on the internet.

The previous version of this package was actually redundant, as those files (with what looks to be the same version, though the files differ) are already in the `linux-firmware` package.

This PR downgrades the firmware files in this package to an older version to resolve an issue with bluetooth devices (mostly xbox controllers, but I can also reproduce it with my headphones) randomly reconnecting.

It's also [packaged in the AUR](https://aur.archlinux.org/packages/rtl8761b-firmware), I chose to use the same version number, which is from the system log, converted to decimal:
```
kernel: Bluetooth: hci0: RTL: fw version 0x09a98a6b
```
(I have no idea how to extract the version any other way, but the prev version which is also in `linux-firmware` is `0xdfc6d922`)

I haven't found any reason to use the newer firmware (but again, there's no documentation or proper source for it)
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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/486340
base-commit: 6d5110814fd43bab1c9d2f143c4828dc63e52d45
