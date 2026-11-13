From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.weasyprint: 69.0 -> 70.0
Date: Fri, 13 Nov 2026 12:29:40 +0000
Message-ID: <587647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587647
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Updates weasyprint to 70.0 and fixes the automatic updates by r-ryantm, which have been failing because `library-paths.patch` no longer applied ([update log](https://nixpkgs-update-logs.nixos.org/python3Packages.weasyprint/2026-11-11.log)).

#### python3Packages.cssselect2: 0.9.0 -> 0.10.1

This was needed for weasyprint 70.0 to work properly.

Changelog: https://github.com/Kozea/cssselect2/releases/tag/0.10.1

Adds support for the `::note-call`, `::note-marker` and `::note-callback` pseudo-elements, which weasyprint 70.0 requires (its declared lower bound of `cssselect2 >=0.8.0` is too low; with 0.9.0, 15 note-related tests fail).

Since the package had no maintainers I took the liberty to add myself there :).

#### python3Packages.weasyprint: 69.0 -> 70.0

Changelog: https://github.com/Kozea/WeasyPrint/releases/tag/v70.0

- Replace `library-paths.patch` with `substituteInPlace`. The patch rewrote the whole block of `_dlopen()` calls in `weasyprint/text/ffi.py` and failed to apply whenever upstream touched it (e.g. the new `harfbuzz_vector` library in 70.0).
- `libharfbuzz-vector` is optional and only available when harfbuzz is built with `withVector = true` (not the default); without it, COLR emoji fonts are not rendered and weasyprint logs a warning.
- Drop the `fix-unicode-test` patch, which is included in this release.

## Checklist

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587647
base-commit: 5c11da4919bd7c29c7da3a1b13aa4e7e0f2cc2df
