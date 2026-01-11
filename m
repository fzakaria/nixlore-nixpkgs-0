From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.sanic: disable failing test on darwin
Date: Sun, 11 Jan 2026 22:48:16 +0000
Message-ID: <479175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479175
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: https://hydra.nixos.org/build/321996249/nixlog/2

Originally, this PR updated sanic 25.12.0 and also handled the required version bumps to tracerite for that to happen and to sanic-ext to ensure compatibility.

Most of these changes have now landed on `master` via `python-updates`. I'm handling the remaining changes as follows:

- I've put the remaining tracerite changes in https://github.com/NixOS/nixpkgs/pull/493785, should make them easier to review
- I've updated this PR to contain only the remaining changes to `sanic`, i.e., disabling the `test_validate_group_sets_gid` test to fix the build on darwin.

Original description
This fixes the build of `python314Packages.sanic`. The tracerite bump is required for sanic 25.12.0.

Hydra: https://hydra.nixos.org/build/317516718/nixlog/2
Tracking: https://github.com/NixOS/nixpkgs/issues/475732

### python3Packages.tracerite: 1.1.3 -> 2.3.1

Changelog: https://github.com/sanic-org/tracerite/releases/tag/v2.3.1
Diff: https://github.com/sanic-org/tracerite/compare/v1.1.3...v2.3.1

### python3Packages.sanic: 25.3.0 -> 25.12.0

Changelog: https://github.com/sanic-org/sanic/releases/tag/v25.12.0
Diff: https://github.com/sanic-org/sanic/compare/v25.3.0...v25.12.0

### python3Packages.sanic-ext: 24.12.0 -> 25.12.0

Changelog: https://github.com/sanic-org/sanic-ext/releases/tag/v25.12.0
Diff: https://github.com/sanic-org/sanic-ext/compare/v24.12.0...v25.12.0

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/479175
base-commit: 304cde9a3d52551388050b5a59895cfccf9e5082
