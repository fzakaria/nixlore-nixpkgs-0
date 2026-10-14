From: "Fexiven" <Fexiven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] x1ctl: init at 0.3.0; nixos/x1ctl: init
Date: Wed, 14 Oct 2026 11:00:26 +0000
Message-ID: <573971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573971
X-GitHub-Login: Fexiven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds x1ctl, a control daemon, CLI and GUI for the Creative Sound Blaster X1 USB DAC/amp.
It lets Linux users switch Super X-Fi, set the on-device 10-band EQ and preamp, and
control headphone level/mute, which otherwise requires Creative's Windows app.

Homepage: https://github.com/Fexiven/x1ctl

- `x1d`: user daemon owning the X1's CDC control port, exposing state on D-Bus
- `x1ctl`: CLI
- `x1-gui`: egui window + StatusNotifier tray icon (wrapped with GL/Wayland/X11 libs it dlopens)
- installs a udev rule (uaccess, ModemManager exclusion), systemd user units, D-Bus
  service file, desktop entry and icon

Tested on NixOS unstable x86_64 with a real Sound Blaster X1 (firmware 1.0.220525.1100):
status/info, Super X-Fi toggle, EQ writes, volume/mute, the GUI and the tray.

Also adds a NixOS module: `services.x1ctl.enable = true;` installs the package and enables the udev rule, D-Bus service, `x1d` user service and (via `services.x1ctl.tray`, default on) the tray icon.

AI disclosure: package.nix was drafted with Claude Code (Claude Opus 5.5) and reviewed,
built and tested by me; the commit carries an `Assisted-by:` trailer. This PR description
was also drafted with it.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573971
base-commit: 304a6b2354a9dca62dd86e31e52f0dbac7f947ad
