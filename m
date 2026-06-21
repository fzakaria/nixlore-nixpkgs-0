From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pinentry-{all,curses,emacs,gnome3,gtk2,qt,qt5,tty,mac}: migrate to by-name, use finalAttrs
Date: Sun, 21 Jun 2026 14:59:00 +0000
Message-ID: <533941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533941
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request introduces new Nix packages for several `pinentry` variants (`pinentry-all`, `pinentry-curses`, `pinentry-emacs`, `pinentry-gnome3`, and `pinentry-gtk2`). Each package is defined in its own `package.nix` file and includes patches to improve build system compatibility and support for gettext 0.21. The packaging approach is modular, with each variant specifying its build flavors and dependencies, and all share a consistent patching and configuration strategy.

The most important changes are:

### New Pinentry Packages

* Added new `package.nix` files for `pinentry-all`, `pinentry-curses`, `pinentry-emacs`, and `pinentry-gnome3`, each defining a Nix derivation with appropriate build flavors, dependencies, and configuration for their respective variants. (`pkgs/by-name/pi/pinentry-all/package.nix` [[1]](diffhunk://#diff-0024ea133684bfcde2ae13b6b204dc0380090ccbc626653c553c5bfc67f5473dR1-R154) `pkgs/by-name/pi/pinentry-curses/package.nix` [[2]](diffhunk://#diff-15eb432312ff8da32232dac81d70940a715e3d6b3183883538c447350cb15915R1-R150) `pkgs/by-name/pi/pinentry-emacs/package.nix` [[3]](diffhunk://#diff-2b9408f69a3d92712d3cc2e2eab62936a1cc53bb4f94c62539fd8a91e7eac8a3R1-R151) `pkgs/by-name/pi/pinentry-gnome3/package.nix` [[4]](diffhunk://#diff-a89e22335add5cef832db24a23a6e356ec01c0d32fe38b991c20178cb8bebf89R1-R151)

### Build System Compatibility

* Added `autoconf-ar.patch` to each variant to ensure the correct `ar` tool is used during the build, improving portability and fixing issues with toolchain detection. (`pkgs/by-name/pi/pinentry-curses/autoconf-ar.patch` [[1]](diffhunk://#diff-e156ab30c7ff42439a151b21de829dbafb56bb90c127b1926aa2947c847a76caR1-R35) `pkgs/by-name/pi/pinentry-emacs/autoconf-ar.patch` [[2]](diffhunk://#diff-e156ab30c7ff42439a151b21de829dbafb56bb90c127b1926aa2947c847a76caR1-R35) `pkgs/by-name/pi/pinentry-gnome3/autoconf-ar.patch` [[3]](diffhunk://#diff-e156ab30c7ff42439a151b21de829dbafb56bb90c127b1926aa2947c847a76caR1-R35) `pkgs/by-name/pi/pinentry-gtk2/autoconf-ar.patch` [[4]](diffhunk://#diff-e156ab30c7ff42439a151b21de829dbafb56bb90c127b1926aa2947c847a76caR1-R35)

### Gettext Support

* Added `gettext-0.25.patch` to each variant to update the build system for compatibility with gettext 0.21, including macro directory configuration and improved iconv checks. (`pkgs/by-name/pi/pinentry-curses/gettext-0.25.patch` [[1]](diffhunk://#diff-0d31b76a6374db3cab60b09b463b6aa0b068db631d6b0a8fc7feb5a28ef1381eR1-R29) `pkgs/by-name/pi/pinentry-emacs/gettext-0.25.patch` [[2]](diffhunk://#diff-0d31b76a6374db3cab60b09b463b6aa0b068db631d6b0a8fc7feb5a28ef1381eR1-R29) `pkgs/by-name/pi/pinentry-gnome3/gettext-0.25.patch` [[3]](diffhunk://#diff-0d31b76a6374db3cab60b09b463b6aa0b068db631d6b0a8fc7feb5a28ef1381eR1-R29) `pkgs/by-name/pi/pinentry-gtk2/gettext-0.25.patch` [[4]](diffhunk://#diff-0d31b76a6374db3cab60b09b463b6aa0b068db631d6b0a8fc7feb5a28ef1381eR1-R29)

### Modular Flavor Handling

* Each package uses a `buildFlavors` list and a `flavorInfo` attribute set to flexibly enable or disable pinentry frontends (e.g., curses, tty, gnome3, emacs), allowing for easy customization and extension. (`pkgs/by-name/pi/pinentry-all/package.nix` [[1]](diffhunk://#diff-0024ea133684bfcde2ae13b6b204dc0380090ccbc626653c553c5bfc67f5473dR1-R154) `pkgs/by-name/pi/pinentry-curses/package.nix` [[2]](diffhunk://#diff-15eb432312ff8da32232dac81d70940a715e3d6b3183883538c447350cb15915R1-R150) `pkgs/by-name/pi/pinentry-emacs/package.nix` [[3]](diffhunk://#diff-2b9408f69a3d92712d3cc2e2eab62936a1cc53bb4f94c62539fd8a91e7eac8a3R1-R151) `pkgs/by-name/pi/pinentry-gnome3/package.nix` [[4]](diffhunk://#diff-a89e22335add5cef832db24a23a6e356ec01c0d32fe38b991c20178cb8bebf89R1-R151)

### Consistent Patch Application

* All variants conditionally apply an additional patch for GTK2 input grabbing if the `gtk2` flavor is enabled, ensuring consistent behavior and reliability across builds. (`pkgs/by-name/pi/pinentry-all/package.nix` [[1]](diffhunk://#diff-0024ea133684bfcde2ae13b6b204dc0380090ccbc626653c553c5bfc67f5473dR1-R154) `pkgs/by-name/pi/pinentry-curses/package.nix` [[2]](diffhunk://#diff-15eb432312ff8da32232dac81d70940a715e3d6b3183883538c447350cb15915R1-R150) `pkgs/by-name/pi/pinentry-emacs/package.nix` [[3]](diffhunk://#diff-2b9408f69a3d92712d3cc2e2eab62936a1cc53bb4f94c62539fd8a91e7eac8a3R1-R151) `pkgs/by-name/pi/pinentry-gnome3/package.nix` [[4]](diffhunk://#diff-a89e22335add5cef832db24a23a6e356ec01c0d32fe38b991c20178cb8bebf89R1-R151)

These changes modernize and modularize the packaging of `pinentry` variants, improve build reliability, and ensure compatibility with recent toolchains and gettext versions.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/533941
base-commit: dff4a48252002122f50a4b3c7634ad1a21710c41
