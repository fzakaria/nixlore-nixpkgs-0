From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mlt: 7.38.0 -> 7.40.0, add new dep rnnoise
Date: Sat, 27 Jun 2026 06:28:54 +0000
Message-ID: <535923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535923
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### ~~DO NOT MERGE UNTIL PR #524863 MAKES IT TO MASTER WILL NOT BUILD WITHOUT IT~~
**This has been rebased and builds no issues, therefore ready for review**
## Summary
Update MLT from 7.38.0 → 7.40.0.

**New hard dependency:** `rnnoise` (required by upstream v7.40.0; builds successfully and loads as plugin).

**Additional modules enabled:** Previously optional/missing deps now included to match upstream's recommended build:
- `alsa-lib` (Linux-only): rtaudio backend stability
- `fontconfig` + `pango`: reliable text/subtitle rendering
- `libexif`: EXIF metadata support in image producers
- `libebur128`: EBU R128 loudness metering/filter
- `lilv`: LV2 audio plugin hosting
- `libspatialaudio`: spatial audio module prep (Qt6 gated)

These enable better feature support within Kdenlive, Shotcut, and similar editors. Minor fix: replaced deprecated `--replace` with `--replace-fail` in postFixup. Added the opencv change mentioned in PR above as not to overwrite it.
## Changelogs
https://github.com/mltframework/mlt/releases/tag/v7.40.0
[v7.38.0...v7.40.0](https://github.com/mltframework/mlt/compare/v7.38.0...v7.40.0) - Full(every commit)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535923
base-commit: 222f8888242d18c30d284f1bb6a2e1bea43b9d76
