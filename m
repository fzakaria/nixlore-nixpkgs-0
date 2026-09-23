From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustPlatform: make linker type explicit and correct missing target platforms
Date: Wed, 23 Sep 2026 23:58:44 +0000
Message-ID: <566361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566361
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Rust cross compilation currently has two related problems:

1. Cargo configuration points rustc at target-prefixed `cc` wrappers. Rust infers linker behavior from the executable name, but does not recognize an ambiguous `*-cc` name as a GCC or Clang driver. Bare-metal targets that default to `rust-lld` semantics can therefore pass direct-linker arguments such as `-flavor` and `--gc-sections` to GCC.
2. The supported platform lists in `rust/binary.nix` are maintained manually. They have become stale and omit supported targets such as `aarch64-unknown-none`, while retaining Nix systems whose inferred Rust target names do not correspond to built-in rustc targets.

## Changes

### Select explicit linker drivers

The Rust Cargo setup hook now selects the target-prefixed `gcc` or `clang` executable based on the compiler wrapper metadata, falling back to `cc` for unknown compiler types. This gives rustc enough information to select GCC or Clang linker semantics instead of retaining the target's `rust-lld` defaults.

This is applied to both host and target Cargo linker configuration. A no-std AArch64 bare-metal test was added to the existing Rust hook test project to cover the previously broken GCC link invocation.

Relevant upstream Rust behavior:

- [Linker-flavor inference from executable names](https://github.com/rust-lang/rust/blob/48a229ceaefd4985c50990b14116b6d856af0985/compiler/rustc_target/src/spec/mod.rs#L286-L345)
- [AArch64 bare-metal linker defaults](https://github.com/rust-lang/rust/blob/48a229ceaefd4985c50990b14116b6d856af0985/compiler/rustc_target/src/spec/targets/aarch64_unknown_none.rs#L13-L25)

### Generate supported Rust platforms

`rust/binary.nix` now reads its target lists from `platforms.json`. The accompanying `platforms.sh` queries the checkout's prebuilt rustc with `--print all-target-specs-json`, maps Nix system doubles to their `rustcTargetSpec`, and generates sorted lists based on Rust's tier and `host_tools` metadata.

Some Nix system doubles do not directly produce a valid built-in Rust target. `lib.systems` now canonicalizes the Solaris naming mismatch and supplies documented defaults for underspecified ARM NetBSD, MIPS64 and bare-metal RISC-V systems. Explicit `rust.rustcTarget` values continue to take precedence when a different ABI or ISA is required.

Keeping this mapping in `lib.systems`, rather than only in the generator, ensures Cargo and rustc receive the same valid target name advertised by the generated platform lists.

## Testing

- Evaluated `lib/tests/systems.nix`, including new canonicalization and explicit-override tests.
- Regenerated `platforms.json` and verified a second run produces no changes.
- Verified the generated lists remain sorted.
- Verified `pkgsCross.riscv32-embedded` resolves to `riscv32imac-unknown-none-elf`.
- Verified rustc recognizes `riscv32imac-unknown-none-elf`.
- Added an AArch64 bare-metal no-std regression test for the linker-driver selection.

Assisted-by: OpenAI Codex

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566361
base-commit: b3556016d740fc966584078cba77133e8ba98132
