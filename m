From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] reproto: init at 0.3.6
Date: Sun, 11 Oct 2026 19:05:46 +0000
Message-ID: <572923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572923
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `reproto`, which turns compiled protobuf descriptor sets (`.pb` files,
or the descriptors `protoscan` finds in a binary) back into `.proto`
source files, and builds the schema databases `prototext` and `protolens`
use to decode messages without their original sources.
Changelog: https://github.com/douzebis/prototools/blob/v0.3.6/CHANGELOG.md

**Stacked on #578366** (prototext: 0.3.4 -> 0.3.6), whose commit
this branch carries: reproto writes editions schema databases since
0.3.5, and its tests decode them with prototext, which reads them since
0.3.5. Merge that PR first; this one's diff then shrinks to its own
commit.

**Four libraries, in `python3Packages`, moving with reproto.** reproto
needs four Python libraries from the same repository. Each is a
`python3Packages` entry of its own, in `pkgs/development/python-modules/`,
that takes its `src`, `version` and vendored Cargo dependencies from
`reproto` (`inherit (reproto) src version cargoDeps;`), marked
`nixpkgs-update: no auto update`:

- `prototext-codec`, `prototext-graph`, `fdp-scan`: PyO3 extensions
  exposing prototext's codec, its scoring-graph builder and protoscan's
  scanner, built with `maturinBuildHook` from the same `Cargo.lock` as
  `prototext`; the first and third run their pytest suites.
- `tree-sitter-textproto`: a tree-sitter grammar for the protobuf text
  format (module `tree_sitter_textproto`, with `language()`), a modified
  copy of PorterAtGoogle/tree-sitter-textproto that also parses a bare
  field number as a field name. Its generated parser is committed
  upstream, so it builds with setuptools and a C compiler. ISC (the
  parser) and MIT (the binding).

reproto requires all four at exactly its own version. With the version
and hashes in reproto's recipe alone, an update is reproto's, one
version and two hashes, which `nix-update` produces, and the libraries
follow it in the same change, so r-ryantm's update builds and the
maintainer can merge it with the merge bot.

reproto's 293 tests compile their fixtures with `protoc`, normalize
rendered `.proto` files with `buf`, and compare with `prototext`. The
version check covers both its programs. Upstream builds and tests this
exact recipe (staged in the repository's `nixpkgs/` directory) in its CI,
on Python 3.13 against nixos-26.05, and against nixos-unstable with its
Python 3.14; on master it builds and passes its tests with Python 3.14.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
  - (aarch64-linux and aarch64-darwin: built and tested by upstream CI with
    this recipe, against nixos-26.05; upstream CI also builds it against
    nixos-unstable, on x86_64-linux.)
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

## AI disclosure

This package was prepared with Claude Code (Claude Opus 5.5): the recipes,
the upstream changes they rely on, the commit message and this description
were drafted with it and reviewed by me, the maintainer, who is
responsible for them. The commit carries an `Assisted-by:` trailer.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572923
base-commit: c40cdc69ec31a610c372a7c7b56b3a156df9df86
