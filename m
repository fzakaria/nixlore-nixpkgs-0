From: "auscyber" <auscyber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] karabiner-dk: init at 6.2.0
Date: Sun, 21 Sep 2025 07:02:59 +0000
Message-ID: <444872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444872
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **maintainers: add auscyber**
- **karabiner-dk: add karabiner driverkit package**

Added karabiner driverkit hid device.

This is bundled with karabiner-elements specifically, however kanata and other keybind applications on mac may use different versions. kanata has been updated to use 6.2.0, which doesn't seem to be  used by karabiner-elements and should be considered separate.

The package is notarized, and needs to stay notarized for injection into the macos kernel and therefore fixup is disabled. Additionally, the ._embedded_profile part would normally be scrubbed by fixup, however we need to manually remove that for notarization to maintain while not removing CodeSignature files.

Currently I am working on adding proper modules for this to nix-darwin, so that kanata and kmonad can work on macos properly but firstly this needs to be added to nixpkgs separate from karabiner-elements.

Kanata has a couple thousand stars on github and open prs for home-manager, so this is integral for it to work on macos

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444872
base-commit: bd8736b95b1a9170a7dcfd1c39e6bb3348f9c357
