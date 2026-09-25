From: "northbymidwest" <northbymidwest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vmware-guest: fix clipboard and DnD on Wayland Gnome
Date: Fri, 25 Sep 2026 23:40:47 +0000
Message-ID: <567001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567001
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VMware clipboard and drag-and-drop didn't work on Wayland-only desktops (e.g. GNOME 50, which no longer has an X11 session):

- `headless` defaulted to `!services.xserver.enable`, so Wayland-only desktops got `open-vm-tools-headless`, which has no `dndcp` plugin. It now checks `services.graphical-desktop.enable` instead which itself defaults to `xserver.enable || displayManager.enable`.
- `vmware-user` was only started from X11 `sessionCommands`. The package's own XDG autostart entry is picked up, but it and `sessionCommands` both ran `vmware-user-suid-wrapper` from the store, where it isn't setuid, so it can't open vmblock (file drag-and-drop) or `/dev/uinput` (needed on Wayland). The module now shadows the autostart entry in `/etc/xdg/autostart` and points both at `security.wrapperDir`.

`sessionCommands` is kept so window-manager-only X11 sessions, which don't run XDG autostart unless `runXdgAutostartIfNone` is set, keep working. X11 desktops that also honour autostart already started the agent twice before this change.

Tested on a NixOS 26.05 VMware guest running GNOME on Wayland, with no local workarounds: `vmtoolsd -n vmusr` starts at login as the user with `--blockFd` and `--uinputFd`, and copy/paste and file drag-and-drop from the host both work.

This doesn't resolve the general issues with the VMware plugin in Wayland (there are a number of forks of the VMware Tools that do fix these to varying degrees). This just makes the existing tools start up correctly and function in environments like Gnome that have a good X11-Wayland bridge.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

## AI disclosure
The change, commit message, and this description were drafted with Claude Code (Claude Opus 5.5), then reviewed and tested by me on the VM described above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567001
base-commit: 367b4782b46a54f814275504ca6ded35c9621653
