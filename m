From: "SUBHAM-ROY" <SUBHAM-ROY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iptvnator: 0.22.0 -> 0.23.0
Date: Mon, 31 Aug 2026 00:00:13 +0000
Message-ID: <558200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558200
X-GitHub-Login: SUBHAM-ROY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Bumps `iptvnator` from 0.22.0 to 0.23.0.

Changelog: https://github.com/4gray/iptvnator/releases/tag/v0.23.0

- **Removes `better-sqlite3-13.patch`**: 0.23.0 ships better-sqlite3 13.0.3
  natively (was hand-ported for 0.22.0 against electron 43).
- **Packaging fixes required by 0.23.0** (electron-builder 26.15.x, electron ^43.3.0):
  - keep app `package.json` at the asar root — from/to-only `files` entries make
    electron-builder skip adding it, yielding an unlaunchable asar
    (`Unable to parse app.asar/package.json`);
  - disable upstream `afterPack`, which requires named packaging targets
    (the nix build packs a dir target);
  - set `LD_LIBRARY_PATH` to `stdenv.cc.cc.lib` so `better-sqlite3` finds
    system `libstdc++.so.6` at runtime.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/558200
base-commit: 4ecdec227f932888b29a4237cef1d7fddea24b8c
