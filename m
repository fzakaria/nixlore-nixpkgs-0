From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fetchgit: fetch tags reproducibly and allow unstable version package to use `git describe`
Date: Mon, 01 Dec 2025 05:56:54 +0000
Message-ID: <466743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466743
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR addresses the unsolved question of #465497 about the reproducible `git describe` for packages with unstable versions.

- This PR allows specifying `fetchTags` as an attribute set, and changes its default to `{ }`, allowing reproducible fetching of additional tags from the main module and submodules.
  - Unlike `fetchTags = true`, specifying `fetchTags` as an attribute set does not imply `leaveDotGit = true`. This encourages the use of `postCheckout` for better hash stability.
  - The corresponding command-line arguments for `nix-prefetch-git` is `--fetch-tag TAG`, which can be specified multiple times.
- This PR allows `fetchgit` to take both `rev` and `tag` simultaneously. In such scenario, the `rev` will be observed as the revision to fetch, and the `tag` will be added to the `fetchTags` list.

Example use case:
```nix
{
  lib,
  stdenv,
  fetchgit,
}:
let
  getPreviousStableVersion =
    v:
    let
      matched = lib.match "(.*)-unstable-[0-9]{4}-[0-9]{2}-[0-9]{2}" v;
    in
    if matched == null then v else lib.head matched;
in
stdenv.mkDerivation {
  pname = "my-package";
  version = "0.1.0-unstable-2024-12-31";
  src = fetchgit {
    url = "https://example.com/source.git";
    rev = "9d9dbe6ed05854e03811c361a3380e09183f4f4a"
    tag = "v${getPreviousStableVersion finalAttrs.version}";
    hash = "sha256-7DszvbCNTjpzGRmpIVAWXk20P0/XTrWZ79KSOGLrUWY=";
    postCheckout = ''
      git describe | tee git_describe_output.txt
    '';
  };
}
```
This PR depends on the following PRs:
- #462032
- #456226
- #464475
- #465497

The diff will be shorter once the depending PR is merged.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466743
base-commit: a5ac5f7018de9ae14b27c0ce6bc8b05fc657dd16
