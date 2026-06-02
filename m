From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.graphite-web: 1.1.10-unstable-2025-02-24 -> 1.2.1-pre2
Date: Tue, 02 Jun 2026 23:51:14 +0000
Message-ID: <527340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527340
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[![](https://hydra-banner.harinn.dev/build/329636259)](https://hydra.nixos.org/build/329636259)

As an alternative to #520862, this PR fixes this package after it was broken by #382964.

The initial build failure was caused by setting `pyproject = true` without adding `build-system = [ setuptools ]`. The first commit in this PR fixes that.

Later, #488406 included #486806 which brought in python/cpython#142744, breaking `test_standard_finder`. The second commit in this PR fixes that by updating to an upstream version that includes graphite-project/graphite-web#2904.

In the meantime, #471587 included #462746 which updated Django from version 4 to version 5 in NixOS/nixpkgs@bf99d6c4ca9a67ed22864bbe481fadb2b2f393c4, breaking `test_epoch_naive`. The third commit in this PR fixes that via graphite-project/graphite-web#2914.

Finally, the fourth commit in this PR fixes the following error that occurs if you e.g. try to build `python313Packages.graphite-web` and `python314Packages.graphite-web` concurrently on Darwin without sandboxing:
```
# Warning: Could not create server TCP listening socket *:6379: bind: Address already in use
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/527340
base-commit: 5483cd4d2a6afb8beed16e6b4d1afc79fdc2d29f
