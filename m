From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: remove unneeded jailbreaks
Date: Wed, 21 Jan 2026 20:14:48 +0000
Message-ID: <482411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482411
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New year, new automated sweep.

Tested with
```
nix-build -E 'with (import ./. {}).haskell.packages.ghc910; [ arbtt arch-web cabal-cargs chimera commonmark-wikilink data-array-byte decimal-literals dual-game fused-effects granite hashable heist-extra hs-speedscope http-client-tls kind-generics-th large-generics lattices matrix-client morpheus-graphql morpheus-graphql-app morpheus-graphql-client morpheus-graphql-core morpheus-graphql-server morpheus-graphql-tests nothunks patat puresat snappy-hs tasty-checklist tasty-sugar unionmount vector wild-bind ]'
```
9.8: Only `cabal-cargs` fails to build, with a haskell source error.
9.12: They all build per-se, but `patat` & `commonmark-wikilin` are blocked on test failures for deps `pandoc` & `unicode-data`.
9.14: Didn't bother with it as it's very recent and lots of things don't build with it

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/482411
base-commit: 8497b6c1b9978f9427f434cdec12cb16a477474c
