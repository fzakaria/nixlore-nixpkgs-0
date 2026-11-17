From: "silver-zxy" <silver-zxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] waydroid, nixos/waydroid: install the systemd unit and use it
Date: Tue, 17 Nov 2026 09:58:01 +0000
Message-ID: <589436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589436
X-GitHub-Login: silver-zxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The waydroid package ships a D-Bus activation file, `id.waydro.Container.service`, that names `SystemdService=waydroid-container.service`, but it was built with `USE_SYSTEMD=0`, so the unit itself wasn't installed. Outside NixOS, activating `id.waydro.Container` therefore fails, because there is no unit to start. Falling back to the D-Bus file's `Exec=` doesn't help either: it passes `-w`, which waydroid removed in 1.6.0 (upstream PR: [waydroid/waydroid#2450](https://github.com/waydroid/waydroid/pull/2450)).

This PR has two commits:

- **waydroid: install the systemd unit**: installs upstream's `waydroid-container.service` and points its `ExecStart` at `$out/bin/waydroid`.
- **nixos/waydroid: use the unit from the package**: the module used to define `waydroid-container` itself, but that unit was the same as upstream's: same `BusName`, `UMask` and `ExecStart`, and `Type=dbus` is implied by `BusName=`. The module now adds the package to `systemd.packages` and keeps only `wantedBy = [ "multi-user.target" ]`, since `[Install]` sections from `systemd.packages` aren't applied. NixOS writes that as an `overrides.conf` drop-in. Future upstream changes to the unit will reach NixOS without changes to the module.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

cc @Bot-wxt1221

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589436
base-commit: 0bff4e3fa5015c63da8da99c9e90b18387a88242
