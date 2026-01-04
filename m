From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] auto-multiple-choice: fix dependencies and $TEXINPUTS
Date: Sun, 04 Jan 2026 20:55:18 +0000
Message-ID: <476948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476948
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a replacement for #380878: it includes the base commit, but rebased on master, and adds more commits on top.

The motivation is to add NetCUPS not only to the PERL5LIB path in the wrapper but also to `buildInputs`. This is needed for AMC to actually find NetCUPS (i.e without this additional patch, trying to print from AMC displays the same error message about missing NetCUPS perl package as without #380878). But instead of maintaining both lists synced by hand, use `perl.withPackages` to get a perl interpreter with all runtime dependencies available.

While I'm there, I also
- applied the suggestion made in #380878's comments.
- added email-related modules, as suggested in [#288249 (comment)](https://github.com/NixOS/nixpkgs/issues/288249#issuecomment-1938625751)
- fix a directory ordering issue in $TEXINPUTS noticed while playing with the package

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
GitHub: https://github.com/NixOS/nixpkgs/pull/476948
base-commit: a5049f62652ab22b7f028263eb3dab5b4e0cab84
