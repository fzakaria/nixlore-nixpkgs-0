From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] hypr*: Enable separateDebugInfo
Date: Thu, 02 Jul 2026 16:18:02 +0000
Message-ID: <537866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537866
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables a .debug output for hyprland, its dependencies (e.g. aquamarine and hyprutils), hyprlock, and other hypr* packages. This way if Hyprland or other hypr* applications crash, debug symbols can be pulled to diagnose the core dump.

## Things done

I've verified that the .debug output is created and gdb can load its symbols for the Hyprland binary. I also confirmed that the .debug output is populated with symbols for each of the packages this PR enables separateDebugInfo for.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `3be1d06f6d7f0a5dec618f98384f08430a968ee3`

---
### `x86_64-linux`

  :x: 4 packages failed to build: *(I've confirmed all of these also fail to build without this PR)*

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.imgborders

  :white_check_mark: 37 packages built:

- aquamarine
- grimblast
- hdrop
- hyprcursor
- hyprgraphics
- hypridle
- hyprland
- hyprland-qt-support
- hyprland-qtutils
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprspace
- hyprlang
- hyprlauncher
- hyprlock
- hyprmagnifier
- hyprmoncfg
- hyprpanel
- hyprpaper
- hyprpicker
- hyprpolkitagent
- hyprpwcenter
- hyprshade
- hyprshell
- hyprshot
- hyprshutdown
- hyprsunset
- hyprsysteminfo
- hyprtoolkit
- hyprutils
- hyprwire
- nwg-panel
- xdg-desktop-portal-hyprland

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
GitHub: https://github.com/NixOS/nixpkgs/pull/537866
base-commit: 09bc150b05feaf4586fcbc3e367f0dd8be31b764
