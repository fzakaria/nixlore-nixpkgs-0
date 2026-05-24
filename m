From: "HoppenR" <HoppenR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ddcutil: 2.2.6 -> 2.2.7
Date: Sun, 24 May 2026 13:31:38 +0000
Message-ID: <523616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523616
X-GitHub-Login: HoppenR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `ddcutil` from 2.2.6 to 2.2.7.

This release fixes a bug where certain i2c connector errors were printed to `stdout` instead of `stderr`, breaking some scripts.

### Upstream Release Notes Summary

- Contains extensive changes to `libddcutil` for detecting display connection/disconnection.
- Fixes several bugs triggered by KDE PowerDevil.
- Addresses transient `EACCES` errors some users have experienced.

### Build Fixes
* Upstream commit [`93f07cc`](https://github.com/rockowitz/ddcutil/commit/93f07cc1addd2c52d4691aed29d470dc15ad407d) ("link libacl") introduced a hard requirement for `libacl`. Added `acl` to `buildInputs` to resolve the configuration phase failure.
* Upstream commit [`b6a6bee`](https://github.com/rockowitz/ddcutil/commit/b6a6bee1171bea4c3314dbf3d22248eadd951403) ("new source file src/util/dbus_util.c/h") introduced a new `dbus_util` component to track system sleep resumes via `systemd-logind`. Added `dbus` to `buildInputs` to prevent downstream linkage failures (e.g., `clightd`, `powerdevil`), which were failing with:
```text
/nix/store/...-ddcutil-2.2.7/lib/libddcutil.so: undefined reference to `ldbus_start_sleep_watch_thread'
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523616`
Commit: `ccf5b48c1f1f4c74033b3af9a4949cb4b73bbae4`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- clight
- clightd
- ddcui
- ddcutil
- ddcutil-service
- enlightenment.enlightenment
- fastfetch
- gnomeExtensions.brightness-control-using-ddcutil
- gummy
- kdePackages.kdeplasma-addons
- kdePackages.plasma-desktop
- kdePackages.plasma-setup
- kdePackages.powerdevil
- luminance
- noctalia-shell
- plasma-panel-colorizer
- plasma-panel-spacer-extended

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/523616
base-commit: 3288ec4f5d1733f43e5bdf93192428f86efc1665
