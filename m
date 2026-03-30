From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Mon, 30 Mar 2026 20:58:07 +0000
Message-ID: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Hints for reviewers

- Make sure no package is using `pnpm` as an input (I used `rg "pnpm,"`), but not sure if that missed anything.
- I split up the commits to make reviews easy
- The way I am passing nodejs from `pnpm` to `pnpm-fixup-state-db` might break splicing? Not sure.
- Should we move the test for pnpm_11 in-tree?

## Wishlist

- More tests
  - I think we should have more tests across different versions of pnpm so we can always test for regressions
  - We should also test some edge cases like how pnpm behaves when its called within a package script (see https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3162502523)
- Create a setup hook that adds some pnpm helper functions
  - At the moment we use `versionAtLeast` both in the fetcher and config hook to set pnpm config values based on versions. What if we create a setup hook for some helper functions like a `pnpm-set-config <key> <value>` that handles these version differences for us.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/505103
base-commit: 23fb03c94862a66b77de3bc8ac14d3282b2b8e61
