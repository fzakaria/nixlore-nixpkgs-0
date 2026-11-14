From: "tvi" <tvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] reth: fix build with system libraries
Date: Sat, 14 Nov 2026 19:53:07 +0000
Message-ID: <588321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588321
X-GitHub-Login: tvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the build after https://github.com/NixOS/nixpkgs/pull/537108 made the Cargo setup hook require system libraries instead of vendored copies.

Add `pkg-config` to native build inputs and `libgit2`, `zlib`, `zstd`, and `rust-jemalloc-sys` to build inputs. Without these dependencies, the aarch64-darwin build fails when `zstd-sys` tries to invoke `pkg-config` to find `libzstd`.

Related tracking issues:
- https://github.com/NixOS/nixpkgs/issues/570944 (zstd)
- https://github.com/NixOS/nixpkgs/issues/570939 (libgit2)
- https://github.com/NixOS/nixpkgs/issues/570946 (zlib)

Similar fixes:
- https://github.com/NixOS/nixpkgs/pull/587157 (Foundry: system aws-lc, zstd, sqlite and jemalloc)
- https://github.com/NixOS/nixpkgs/pull/588100 (kftray: system aws-lc, libgit2 and sqlite)

Human review completed. Validation completed:
- `nix-build -A reth --no-out-link --option sandbox true` on aarch64-darwin, including the package's check phase.
- Built `reth --version` reports version 1.9.3.
- Formatting (`nixfmt --check`), `git diff --check`, and evaluation of the x86_64-linux package inputs pass.

`nixpkgs-review pr 588321 --no-shell --systems aarch64-darwin --package reth --option sandbox true --print-result` passed: 1 package built (`reth`). Linux builds have not been run.

AI disclosure: OpenCode with OpenAI GPT-6.1 Sol Fast assisted with investigation, the patch, validation commands, and this PR description. The commit includes an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/` (`reth --version`).
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/stable/#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588321
base-commit: b5c07c2ebabfd25ca8e6353df650e8d4fd756f7b
