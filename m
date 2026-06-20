From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flameshot: 13.3.0 -> 14.0.0
Date: Sat, 20 Jun 2026 12:56:56 +0000
Message-ID: <533614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533614
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates Flameshot to the next major release version, 14.0.0.
Release notes: https://github.com/flameshot-org/flameshot/releases/tag/v14.0.0
Diff: https://github.com/flameshot-org/flameshot/compare/v13.3.0...v14.0

For clarity and to avoid previous situation repeating, I would like to explicitly mention significant changes in the software's functionality here (this information will also be added to the Flameshot NixOS wiki page):
- **Flameshot uses XDG desktop portal calls for screenshotting by default**. Users on either X11 or Wayland Desktop environments will not notice this change as those provide sane portal configurations. Window manager users, on the other hand, will need to include a portal that provides an "Access" interface (`xdg-desktop-portal-gtk` as the generic choice) as well as one with a "Screenshot" interface.
For Wayland WMs, that is often `xdg-desktop-portal-wlr`, while X11 users have no such options. Instead, they will need to use the *Legacy X11 Screenshot Fallback* option in the Flameshot GUI config. Those with the Home Manager module for Flameshot can instead set `useX11LegacyScreenshot = true`

- **On multi-monitor setups, screenshotting will trigger a monitor selection prompt**. This is contrast with the pre-v14 behaviour, where capturing was rendered across all screens. Users on X11 may disable this behaviour by setting *Capture active monitor (skip monitor selection)* in Flameshot GUI config. Those with the Home Manager module for Flameshot can instead set `captureActiveMonitor=true`.
Wayland users are unable to disable this due to its security design, lack of cross-platform solutions, and sheer variability in setups as per upstream. Instead, they can change their bind to `flameshot screen -e`. This will capture the currently active display (wherever the cursor is) and open the GUI editor. Note that is apparently doesn't always currently function as intended.

- **X11 Window manager users may experience incorrect capture renders**. That is, instead of opening as an overlay, it might open as a separate window instead. I don't know why or that happens, but that is the reality currently.

These are the main changes that I believe are worth mentioning (and am aware of).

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/533614
base-commit: ac3e035726a6ef03443efdeffff79b45d773ab5f
