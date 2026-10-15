From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yb: 0.5.2 -> 0.7.2
Date: Thu, 15 Oct 2026 08:17:24 +0000
Message-ID: <574353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574353
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `yb` (secure blob storage on a YubiKey) to 0.7.2.
Changelog: https://github.com/douzebis/yb/blob/v0.7.2/CHANGELOG.md

This PR was opened for 0.6.0 and is updated in place to 0.7.2.

Highlights:

- 0.7.2: the test harness's FIDO2 emulator takes OpenSK from crates.io, no longer from a fork pinned to a git commit, so the vendored dependencies no longer include OpenSK's repository (nor OpenSSL).  No change to `yb` itself.
- 0.7.1: a YubiKey not set up for yb gets "no store on this YubiKey, run `yb format`" instead of an unexpected card error.
- 0.7.0: post-quantum stores (`yb format --post-quantum`, protected by the YubiKey's FIDO2 `hmac-secret` rather than PIV's elliptic-curve keys), and safe concurrent use of one YubiKey by several programs (yb takes the PC/SC lock).
- 0.6.0: blob signatures cover each blob's name and metadata (signature version 2).

Upgrade notes:

- `--pin` and `--key` are removed (deprecated since 0.4, a secret on the command line is visible to other users): use `YB_PIN`, `--pin-stdin` or the prompt; `YB_MANAGEMENT_KEY` or the key kept on the YubiKey.
- Every computer sharing a YubiKey should be updated: yb 0.5 reports blobs stored by 0.6 and later as CORRUPTED (they are not), and versions before 0.7 take no lock.

Packaging changes:

- `buildInputs`: `libfido2`, for post-quantum stores (the package and the test harness).
- yb now generates its bash completion with the fixes the recipe used to patch in (`compopt -o filenames`, words with spaces): the `substituteInPlace` is gone.
- Release builds ignore `YB_FIXTURE` (a simulated YubiKey for tests), so that a stray variable cannot redirect yb, and its secrets, to a file. `nixosTests.yb` now checks that the packaged `yb` ignores it, and runs `yb_cli_tests` against a `yb` built from the same source with the `test-fixture` feature. That build lives in `ybPivHarnessTests`' `libexec/` (not in `PATH`).

Upstream builds and tests this exact recipe (staged in the repository's `nixpkgs/` directory) in its CI, including the NixOS VM test.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
  - (aarch64-linux and aarch64-darwin: built and tested by upstream CI with this recipe, against nixos-unstable rather than master.)
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI disclosure

This update was prepared with Claude Code (Claude Opus 5.5): the packaging
changes, the commit message and this description were drafted with it and
reviewed by me, the maintainer, who is responsible for them.  The commit
carries an `Assisted-by:` trailer.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574353
base-commit: 37ea58646c8a2a92ca9d0410ecac5f62e82cbd34
