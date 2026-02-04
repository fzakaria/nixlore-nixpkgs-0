From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Wed, 04 Feb 2026 12:03:11 +0000
Message-ID: <486900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized I broke the desktop icon in c38cd91cbba253b965631f63f3c3212cf3bd326b and never noticed until now, sorry about that.

This now also fixes the app icon during runtime in Gnome on Wayland, previously it would show a generic icon, and the app id would never be set.
```console
$ WAYLAND_DEBUG=client opentrack |& grep app_id
[ ... ] {Default Queue}  -> xdg_toplevel#39.set_app_id("")
```
I first tried adding `startupWMClass` to the `makeDesktopIcon` helper, but that apparently doesn't work with wrapped Qt(6?) apps, because the binary (from my understanding) looks for `.opentrack-wrapped` which doesn't have an icon.

Lastly the title now shows `opentrack-${version} :: <profile>.ini` instead of ` :: <profile>.ini` by dealing with https://github.com/opentrack/opentrack/blob/2d3ab7a61d2514ce51c9656908d33465a788763e/cmake/opentrack-version.cmake#L4-L7

I also noticed that auto-updates currently fail: https://nixpkgs-update-logs.nix-community.org/opentrack/2026-01-31.log
I'll open a followup PR for that.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/486900
base-commit: 07e338b5300a0e1a7f35760f34263c05b339657e
