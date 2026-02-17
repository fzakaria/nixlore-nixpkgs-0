From: "Bastian" <Bastian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.gtk4-desktop-icons-ng-ding: fix crash due to missingGTK3 schema
Date: Tue, 17 Feb 2026 14:07:49 +0000
Message-ID: <491400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491400
X-GitHub-Login: Bastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/274129 which broke (again) in 25.11.

The DING extension subprocess crashes in a loop because gnome-shell's `XDG_DATA_DIRS` does not include GTK3 schema paths on NixOS 25.11. This causes the lookup of `org.gtk.Settings.FileChooser` via `GioSSS.get_default()` to return null, and the subsequent `new Gio.Settings({settings_schema: null})` throws.

The error from `journalctl --user -b -g "ding|desktop.icon|gtk4-ding"`:
```
[...]
Feb 11 10:03:24 bop .gnome-shell-wr[3775]: Adw-DING: (gjs:12409): Gjs-CRITICAL **: 10:03:24.098: JS ERROR: Error: Value of property 'settings_schema' is not of type Gio.SettingsSchema
Feb 11 10:03:24 bop .gnome-shell-wr[3775]: Adw-DING: _init@resource:///org/gnome/gjs/modules/core/overrides/Gio.js:793:23
Feb 11 10:03:24 bop .gnome-shell-wr[3775]: Adw-DING: Preferences@file:///run/current-system/sw/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/preferences.js:52:28
Feb 11 10:03:24 bop .gnome-shell-wr[3775]: Adw-DING: _finishStartUp@file:///run/current-system/sw/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adw-ding.js:185:17
Feb 11 10:03:24 bop .gnome-shell-wr[3775]: Adw-DING: _onCommandLine@file:///run/current-system/sw/share/gnome-shell/extensions/gtk4-ding@smedius.gitlab.com/app/adw-ding.js:146:26
Feb 11 10:03:24 bop .gnome-shell-wr[3775]: Adw-DING: _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:263:34
[...]
```
Fixed by adding the GTK3 GSettings schema path via `new_from_directory()`, analogous to the existing Nautilus schema fix from #233903.

I tested it by rebuilding my system to this patch (applied on the `nixos-25.11` branch and not `master`, but this shouldn't make a difference) using `sudo nixos-rebuild switch --flake . --override-input nixpkgs path:<path-on-my-local-machine>` after which the Desktop icons worked again.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/491400
base-commit: 2dda182918e5e27e19cd73fc0c3391e16b822d3b
