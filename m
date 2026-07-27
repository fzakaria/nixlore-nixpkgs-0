From: "sazardev" <sazardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shiki: init at 0.8.2
Date: Mon, 27 Jul 2026 16:29:09 +0000
Message-ID: <546353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546353
X-GitHub-Login: sazardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds `shiki`, a TUI note-taking app written in Rust (inspired by Yazi's
three-pane layout and modal navigation). Notes are plain Markdown files
with YAML frontmatter, organized into "notebooks" — each its own git
repo, with built-in sync/push/pull.

- Homepage: https://github.com/sazardev/shiki
- License: MIT
- `pkgs/by-name/sh/shiki/package.nix`, `rustPlatform.buildRustPackage`,
  `cargoHash` (no git dependencies in `Cargo.lock`, so no aggregate
  `outputHashes` needed; `cargoLock.lockFile` can't be used here since it
  reads the lockfile out of `src` at evaluation time, which needs
  import-from-derivation — nixpkgs' PR eval CI runs with
  `allow-import-from-derivation=false` and fails on that).
- `git2`'s `Cargo.toml` hardcodes the `vendored-openssl` feature (needed
  for the project's own cross-platform release binaries); this package
  overrides that via `OPENSSL_NO_VENDOR = 1` to link nixpkgs' own
  `openssl` instead, same as nixpkgs' `gitui` package for the identical
  situation. `syntect`'s default features similarly pull in `onig_sys`;
  `RUSTONIG_SYSTEM_LIBONIG = true` links nixpkgs' `oniguruma` instead of
  building its own copy, same as nixpkgs' `atac` package.
- `libgit2-sys`'s vendored build (hardcoded via `git2`'s
  `vendored-libgit2` feature) still compiles from source, hence `cmake`
  in `nativeBuildInputs`; `perl`/`nasm` cover `openssl-sys`/`aws-lc-sys`'s
  own build scripts.

I'm the upstream author of `shiki` (added myself as a maintainer in a
separate commit).

Some of the code and commit message text in this PR was produced with
help from Claude Code (Claude Sonnet 5); see the `Assisted-by:` trailer
on the `shiki: init at 0.8.2` commit. I reviewed and understand the
change and take responsibility for it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546353
base-commit: 4107b1296f8c53510bf6a0dacb52ef0ecdb56368
