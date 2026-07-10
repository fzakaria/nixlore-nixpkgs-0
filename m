From: "skelettor" <skelettor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/openlinkhub: add NixOS module
Date: Fri, 10 Jul 2026 09:12:06 +0000
Message-ID: <540259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540259
X-GitHub-Login: skelettor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module `services.hardware.openlinkhub` for [OpenLinkHub](https://github.com/jurkovic-nikola/OpenLinkHub), an open-source controller daemon for Corsair iCUE LINK hubs, AIOs and supported HID/USB peripherals.

The package is already in nixpkgs but the binary alone is not usable: it requires a systemd service, udev rules, and hardware group permissions.

## What this adds

- `nixos/modules/services/hardware/openlinkhub.nix` — NixOS module
  - `services.hardware.openlinkhub.enable` / `.package`
  - Dedicated `openlinkhub` system user and group
  - Patched udev rules: upstream uses `OWNER="openlinkhub"` (requires root); we replace it with `GROUP="openlinkhub"` so the daemon runs unprivileged
  - `StateDirectory` at `/var/lib/openlinkhub`; `preStart` seeds `database/` from the store on first run (no-clobber, preserves user data)
  - `WorkingDirectory` pointing at the state dir so the daemon finds `web/`, `static/` and `database/` via symlinks
  - Tight systemd sandboxing (`NoNewPrivileges`, `ProtectSystem=strict`, `DevicePolicy=closed`, `DeviceAllow` for hidraw/usb/uinput, etc.)
  - `Restart=always` with 5 s delay to handle the udev-race on first boot
- `nixos/modules/services/hardware/openlinkhub.md` — module documentation
- `nixos/tests/openlinkhub.nix` — NixOS integration test (service starts, port 27003 open, HTTP 200, database seeded, correct user)

## Why no Home Manager module

OpenLinkHub's user-space installation still requires system-level udev rules and a system group — both root operations. A pure Home Manager module cannot provide a working setup on its own; this is documented in the Limitations section.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

> **AI disclosure**: This module was developed with AI assistance (Claude Code). The implementation, logic, and NixOS conventions were reviewed and validated manually, including a VM boot test confirming the service starts, the web UI is reachable on port 27003, and hardware access works.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/540259
base-commit: f1008eeb1b51a20caa9c62188e41769f04459ce7
