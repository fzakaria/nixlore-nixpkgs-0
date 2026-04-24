From: "VarNepvius" <VarNepvius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] oxygenfonts: Include missing Oxygen Sans font files and migrate to installFonts
Date: Fri, 24 Apr 2026 01:49:19 +0000
Message-ID: <512963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512963
X-GitHub-Login: VarNepvius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The oxygen fonts package should include the Oxygen Sans font family. However, due to how the paths to the TTF files were given, the built package actually contained only Oxygen Mono. This PR fixes this by transitioning the package to the `installFonts` hook, which finds the files by itself.

Apart from that this PR:
* Adds myself to the maintainers list
* Adds myself as maintainer of this package
* Changes the source to [the KDE repo, where the font family was tracked as part of KDE](https://invent.kde.org/unmaintained/oxygen-fonts).
  This is to simplify the build, as the former source contained two conflicting versions of the Oxygen Sans fonts as well as other font files as “source“, which we don't want to include here. The relevant files are the same in both repositories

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512963
base-commit: c39acad982c09dc660a14896d673eea45883b484
