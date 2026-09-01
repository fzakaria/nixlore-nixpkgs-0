From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quake3e: add desktop icon
Date: Tue, 01 Sep 2026 22:17:27 +0000
Message-ID: <558930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558930
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`quake3e`'s generated `Quake3e.desktop` has no `Icon=` key, so the launcher entry shows a blank/generic icon.

The Quake III logo already ships in the source tree at `code/unix/quake3.svg` (alongside `quake3.png` and `quake3_flat.icns`) but is never installed. This installs the SVG into the hicolor icon theme and references it from the desktop item — the same approach already used for `ioquake3` (which installs `misc/quake3.svg` as `ioquake3.svg`). The icon is named `quake3e.svg` / `Icon=quake3e` to avoid colliding with `ioquake3` in a shared profile.

Verification:
```
$ nix-build -A quake3e
$ cat result/share/applications/Quake3e.desktop
[Desktop Entry]
Categories=Game
Exec=quake3e
Icon=quake3e
Name=Quake3e
Type=Application
Version=1.5
$ ls result/share/icons/hicolor/scalable/apps/
quake3e.svg
```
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

The commit and this PR summary were produced with Claude Code (claude-sonnet-5) and reviewed before submission; see the `Assisted-by:` trailer on the commit.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558930
base-commit: b1cf5c8fe0f601e3040f0ff8bca59cbb56720f5b
