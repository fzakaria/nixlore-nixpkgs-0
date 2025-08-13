From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chickenPackages.chickenEggs: Adapt update script to infrastructure changes
Date: Wed, 13 Aug 2025 19:10:10 +0000
Message-ID: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Due to the onslaught of LLM crawlers, the CHICKEN project can no longer provide the `gitweb` service](https://lists.nongnu.org/archive/html/chicken-users/2025-03/msg00045.html). The update script relied on that service to fetch a tarball of latest egg releases. Instead, the CHICKEN project now provides an index file via HTTPS which contains all known egg releases at the time. Unlike the `eggs-5-latest` repository, it doesn't contain all the metadata we need to generate `deps.toml`, but since we need to fetch the egg tarballs anyway to calculate their hashes, we can instead extract it from there.

I made an effort to keep the order of eggs stable to keep update diffs focused.

An update of `deps.toml` using the new script is included as a separate commit. This pulled the new `llama` egg which declares a bogus dependency on `srfi-4` which is already part of CHICKEN itself. To salvage it, I introduced a list of known invalid dependencies which will be removed from egg dependencies. Note that marking it as broken (via `overrides.nix`) is not possible, the invalid attribute reference gets evaluated regardless and thus makes evaluation fail (discovered via `nixpkgs-review`).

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `819f42663ee3d037c5ca2b29b946fe164fd66567`

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- chickenPackages_5.chickenEggs.F-operator
- chickenPackages_5.chickenEggs.beaker
- chickenPackages_5.chickenEggs.chickadee
- chickenPackages_5.chickenEggs.chicken-doc-admin
- chickenPackages_5.chickenEggs.coops-utils
- chickenPackages_5.chickenEggs.gemini
- chickenPackages_5.chickenEggs.gemini-client
- chickenPackages_5.chickenEggs.hypergiant
- chickenPackages_5.chickenEggs.sq
- chickenPackages_5.chickenEggs.vandusen

  :white_check_mark: 98 packages built:

- chickenPackages_5.chickenEggs.acetone
- chickenPackages_5.chickenEggs.apropos
- chickenPackages_5.chickenEggs.awful-salmonella-tar
- chickenPackages_5.chickenEggs.blas
- chickenPackages_5.chickenEggs.blob-utils
- chickenPackages_5.chickenEggs.bloom-filter
- chickenPackages_5.chickenEggs.box
- chickenPackages_5.chickenEggs.breadline
- chickenPackages_5.chickenEggs.brev
- chickenPackages_5.chickenEggs.chicken-doc
- chickenPackages_5.chickenEggs.chicken-update
- chickenPackages_5.chickenEggs.clucker
- chickenPackages_5.chickenEggs.color
- chickenPackages_5.chickenEggs.cst
- chickenPackages_5.chickenEggs.dataframe
- chickenPackages_5.chickenEggs.dwim-sort
- chickenPackages_5.chickenEggs.dynamic-import
- chickenPackages_5.chickenEggs.edn
- chickenPackages_5.chickenEggs.edward
- chickenPackages_5.chickenEggs.endian-port
- chickenPackages_5.chickenEggs.expand-full
- chickenPackages_5.chickenEggs.fcp
- chickenPackages_5.chickenEggs.fmt
- chickenPackages_5.chickenEggs.geminih
- chickenPackages_5.chickenEggs.gemrefinder
- chickenPackages_5.chickenEggs.generalized-arrays
- chickenPackages_5.chickenEggs.glls
- chickenPackages_5.chickenEggs.glut
- chickenPackages_5.chickenEggs.hmac
- chickenPackages_5.chickenEggs.integer-map
- chickenPackages_5.chickenEggs.ipfs
- chickenPackages_5.chickenEggs.json-rpc
- chickenPackages_5.chickenEggs.llama
- chickenPackages_5.chickenEggs.lsp-server
- chickenPackages_5.chickenEggs.match-generics
- chickenPackages_5.chickenEggs.math-utils
- chickenPackages_5.chickenEggs.md2
- chickenPackages_5.chickenEggs.mdh
- chickenPackages_5.chickenEggs.message-digest
- chickenPackages_5.chickenEggs.message-digest-type
- chickenPackages_5.chickenEggs.message-digest-utils
- chickenPackages_5.chickenEggs.minissh
- chickenPackages_5.chickenEggs.noise
- chickenPackages_5.chickenEggs.number-limits
- chickenPackages_5.chickenEggs.oauth
- chickenPackages_5.chickenEggs.opengl
- chickenPackages_5.chickenEggs.pandoc
- chickenPackages_5.chickenEggs.pbkdf2
- chickenPackages_5.chickenEggs.posix-regex
- chickenPackages_5.chickenEggs.pstk
- chickenPackages_5.chickenEggs.r7rs
- chickenPackages_5.chickenEggs.r7rs-tools
- chickenPackages_5.chickenEggs.redis
- chickenPackages_5.chickenEggs.s9fes-char-graphics
- chickenPackages_5.chickenEggs.s9fes-char-graphics-shapes
- chickenPackages_5.chickenEggs.salt
- chickenPackages_5.chickenEggs.schematic
- chickenPackages_5.chickenEggs.scsh-process
- chickenPackages_5.chickenEggs.sexpc
- chickenPackages_5.chickenEggs.slib-charplot
- chickenPackages_5.chickenEggs.srfi-105
- chickenPackages_5.chickenEggs.srfi-111
- chickenPackages_5.chickenEggs.srfi-113
- chickenPackages_5.chickenEggs.srfi-123
- chickenPackages_5.chickenEggs.srfi-134
- chickenPackages_5.chickenEggs.srfi-135
- chickenPackages_5.chickenEggs.srfi-143
- chickenPackages_5.chickenEggs.srfi-144
- chickenPackages_5.chickenEggs.srfi-174
- chickenPackages_5.chickenEggs.srfi-19
- chickenPackages_5.chickenEggs.srfi-194
- chickenPackages_5.chickenEggs.srfi-195
- chickenPackages_5.chickenEggs.srfi-207
- chickenPackages_5.chickenEggs.srfi-209
- chickenPackages_5.chickenEggs.srfi-214
- chickenPackages_5.chickenEggs.srfi-217
- chickenPackages_5.chickenEggs.srfi-225
- chickenPackages_5.chickenEggs.srfi-228
- chickenPackages_5.chickenEggs.srfi-252
- chickenPackages_5.chickenEggs.srfi-253
- chickenPackages_5.chickenEggs.srfi-259
- chickenPackages_5.chickenEggs.srfi-27
- chickenPackages_5.chickenEggs.srfi-41
- chickenPackages_5.chickenEggs.srfi-67
- chickenPackages_5.chickenEggs.srfi-69-weak
- chickenPackages_5.chickenEggs.srfi-90
- chickenPackages_5.chickenEggs.string-utils
- chickenPackages_5.chickenEggs.svgpath
- chickenPackages_5.chickenEggs.test-utils
- chickenPackages_5.chickenEggs.thread-utils
- chickenPackages_5.chickenEggs.timed-resource
- chickenPackages_5.chickenEggs.toml
- chickenPackages_5.chickenEggs.transducers
- chickenPackages_5.chickenEggs.transmission
- chickenPackages_5.chickenEggs.unitex-named-chars
- chickenPackages_5.chickenEggs.ws-client
- chickenPackages_5.chickenEggs.xj
- chickenPackages_5.chickenEggs.zshbrev

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433457
base-commit: e56c89b28136bedf878028fe3dbbf009bf5707e8
