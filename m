From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Fri, 25 Jul 2025 11:41:27 +0000
Message-ID: <428293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During [some work on the Fediversity project](https://git.fediversity.eu/Fediversity/Fediversity/pulls/450), I came with the need for a programmatic FileSet type. I used a bit of an ugly workaround, and this PR is here to introduce a clean alternative.

- Update the `_coerce` internal function to expose a pure variant, `_coerceResult`.
- Expose `isFileset` (using the new `_coerceResult`) and `empty`
- Introduce the “FileSet” type.

IMO, what will deserve most attention is:

- My choice for `isFileset`, namely anything that can be passed to `lib.fileset` functions, not just something with `_type == "fileset'`. I could have called it “filesetable” or something, but this is how “FileSet” is used in the documentation.

- My choices for `check` and `merge`, namely `lib.fileset.isFileset` and `lib.fileset.unions`. This is the first time I contribute to `lib.types`, so I am probably not seeing some interactions they might have.

- Whether we even want that change in nixpkgs or whether we feel it belongs downstream where it is actually used.

Closes https://github.com/NixOS/nixpkgs/issues/266366
Related to https://github.com/NixOS/nixpkgs/issues/266356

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
GitHub: https://github.com/NixOS/nixpkgs/pull/428293
base-commit: 2cdf6e75ea300c46878608b3373f283f7ac1aaf9
