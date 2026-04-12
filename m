From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] proton-vpn-cli: 1.0.0 -> 1.0.1, python3Packages.proton-vpn-api-core: 4.19.1 -> 5.0.1, proton-vpn: 4.15.2 -> 4.15.3
Date: Sun, 12 Apr 2026 10:24:45 +0000
Message-ID: <509227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509227
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR brings the Linux ProtonVPN packages to the latest upstream api-core major version. (v5.x)

The three packages are coupled via `debian/control` pins, so they should move together:
- `proton-vpn-gtk-app v4.15.3` pins `python3-proton-vpn-api-core (>= 5.0.0)`.
- `proton-vpn-cli v1.0.1` pins `python3-proton-vpn-api-core (>= 5.0.0)` at build time.
- `proton-vpn-api-core 5.0.0` is upstream's breaking release ("Packet capture groundwork"); `5.0.1` is the stabilizing patch.

Changes:
- `python3Packages.proton-vpn-api-core`: 4.19.1 → 5.0.1
- `proton-vpn-cli`: 1.0.0 → 1.0.1
- `proton-vpn` (Linux/GTK): 4.15.2 → 4.15.3

Already at upstream latest, confirmed unchanged by this PR:
- `python3Packages.proton-core` 0.7.0
- `python3Packages.proton-keyring-linux` 0.2.1
- `python3Packages.proton-vpn-daemon` 0.13.6
- `python3Packages.proton-vpn-local-agent` 1.6.1

Upstream references:
- https://github.com/ProtonVPN/proton-vpn-gtk-app/blob/v4.15.3/debian/control
- https://github.com/ProtonVPN/python-proton-vpn-api-core/blob/v5.0.1/versions.yml
- https://github.com/ProtonVPN/proton-vpn-cli/blob/v1.0.1/debian/control

Validation (x86_64-linux):
- `NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#proton-vpn .#proton-vpn-cli .#python3Packages.proton-vpn-api-core .#python3Packages.proton-vpn-daemon --no-link` all four derivations build on the current `master`; the GTK app's `pytestCheckHook` phase passes the upstream unit tests.
- `protonvpn --help` from the built `proton-vpn-cli` renders the top-level CLI banner with `1.0.1`.
- `protonvpn-app --help` / `protonvpn-app --version` from the built `proton-vpn` reach `APP:PROCESS_START` and print `4.15.3`, confirming the startup import graph resolves against api-core 5.0.1.
- GTK GUI end-to-end: the main window renders correctly, the login and system keyring flow works, and a VPN connect/disconnect completes successfully.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/509227
base-commit: b4ecb3644ba49c40d6930796a49caf9ff86ba870
