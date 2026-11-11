From: "paolo-donorio" <paolo-donorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cachix: 1.12.1 -> 1.15.0
Date: Wed, 11 Nov 2026 13:43:39 +0000
Message-ID: <586728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586728
X-GitHub-Login: paolo-donorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps the manually maintained cachix override from 1.12.1 to 1.14.0.

Changelog: https://github.com/cachix/cachix/blob/v1.14.0/cachix/CHANGELOG.md

Changes to the override:

- `cachix-api` now needs `openapi3`, so it is added as a build dependency.
- The `cachix` test suite spawns the built `cachix` binary, which is not on `PATH` during checks. The binary is added in `preCheck`. Upstream's own flake does the same.
- `ram` and `crypton` need no change. The cabal flag falls back to `memory` with the `crypton` in this package set (1.0.6).

Disclosure: I used Claude Code (Sonnet 5.5) to explore the build failures and write the override and this text. I reviewed the diff and the build logs myself and ran the build below.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`cachix --version` prints 1.14.0.)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

The test suite runs with the `preCheck` change: 165 examples, 0 failures.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/586728
base-commit: 7700d54744422909c22b9b6ae784acc882676e9e
