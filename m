From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] {super,prusa}-slicer: split package definitions
Date: Sun, 01 Nov 2026 15:21:24 +0000
Message-ID: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package definition of super-slicer is currently the definition of prusa-slicer plus a stack of overrides.  This makes reasoning about either package more difficult.  This PR refactors the definition of super-slicer so it's no longer dependent on the definition of prusa-slicer, which makes sense -- at least to me -- given they're related but separate projects.

This PR also adds a couple of nominally new packages that previously existed only inside the definitions of prusa-slicer or super-slicer.  They're unmaintained, because they were unmaintained previously, but that's now more obvious because they're exposed at the top level.

Lots of commits here: the derivations of super-slicer and prusa-slicer are changed by this PR, but for ease of reviewing and any future problem investigation, the commits that change derivations are quite small; the larger refactoring changes can be verified as safe because they don't change the derivations.

I'm creating the PR now, because I wanted to scratch this itch, but because it's possible this is a breaking change, I'm going to flag it as waiting for the 26.11 branch cut.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran ~`nixpkgs-review`~ [`npb`](https://github.com/samestep/npb) on this PR.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581801
base-commit: 26d70dd653ee680c3be544a3fead85a83bdeb1fb
