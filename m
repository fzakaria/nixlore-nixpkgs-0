From: "Sejder" <Sejder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rstudio: fix hardcoded /usr/bin/which paths
Date: Thu, 11 Dec 2025 12:53:30 +0000
Message-ID: <469894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469894
X-GitHub-Login: Sejder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rstudio: fix hardcoded /usr/bin/which paths

Replaced impure hardcoded paths with `substituteInPlace` to fix build on NixOS.
Necessary because `/usr/bin/which` does not exist on NixOS and results in a  runtime crash. Discussed at https://discourse.nixos.org/t/rstudio-bug-segmentation-fault/73012/10

Found the following files using grep and patched them:
* src/node/desktop/src/main/detect-r.ts
* src/node/desktop/src/main/gwt-callback.ts
* src/cpp/session/modules/clang/CodeCompletion.cpp
* src/cpp/core/system/PosixSystemTests.cpp

cc  @ciil @tomasajt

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469894
base-commit: b6ee38a3f3dd72bc4cf45b6bafc3dc2fb1e72706
