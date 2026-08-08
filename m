From: "wsk2007" <wsk2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osu-lazer: fix SDL3 runtime dependency
Date: Sat, 08 Aug 2026 13:29:09 +0000
Message-ID: <550482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550482
X-GitHub-Login: wsk2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

osu-lazer now uses SDL3 by default on Linux, since version 2026.511.0, but the nixpkgs package still only provides the old SDL2 compatibility layer, causing startup to fail (at least on Hyprland), with "Failed to initialise SDL: wayland not available". The logs are as follow:

http://fars.ee/IuVb

Having figured out that OSU_SDL3=0 fixes this issue and that only SDL2(sdl2-compat) is provided in this package, I suspected that the missing SDL3 dependency is the root cause.

This commit adds SDL3 as a runtime dependency as well as replaces the bundled libSDL3.so with the nixpkgs-provided one, which fixes the problem. This commit still keeps SDL2 compatibility, as upstream still keeps it in the appimage bundle.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/550482
base-commit: f0325147af4b2e6973ca34fc254fdd3c4c13d5d0
