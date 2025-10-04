From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fetchFromBitbucket: expand and add `fetchgit` backend
Date: Sat, 04 Oct 2025 20:36:19 +0000
Message-ID: <448621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448621
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to my work on analyzing the use of `fetchFromSavannah` within nixpkgs[^1], I wanted to also work on the other fetchers as well and expand their interfaces when possible.

Bitbucket has support for fetching from git (including git LFS) and the git repository URLs are stable and can be formed by `owner` `repo` and `rev/tag`. Most of this expansion was me replicating the `fetchFromGitHub` fetchgit backend. This is my first time hacking on a fetcher itself so reviews are welcome. I also added an example test re-using the encoded spaces test with `fetchgit`. The test with the "main" revision is broken though on `fetchgit` since `fetchgit` doesn't support using branches.

Besides adding a release note, I've also expanded the `fetchFromBitbucket` documentation to make sure that it can be fully understood without having to read its implementation. I want to have the same approach for the other fetcher docs because they are pretty inconsistent.

I've re-evaluated the source fetchers for all of the bitbucket usages in-tree and discovered a few source invalidations along the way https://github.com/NixOS/nixpkgs/pull/448605 and https://github.com/NixOS/nixpkgs/pull/448603 though nothing should really change since the bitbucket usages all used the GET API.

[^1]: https://github.com/NixOS/nixpkgs/pull/435964

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/448621
base-commit: c241703203a083bb2cabbbde4dd8da1d1885badb
