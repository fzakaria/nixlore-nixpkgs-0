From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dbus: register D-Bus service packages in services.dbus.packages
Date: Wed, 07 Oct 2026 02:53:31 +0000
Message-ID: <571158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571158
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#549241 stops the D-Bus daemons from searching the system profile, so a package's D-Bus configuration only reaches them once a module lists it in services.dbus.packages.

The packages were selected mechanically: nix-index was queried for every package carrying dbus-1 configuration, hits whose paths are only empty directories or symlinks were dropped, and the remaining names were matched against nixos/modules both as pkgs.NAME references and as mkPackageOption defaults, which text search alone misses.  The result was then checked by evaluation: for 45 NixOS configurations, environment.systemPackages was compared against services.dbus.packages and every unregistered package reported.  Only systemd stays out, since #549241 registers it itself.

A registration mirrors the statement that installs the package, its conditions and its excludePackages filter included, so environment.plasma6.excludePackages drops a package from both sides.  Packages that only reach systemd.packages, services.udev.packages or the X11/Wayland session path stay out, as do those only reachable through xdg.portal.extraPortals, which config/xdg/portal.nix covers.

Merge together with (or after) #549241: on master alone system.path is still a D-Bus search path, so each registered package is found twice.

Assisted-by: omp:Space Bunny Alpha

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571158
base-commit: d261affe5e054396f3bf4ec799f304827b7f8b85
