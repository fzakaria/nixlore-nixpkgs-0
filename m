From: "xsteadfastx" <xsteadfastx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] epkowa: disable pipefail for rpm2cpio|cpio install phases
Date: Mon, 24 Aug 2026 12:50:15 +0000
Message-ID: <556059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556059
X-GitHub-Login: xsteadfastx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `epkowa` plugin derivations extract Epson rpms via `rpm2cpio X | cpio -idmv`. Under stdenv's `pipefail`, cpio closes the pipe as soon as it has the complete archive, so rpm2cpio can then be killed by SIGPIPE — turning a harmless race into a hard build failure (exit 141) that flakes `nixos-rebuild` and CI (see #541364).

Each `installPhase` now starts with `set +o pipefail`. cpio is the last command in the pipe, so its own exit status still gates correctness without pipefail (it returns non-zero on truncated archives), so a broken package can never be shipped. This mirrors the same fix already applied to the identical `rpm2cpio|cpio` pipe in `pkgs/build-support/vm/default.nix`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

## Disclosure

This change was drafted with the assistance of an LLM coding agent (deepseek-v4-flash, via the `pi` agent), reviewed and verified by the author before submission. Verification used `nixpkgs-review pr 556059 --no-shell` (built `epkowa` on x86_64-linux) and the PR CI checks.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/556059
base-commit: 37cce951e5e18fc37eba3db84aa792094dbafd97
