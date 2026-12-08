From: "ARYAN007H" <ARYAN007H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] galleria-bin, music0-bin: init at 0.27.9 / 1.0.3
Date: Tue, 08 Dec 2026 18:09:19 +0000
Message-ID: <599515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599515
X-GitHub-Login: ARYAN007H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds two packages from the same project family (both by the same upstream author):

- `galleria-bin` — offline-first photo library / RAW developer (Tauri + WebKitGTK).
- `music0-bin` — Material 3 music player for a local library and online streaming (Kotlin Compose desktop, self-contained jpackage AppImage).

Both upstreams publish `x86_64-linux` AppImages only, so these are prebuilt-binary repackages using `appimageTools.wrapType2` (hence the `-bin` suffix):

- Galleria consumes its develop engine (`LightCraft`) as a sibling path dependency (`../../lightcraft/crates/*`), so the released tarball cannot be built from source on its own; the AppImage is the only complete Linux artifact.
- Music0's AppImage bundles its own JRE (jpackage).

Each derivation installs the upstream desktop entry and hicolor icons, and normalises the launcher name to the package name (`galleria-bin`, `music0-bin`) across old and new `wrapType2` naming behaviour.

A `maintainers: add aryan007h` commit adds the upstream author to the maintainer list.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s)
- [x] Tested compilation of all pkgs that depend on this change
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

## Verification

Built both derivations locally with `nix-build` (nix-portable, x86_64-linux): `galleria-bin-0.27.9` and `music0-bin-1.0.3` produce a working `bin/` launcher, `share/applications/*.desktop` with `Exec=galleria-bin` / `Exec=music0-bin %U`, and the hicolor icons. Both files pass `nixfmt-rfc-style`; the maintainer list is unchanged in formatting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599515
base-commit: 76e5f03029dfcfad3daca73b0818d87b838c54f1
