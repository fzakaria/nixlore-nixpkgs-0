From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] somewm, nixos/somewm: init
Date: Mon, 12 Oct 2026 07:23:58 +0000
Message-ID: <573086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the somewm wayland compositor, an AwesomeWM port to wayland, along with a `programs.somewm` NixOS module.
Homepage: https://somewm.org/
Source: https://github.com/trip-zip/somewm

The package wraps somewm with `-s` to import `WAYLAND_DISPLAY` and `XDG_CURRENT_DESKTOP` into the systemd and D-Bus environments. xdg-desktop-portal-wlr needs both for screencast.

The trailing `cat > /dev/null` drains the pipe somewm opens for the startup command. Without it, apps launched from somewm inherit a closed stdout, and Electron apps crash with EPIPE.

Note: somewm 2.1.1 is out, but it builds its own patched wlroots 0.20.2 ([subprojects/wlroots.wrap](https://github.com/trip-zip/somewm/blob/main/subprojects/wlroots.wrap) carries a rounded-corners diff). That doesn't fit linking the system `wlroots_0_20`, so this PR stays on 2.0.1 for now. Related issue: https://github.com/trip-zip/somewm/issues/866

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573086
base-commit: 474f7d8c0be875a1faa1c01a185b1ccc18eaf499
