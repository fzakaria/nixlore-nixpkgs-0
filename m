From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 04:45:55 +0000
Message-ID: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ceph update including some major restructuring to allow easier overrides and patching, as well as use of said patching to backport Ceph's PyO3 patches.
Tests[^tests] are passing as of time of writing.

[^tests]: `nom build --no-link --print-out-paths --print-build-logs --impure --expr '(import ./. {}).callPackage ({ linkFarm, ceph }: linkFarm "ceph-tests" ceph.tests) {}'`

- Obsoletes #492149 (as it removes the separate *arrow-cpp* package)
- Partially fixes #490996 (as per the above)
- Fixes #493884
- Obsoletes #443671
- Obsoletes #500909 (commits are cherry-picked into this PR)
- Similar issues which have additional changes which it would be nice to get eventually:
  - Conflicts with #494887
  - Conflicts with #455889
  - Conflicts with #490276
- Upstream PR: https://github.com/ceph/ceph/pull/67904

A [comment further down has a more basic diff](https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3976649590) as well as instructions on how to generate one, since GitHub (and even *git* this time) insist on diffing different files making the diff unhelpful.

## Things done

- Built on platform:
  - [x] [x86_64-linux](https://hydra.cloud.bsocat.net/build/948599/nixlog/142/tail)
  - [x] [aarch64-linux](https://hydra.cloud.bsocat.net/build/952232) (not actively tested during development, please retest before merging)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/494583
base-commit: a54c095498f6f74fbd4f91f709b351d958e2ab08
