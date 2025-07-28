From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] cp2k: 2025.1 -> 2025.2, switch to CMake build
Date: Mon, 28 Jul 2025 14:35:02 +0000
Message-ID: <429106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a primarily an update to CP2K 2025.2, see https://github.com/cp2k/cp2k/releases/tag/v2025.2

This requires a SIRIUS update to its current master release (post 7.8.0 https://github.com/electronic-structure/SIRIUS/releases/tag/v7.8.0) to support DFTD3 and DFTD4.

Also adds the GreenX library required for new CP2K features.

As the GnuMake build system is deprecated in CP2K now, I'm switching to CMake, which introduces a long series of additional changes. Mainly, CP2K requires the dependencies from the Grimme group (mctc-lib, tblite, mstore, multicharge) and their dependencies (test-drive, toml-f, jonquil) to be build with CMake. Previously we've built them all with Meson only, because that is the only version that would work correctly with xTB, CREST and Enso. So we have a set of libraries now, that require versions built with different build systems.

I'm using a `lib.mkScope` to generate a cmake-built package set for CP2K but I'm not sure whether this is the most elegant approach.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429106
base-commit: 950eed433bd76d4bc6d7044f32c48c37c0df1d7c
