From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] hunspellDicts: Clean up package set, use fixed-point helpers (finalAttrs)
Date: Mon, 20 Oct 2025 18:38:46 +0000
Message-ID: <453947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453947
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
This is best reviewed commit-by-commit

1. Remove all legacy sha256 hashes, only use SRI hashes
2. Remove all instances of `with lib;`
3. Convert `mkDict` to a fixed-point helper with `lib.extendMkDerivation`
4. Convert all uses of `mkDict` from `rec` to `finalAttrs`
5. Convert mkDictFromJ3e to fixed-point helper
6. Convert mkDictFromXuxen to fixed-point helper
7. Change all `unpackCmd` definitions to use `$curSrc`
8. mkDictFromRla to fixed-point helper
9. Fix cross-compilation with some invalid splicing stuff
10. mkDictFromDSSO to fixed-point helper
11. mkDictFromDicollecte to fixed-point helper
12. mkDictFromWorldlist to fixed-point helper
13. mkDictFromLinguistico to fixed-point helper
14. mkDictFromLibreOffice to fixed-point helper
15. Remove all `rev = version` uses and replace with `tag`
16. Try to declutter the derivations
17. mkDictFromChromium to fixed-point helper

Built by running `nom build -f . hunspellDicts`, `nom build -f. hunspellDictsChromium`, and `nom build -f. pkgsCross.aarch64-multiplatform.hunspellDicts`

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/453947
base-commit: 93fd89651f490b1d0b669f21b0463dc2b1130861
