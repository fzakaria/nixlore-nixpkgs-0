From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 11:26:05 +0000
Message-ID: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR refactors the way Linphone is built in nixpkgs and how its dependencies are organized:

- Since Linphone has a _lot_ of custom (vendored) libraries, this PR introduces a new scope `linphonePackages` that contains all of them.
- To streamline building dependencies derived from the `linphone-sdk` monorepo, we have a helper function `mkLinphoneDerivation`.
- Due to the extent of the refactor, it is done in two commits: First remove everything from nixpkgs, as builds are failing right now anyway, then (re-)init the new packages.
- Previous maintainers are listed as co authors in the init commit, and are retained in the new derivations. In addition, I have added myself as maintainer to all packages.
- All packages have been updated to the current (as of 2025-09-20) stable versions.
- Build processes and dependencies have been adjusted wherever it was necessary.
- Obsolete patches have been modified / removed, and new patches have been added where it was needed.
- Metadata (licenses, descriptions, homepages, etc.) has been updated / corrected.
- CMake config tests have been added to certain libraries where the build process had to be adjusted to be able to find them.

Closes #432401
Closes #292373
Closes #219551

---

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
GitHub: https://github.com/NixOS/nixpkgs/pull/444603
base-commit: a5853e3104f7c7a5ab3b05fd6ab8881a94fd1a15
