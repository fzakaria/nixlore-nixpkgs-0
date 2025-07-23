From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] jrl-cmakemodules: 0-unstable-2025-05-04 -> 1.1.0, coal: 3.0.1 -> 3.0.2, example-robot-data: 4.3.0 -> 4.4.0, pinocchio: 3.7.0 -> 3.8.0, ndcurves: 2.0.0 -> 2.1.0, tsid: 1.8.0 -> 1.9.0, crocoddyl: 3.0.1 -> 3.1.0, aligator: 0.15.0 -> 0.16.0
Date: Wed, 23 Jul 2025 18:20:15 +0000
Message-ID: <427827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427827
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update jrl-cmakemodules and most packages that use it.

The main change is use of new `BUILD_STANDALONE_PYTHON_INTERFACE` CMake option to allow us to compile libXXX.so only in pkgs.XXX and have pkgs.python31NPackages.XXX depend on it instead of rebuilding.

Pinocchio and Crocoddyl in particular are a pain to compile because they need a ton of RAM, so building only one of those instead of 3 is deeply appreciated by my OOM Killer.

(on a side note, I've been working on this for months, both upstream and in various distros, and I'm quite proud to finally get it 🥲)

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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427827
base-commit: b2daa98bc939eb350cd24bc4f4edac24f7ce2a25
