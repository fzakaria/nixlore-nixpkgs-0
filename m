From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: migrate usages of `nix hash` to `nix-hash`
Date: Sun, 24 Aug 2025 20:25:16 +0000
Message-ID: <436570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436570
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE: This PR is incomplete, pending discussion of the changes. Once a consensus is reached I will add in the rest of the changes.**

This PR is inspired by the discussion at https://github.com/NixOS/nixpkgs/pull/436230, and seeks to resolve the issues mentioned in https://github.com/NixOS/nixpkgs/pull/421823, but from a different direction.

The `nix hash` subcommand requires `experimental-features = nix-command ...` in `/etc/nix/nix.conf` (or passed via CLI args) in order to be used, otherwise it will fail with an error. Furthermore, other distributions of Nix (namely Lix) seem to lack the `nix hash convert` subcommand that the official Nix has, despite it having been added 2 years ago in Nix 2.20 (https://github.com/NixOS/nix/pull/9452). This means Lix users have to use `nix hash to-(base16|base32|base64|sri) ...`, which is considered deprecated by Nix (but still supported as of 2.28.4, though could be removed anytime).

Both of these issues will cause problems for other users looking to execute any code that uses them in Nixpkgs. One obvious solution is to tack on `--extra-experimental-features 'nix-command'` to the Nix command, but this flag is really long and easy to forget by most users (a few scripts were missed or added after https://github.com/NixOS/nixpkgs/pull/421823 that have been fixed here), and the issue of `nix hash convert` being non-existent on Lix is an issue that can cause a lot of confusion (as per https://github.com/NixOS/nixpkgs/pull/436230).

My solution involves transforming _all_ calls to `nix hash` (and variations with `--(extra-)?experimental-features`) into the equivalent `nix-hash` invocations. This will avoid the issues of forgetting the `nix-command` experimental-feature and be stable across all other Nix implementations since this is part of the legacy CLI interface.

cc @philiptaron @lonerOrz as relevant parties to this discussion.

#### Problems

The most obvious one to me is that `nix-hash` by default uses `md5` as the hashing algorithm (`nix hash` uses sha256), and uses base16 representation (`nix hash` uses sri). These _can_ be fixed by adding `--sri --type sha256` to the CLI arguments, but this creates an issue for forward compatibility with `nix hash`, and once again brings the same issue of "forgetting to add flags".

#### Alternative

We can instead choose to not concern ourselves with Lix being incompatible with upstream Nix (this isn't the only one, the experimental feature `pipe-operator` vs `pipe-operators` is another). This does mean that any contributors who use Lix will have to resolve their issues as they are encountered.

In this situation, the only thing this PR would seek to do would be to add the missing `--extra-experimental-features` to all `nix hash` calls that have it missing and remove all of the `nix hash` -> `nix-hash` changes.

#### Sidenote

I originally considered PRing to replace _all_ of the new nix3 subcommands with their nix-legacy equivalents, but I didn't do so because I figured that warranted a larger discussion. One benefit of doing so would be faster evaluation times (going from `nix eval` to `nix-instantiate` had pretty significant improvements due to not needing to copy the flake directory so much), but similar issues about forward compatibility arise, hence the need for a discussion.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/436570
base-commit: ea26e8f23ffe674172ab68c46337b5543c7ccbbb
