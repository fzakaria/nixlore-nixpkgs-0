From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Fri, 14 Nov 2025 20:45:19 +0000
Message-ID: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#380688

## Things done
Review by-commit!

2. Move Dark Days Ahead to its own directory in preparation for forks to be added
3. Use `lib.makeScope` to make the package set more clear
4. Move lib function into the package set rather than a separate file
5. Rename the dda derivations
6. Move asset builders to the `cataclysm.pkgs` package set
7. Make the asset builder a fixed-point helper using `lib.extendMkDerivation`
8. Rename attributes on `cataclysm.pkgs`
9. Init `cataclysm.mkCataclysm`, a fixed-point game builder
10. Move the unstable version to the new builder
11. Move the stable version to the new builder
12. Add a pass-thru combinator `withTiles` to add tiles to the game. Curses is the default since it is more additive that way.
13. Add `withMods` combinator to the builder
14. Make the wrapper work better with the new combinator
15. init Bright Nights fork
16. init The Last Generator fork
17. Add a testing package set (also has the side-effect of Hydra building the different permutations)
18. Release notes & docs

Tested by running `nom build -f. cataclysm._tests` then running the different results. Tested the tile set is added by running the game and checking the tile set is available to choose.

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
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/461699
base-commit: 23ae61748ccaec34c76f6a039bdcdf973640758b
