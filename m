From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Wed, 15 Oct 2025 14:32:28 +0000
Message-ID: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #451633, ~depends on #408414.~ (now merged)
At the moment the compiled helix grammars are taken from a release on GitHub, this PR instead builds them from source.
In particular this:
- adds a new update script which, by reading [languages.toml](https://github.com/helix-editor/helix/blob/master/languages.toml), generates a json which acts as a committed lockfile with all the grammar sources and what fetcher to use for downloading them. It would have been possible using builtins fetchers (not derivations) but I know it's discouraged in nixpkgs.
- the committed json lockfile is used to generate a package set containing all the grammars and then the single "runtime dir" with all the libraries which is needed by Helix.
- the grammar build process is done by applying two overlays to the nixpkgs' tree-sitter grammars package set: one overlays locks the revs/hashes as from the lockfile and one for fixing the builds

It also affects a few generic things related to tree-sitter grammars:
- adds `tree-sitter.grammarsScope` which is a real package set (using `lib.makeScope`) making easier overriding/adding grammars by using overlays
- adds a lot of new grammars (all the grammars needed by Helix that were missing)
- allows fetching grammars from Codeberg

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/452275
base-commit: bac9d403786b6d9adda7c4d2f259ad22597360fd
