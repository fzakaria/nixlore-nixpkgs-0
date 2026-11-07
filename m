From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redumper: 770 -> 772
Date: Sat, 07 Nov 2026 20:09:03 +0000
Message-ID: <584670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584670
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update redumper 770 -> 772.

Diff: https://github.com/superg/redumper/compare/b770...b772
Changelog: https://github.com/superg/redumper/releases/tag/b772

## Summary of upstream changes (b770 -> b772)

Two commits, 3 files, +10/-1, all Plextor-related; no build system or dependency changes:

- **b771 "more patched plextors"**: adds patched-firmware Plextor drives to the drive database (`drive.ixx`): PX-S88T (G106), PX-W1610A (G105), PX-W2410A (G104) and PX-W4824A (G107), with read offset/ReadMethod::D8 settings. Also adds PX-S88T, PX-W1610A and PX-W8432T to the supported-drives list for Plextor flashing (`drive/flash_plextor.ixx`).
- **b772 "fix"**: in `plextor_leadin_read`, the lead-in sector buffer is now sized `CD_DATA_SIZE + CD_SUBCODE_SIZE` instead of `CD_RAW_DATA_SIZE`, to match the DATA+SUB read and avoid lead-in looping seen on the PX-S88T with oversized host requests.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`redumper --version` -> `redumper (build: b772)`)
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`. (no passthru.tests; package's own `doCheck` ctest suite and `versionCheckHook` install check pass in the build)
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/584670
base-commit: 1cfb21b02a0a9b928dc0ecc8f06ed6f2c9c288bb
