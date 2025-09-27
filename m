From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/grub: add support for loading deviceTree
Date: Sat, 27 Sep 2025 07:44:05 +0000
Message-ID: <446563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446563
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grub do have support for loading deviceTree from filesystem and pass it to linux.
See https://www.gnu.org/software/grub/manual/grub/html_node/devicetree.html.
Here we implement deviceTree support for grub module.

## Things done
1. Fix `efi_uga module not available` on aarch64-linux platform when using grub. (efi_uga is only available on x86)
2. Add support for nixos grub module to load deviceTree if hardware.deviceTree.name is specified.
3. The option boot.loader.loadDeviceTree, renamed from boot.loader.systemd-boot.installDeviceTree, now provides generic device tree loading support for bootloaders.
4. A new bootspec field, org.nixos.grub, is introduced to store generation’s device-tree information.

## Future plan
1.  implement deviceTree support for limine
2.  [RFC] migrate the systemd-boot bootspec field "org.nixos.systemd-boot".deviceTree to "org.nixos.bootspec.v2".deviceTree. It will just work with a simple replacement, however it brokes compatibility with legacy configuration and prevent rolling back to legacy onfiguration.
3. make generic-exlinux to use bootspec "org.nixos.bootspec.v2"

cc @jfly  @jmbaur  for your comment.

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446563
base-commit: 184ca6e55f54c1d947dd12dad3d5df14fae4c125
