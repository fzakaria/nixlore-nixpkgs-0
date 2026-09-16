From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/iwd: do not start at boot when used as NetworkManager backend
Date: Wed, 16 Sep 2026 15:48:55 +0000
Message-ID: <563952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563952
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When NetworkManager is configured with `wifi.backend = "iwd"`, it initiates communication with iwd on-demand via D-Bus activation (`net.connman.iwd`).

Eagerly starting `iwd.service` at boot (`wantedBy = [ "multi-user.target" ]`) races with the kernel and udev creating the wireless interface (`wlan0`). Because the NixOS module enables `DriverQuirks.DefaultInterface = "?*"` in this mode, iwd attempts to bind an interface immediately, logs:
  "No default interface for wiphy 0"
and never retries when udev finishes creating the interface moments later.

Fix this by omitting `multi-user.target` from `wantedBy` when NetworkManager is enabled with `wifi.backend = "iwd"`, leaving iwd to be started on-demand by NetworkManager via D-Bus activation once the wireless device exists.

Closes #551427

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563952
base-commit: 9338b751604bf83a7084698ef0d12d3500b82dfc
