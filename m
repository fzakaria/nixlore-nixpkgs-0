From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdePackages.kitinerary: Adapt to Poppler 26.08 API changes
Date: Fri, 30 Oct 2026 10:28:16 +0000
Message-ID: <580914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580914
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package kdePackages.kitinerary depends on Poppler, but the version of kitinerary in the 26.05 release doesn't work with Poppler version 26.08 or newer. Apparently [due to security issues](https://github.com/NixOS/nixpkgs/issues/564871), Poppler version 26.10.0 was backported to 26.05 in #569531, which broke kitinerary.

This PR applies one of the commits from version 26.07.80, which is responsible for adding support for the API changes introduced in Poppler 26.08 ([commit](https://invent.kde.org/pim/kitinerary/-/commit/4b045ba2c8b2bda899a7ef77a3a68666d62a8423) and [github mirror](https://github.com/KDE/kitinerary/commit/4b045ba2c8b2bda899a7ef77a3a68666d62a8423)). This PR only applies to the release branch, as the unstable / master branch has version 26.08.2, which already includes this change.

resolves #580478

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (effectively [tested by @foliant755](https://github.com/NixOS/nixpkgs/issues/580478#issuecomment-6519223914))
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580914
base-commit: ed4c4359296d97f39c247a277715d284f9bad66f
