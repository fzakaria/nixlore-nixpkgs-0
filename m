From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Thu, 04 Sep 2025 23:24:06 +0000
Message-ID: <440273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently package ten stable versions of LLVM going back 4½ years. Older versions of LLVM don’t get upstream fixes, and require significant derivation complexity and patching to keep working, especially the further back we go.  Dropping them eases the burden of LLVM maintenance and saves a bunch of expensive compiler builds on Hydra.

The packages marked broken or dropped here will be the only remaining users in the tree after the remaining in‐flight PRs are merged. I made varying degrees of effort to get all of them building with newer versions, as per the list of preceding PRs below, but was not successful in these cases. The upstreams have varying degrees of activity. If anyone can get them building with LLVM ≥ 18 then they can be removed from this PR or re‐added after it is merged. I’ve left some notes in the commit messages and code comments where applicable for anyone who wants to try. I do hope that we will drop old compilers more regularly going forward, though, so I wouldn’t recommend making a one‐off heroic effort if it’s expected that it will end up bitrotting again a couple releases down the line. In particular, I hope that we will be able to drop at least LLVM 18 for 26.05.

This concludes my work to drop old compilers for 25.11 – reviews of open PRs are appreciated:

* <https://github.com/NixOS/nixpkgs/pull/434139>
* <https://github.com/NixOS/nixpkgs/pull/434553>
* <https://github.com/NixOS/nixpkgs/pull/434642>
* <https://github.com/NixOS/nixpkgs/pull/434644>
* <https://github.com/NixOS/nixpkgs/pull/434649>
* <https://github.com/NixOS/nixpkgs/pull/434776>
* <https://github.com/NixOS/nixpkgs/pull/434788>
* <https://github.com/NixOS/nixpkgs/pull/434827>
* <https://github.com/NixOS/nixpkgs/pull/435019>
* <https://github.com/NixOS/nixpkgs/pull/435063>
* <https://github.com/NixOS/nixpkgs/pull/435096>
* <https://github.com/NixOS/nixpkgs/pull/435110>
* <https://github.com/NixOS/nixpkgs/pull/435148>
* <https://github.com/NixOS/nixpkgs/pull/435927>
* <https://github.com/NixOS/nixpkgs/pull/435932>
* <https://github.com/NixOS/nixpkgs/pull/437152>
* <https://github.com/NixOS/nixpkgs/pull/437364>
* <https://github.com/NixOS/nixpkgs/pull/439408>
* <https://github.com/NixOS/nixpkgs/pull/439740>
* <https://github.com/NixOS/nixpkgs/pull/439928>
* <https://github.com/NixOS/nixpkgs/pull/440271>
* <https://github.com/NixOS/nixpkgs/pull/440272>

cc’ing maintainers of packages marked broken or dropped in this PR:

* `shader-slang` (LLVM backend only) – @niklaskorz
* `fpc` (`x86_64-darwin` only) – @7c6f434c
* `mrustc-bootstrap` – @progval @r-burns
* `spirv-llvm-translator` (LLVM 14–17 versions only) – @gloaming
* `bfc` – @figsoda
* `ikos` – @AtnNn
* `oclgrind` – @athas
* `cone` – nobody 😢
* `dale` – @amiloradovsky
* `wavm` – @ereslibre
* `qrscan` – @sayanarijit
* `hobbes` – @kthielen @thmzlt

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
GitHub: https://github.com/NixOS/nixpkgs/pull/440273
base-commit: 19a8f12aab29ab24f858c749f1a2e9a3c22cae85
