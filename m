From: "benhaskins" <benhaskins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libportal: 0.9.1 -> 0.11.0
Date: Mon, 02 Nov 2026 14:10:17 +0000
Message-ID: <582244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582244
X-GitHub-Login: benhaskins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/flatpak/libportal/compare/0.9.1...0.11.0

Drop the Qt 6.9 private API patch (flatpak/libportal#200), which is included since 0.10.0.

- 0.10.0 adds a clipboard API, which Deskflow needs for clipboard sharing on Wayland.
- 0.11.0 adds global shortcuts.

Supersedes #548917 (0.9.1 -> 0.10.0), since 0.11.0 includes 0.10.0.

### Testing

- NixOS tests run on x86_64-linux, all passing:
  - `nixosTests.gnome`
  - `nixosTests.pantheon`
  - `nixosTests.cinnamon`
  - `nixosTests.cinnamon-wayland`
  - `nixosTests.phosh`
  - `nixosTests.gnome-extensions`.

  These start desktops that include rebuilt apps (nautilus, epiphany, nemo, the Pantheon apps, phosh-mobile-settings); they don't exercise the new portal APIs.
- `nixpkgs-review` on x86_64-linux: all 96 affected packages build (results in a comment below).
- Runtime check: deskflow with this libportal shares the clipboard both ways on GNOME 50.5 (Wayland).

Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/582244
base-commit: 80c6b9f8d492fb184a9361547b01da63e20f8e8c
