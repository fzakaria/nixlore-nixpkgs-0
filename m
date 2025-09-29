From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hol: kananaskis-14 -> trindemossen-2
Date: Mon, 29 Sep 2025 22:54:14 +0000
Message-ID: <447331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447331
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated hol from `kananaskis-14` to `trindemossen-2`. Also did the following:

* Removed aarch64-linux as a broken platform, as it is no longer broken
* Added mlton dependency for building faster binaries (although it's not used in some platforms where it's broken)
* Disabled experimental kernel by default (can cause some issues)
* Updated download URL
* Split `buildCommand` into `buildPhase` and `installPhase` (as well as an implicit `unpackPhase`), as is standard in other derivations
* Removed (apparently) obsolete substitutions
* Explicitly enabled parallel building with the configured number of build jobs
* Added an example of how to build extra theories that are not in the default build sequence
* Implemented workaround for read-only installation directory issue: https://github.com/HOL-Theorem-Prover/HOL/issues/1670
* Changed the HOL directory to be `$out/src` rather than `$out/src/${holsubdir}`. The additional directory nesting appears to be superfluous and it can lead to scripts, the HOL config and/or the vim plugin breaking whenever HOL is upgraded, since the directory name would change with each version upgrade
* Updated home page

This supersedes #326420.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

cc @laMudri

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447331
base-commit: fc3740fdcd01d47e56b8ebec60700a27c9db4a25
