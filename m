From: "kylescudder" <kylescudder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pigeon-mail: init at 0.1.0
Date: Sat, 31 Oct 2026 15:24:47 +0000
Message-ID: <581436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581436
X-GitHub-Login: kylescudder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Pigeon](https://github.com/kylescudder/pigeon), a local-first IMAP/SMTP desktop email client (Tauri + React, encrypted SQLite/SQLCipher store, passwords in the Secret Service keyring). MIT licensed; I am the upstream author.

The attribute is `pigeon-mail` because `pigeon` is already `mna/pigeon`, an unrelated Go PEG parser generator. The installed program is still `pigeon` (`mainProgram`).

The Bun dependencies are a fixed-output derivation pinned by `bun.lock`, with per-system hashes. The core crate's tests are not run in the sandbox: they need a Secret Service session and a mail fixture, and upstream runs them in its own CI. Two commits: the maintainer entry, then the package.

**AI disclosure:** this package, both commits, and this description were written with Claude Code (Claude Sonnet 5.5). I reviewed the diff before submitting.

**Verification** (in `nixos/nix` containers on an Apple Silicon Mac):
- `pigeon-mail` built from the `v0.1.0` tag on aarch64-linux (native, with the Nix sandbox) and on x86_64-linux (emulated, with `sandbox = false` and `filter-syscalls = false`, because Nix's seccomp filter does not load under emulation).
- `nixpkgs-review pr 581429` on x86_64-linux: 1 package added, `pigeon-mail`, built.
- The packaged binary was launched on both architectures through the project's self-test (`PIGEON_SELFTEST=1`, in real WebKitGTK under a virtual display with a throwaway keyring): 51 checks passed, 0 failed, covering the keyring, SQLCipher/FTS5, schema migration and viewer isolation.
- After adding `__structuredAttrs = true` the package was rebuilt on aarch64-linux (sandbox off, in the container). Not done: a build of the x86_64 package with the sandbox on, and any use with a real mail account or display.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581436
base-commit: fc992ac053a621b453506462a036229c5f80f6fb
