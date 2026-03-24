From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/i18n: allow imperative locale management via localectl
Date: Tue, 24 Mar 2026 09:04:08 +0000
Message-ID: <502971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502971
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch introduces a new `i18n.imperativeLocale` option which disables the static path assignments done in `nixos/modules/system/boot/systemd.nix`. This allows `localectl` and `systemd-localed` as a whole to manage locale/keyboard settings at runtime.

To continue respecting `i18n.defaultLocale` and `console.keyMap`, temporary files are created at `/etc/locale.conf` and `/etc/vconsole.conf` respectively.
These will be read by `systemd-localed` at initial boot but immediately overwritten on any imperative change.

Removes the need for certain DEs to use NixOS-specific compilation flags such as https://github.com/pop-os/cosmic-initial-setup/pull/64/changes#diff-294fa088fb0ea271c487889f06cf466f0fa6670fc861e8a45ad1f22881b0309e

Recommend COSMIC module (`nixos/modules/services/desktop-managers/cosmic.nix`) to be adjusted to enable imperative locale and timezone management:
```nix
time.timeZone = null;
i18n.imperativeLocale = true;
```
Can be tested by setting the following:
```nix
  # Enable imperative setting
  i18n.imperativeLocale = true;

  # Due to:
  # https://github.com/NixOS/nixpkgs/issues/267101 and https://github.com/NixOS/nixpkgs/issues/286283
  # `localectl list-locales` and `localectl list-keymaps` both do not work
  # In addition `localectl set-keymap` will also complain about missing keymaps
  # Temporary, dirty alternative to the proper fix https://github.com/NixOS/nixpkgs/pull/445146
  systemd.tmpfiles.rules = [
    "L /usr/lib/locale/locale-archive - - - - /run/current-system/sw/lib/locale/locale-archive"
    "L /usr/share/keymaps - - - - ${pkgs.kbd}/share/keymaps"
  ];
```
Closes: https://github.com/NixOS/nixpkgs/issues/502636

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
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/502971
base-commit: 093336a262aa51ada64b1c022681ab46bbb69ecc
