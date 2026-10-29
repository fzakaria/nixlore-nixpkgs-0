From: "kaayzouee" <kaayzouee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghidra: make reproducible
Date: Thu, 29 Oct 2026 09:04:24 +0000
Message-ID: <580430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580430
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Fix reproducible issues for Ghidra

## Notes
- `0005-Reproducible-archive-timestamps.patch`: intentional upstream design.
- `0006-Reproducible-PyGhidra-sdist.patch`: normalize the PyGhidra source archive’s tar entry timestamps, ordering, ownership, gzip timestamp.
- `antlr-reproducible.nix`: ANTLR3 is archived, that's why this new .nix file is added in this MR instead of being fixed upstream. Also the reason why in deps.json, the pkg is removed. Remove the .nix once Ghidra doesn't require ANTLR3 / update to ANTLR4 or above. [EDIT: MOVED TO A SEPARATE PR]
- `build.nix`: wire in the reproducibility fixes, set `SOURCE_DATE_EPOCH` and use the patched ANTLR JAR instead of the upstream one that is undeterministic.
---
This reproducible fix was in #563623. Maintainer (@roblabla) and me agreed to [move the fix to a separate MR](https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-5948852468) (aka this one).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580430
base-commit: e094242128297e9fd8d9e91c1ddc4e8c0b98f437
