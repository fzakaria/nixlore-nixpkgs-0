From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Sun, 23 Aug 2026 19:24:55 +0000
Message-ID: <555829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `programs.caelestia-shell`, a NixOS module for Caelestia Shell.
Caelestia Shell is a desktop shell for Wayland and Hyprland.

The module installs the shell, the CLI, Qt and GTK integration, clipboard tools, and fonts.
It also enables the services that the shell uses for audio, battery, accounts, keyring, Polkit, and real-time scheduling.
The module sets these services with `lib.mkDefault`, so you can override them.

The `package` option replaces the shell package.
The `systemd` options start the shell from a systemd user service and select the target.
The default target is `graphical-session.target`.
The service includes `procps` and `libnotify` in its `PATH`.
It also includes `fprintd` and Howdy when their services are enabled.
The shell and its CLI call `pidof`, `pkill`, `notify-send`, `fprintd-list`, and `howdy` at runtime.

The module also has these options:

- `polkit.enable` (default `true`) runs `polkit-gnome` as a systemd user service.
- `resizer.enable` runs the Caelestia window resizer daemon.
- `recommendedServices.enable` (default `true`) enables Hyprland with UWSM, NetworkManager, Bluetooth, I2C, Power Profiles Daemon, GeoClue2, and GPU Screen Recorder. UWSM is a systemd session wrapper for Wayland compositors. Set this option to `false` to manage these services yourself.
- `portal.enable` enables `xdg-desktop-portal`, sets the Hyprland portal preference, and installs `xdg-desktop-portal-gtk` by default. Add other backends with `portal.extraPortals`.
- `cursor.enable` and `icons.enable` install and set the Bibata-Caelestia cursor and Papirus icon themes.

The PR adds a module manual page, option redirects, and a NixOS 26.11 release note.

I tested the module on `x86_64-linux` in a Hyprland/UWSM session.
I made sure that the shell, Polkit agent, resizer, portals, themes, and recommended services work.
I did not add a NixOS VM test.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555829
base-commit: f10d39440da371b968d834ff505f630b917d0893
