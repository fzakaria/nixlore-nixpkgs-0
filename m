From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] maintainers: add composable affiliation metadata ("functional identities")
Date: Wed, 30 Sep 2026 16:57:08 +0000
Message-ID: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a condensed implementation of the idea of **functional identities**, discussed and laid out in https://github.com/NixOS/org/issues/271.

It is an approach orthogonal to the dissolved externally-managed company teams, that still allows to express the idea of "maintaining something as part of a role somewhere" and composing useful metadata based on this, but in a people-first way compatible with community values.

The general idea shall be understandable from the diff alone, but feel free to visit the org issue for a more verbose explanation and further background.

A simpler version of the `maintainer-list.nix` harness changes was discussed with @adisbladis at NixCon to ensure no regression on evaluation hot paths. This was before adding the fixpoint self reference and `fallbackMaintainers` computation though.

Main components:

- `README.md` documentation of the general idea
- `maintainer-list.nix` harness that automatically computes the overrides and aditions of additional data to a maintainer entry when accessing its affiliation directly (breaking recursive cycles)
- adjusting the `maintainer-module.nix` definition used in tests to accept the extended structure
- `get-maintainer.sh` can now also query for affiliation

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568731
base-commit: 67b5cf9be1c8d2170270509db4ed12e904a768b0
