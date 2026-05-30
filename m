From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prototools: init at 0.2.0
Date: Sat, 30 May 2026 15:32:40 +0000
Message-ID: <525997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prototools: a collection of reverse-engineering utilities for the protobuf ecosystem.

This is **PR 1 of 2**. It adds `prototools`, a collection of Protocol Buffer
utilities open-sourced by ThalesGroup
(https://github.com/ThalesGroup/prototools).

PR 1 (this PR) packages `prototext`: a Rust utility for decoding protobuf
messages, with automatic type inference support. Supports lossless
decode/encode round-trip, even with non-canonical or malformed protobufs.
It also packages `prototext-codec`, the PyO3 Python binding for the
`prototext-core` Rust library.

PR 2 (follow-up) adds `reproto`: a Python utility for decompiling protobuf
descriptors back into .proto source code.

---

### What this adds

**`pkgs.prototools`** — a `symlinkJoin` of:

- **`prototext`** — a Rust CLI that converts protobuf binary wire format to
  and from a schema-aware textproto representation, with lossless round-trip.
  Supports auto-inference of the schema, given a database of descriptors.

- **`protoscan`** — a Python CLI that scans arbitrary binary files for
  embedded `FileDescriptorProto` blobs.

Also adds:

- **`python3Packages.prototext-codec`** — a PyO3 Rust extension exposing
  the `prototext-core` lossless protobuf decoder to Python.

---

### Notes

**`workspace-hack` crate**: the Cargo workspace uses
[`cargo-hakari`](https://docs.rs/cargo-hakari) to manage a `workspace-hack`
crate that deduplicates dependency feature unification across all crates,
ensuring they all depend on exactly the same set of inputs and speeding up
from-scratch builds. This crate appears in the vendored dependency tree but
has no effect on the built artefacts. Happy to take a different approach if
reviewers have a preference.

**PyO3 build approach**: the `fdp-scan` extension is built with a manual
`cargo build --release --lib` rather than maturin, consistent with the
project's existing `default.nix` (which also drives `cargo build` directly).

**`.pyi` type stubs**: `fdp_scan_lib.pyi` and `prototext_codec_lib.pyi` are
Python type stubs (generated from the Rust sources via `pyo3-stub-gen`)
committed to the source repository and copied into `site-packages` alongside
the `.so`.

**`prototext-codec` build approach**: like `fdp-scan`, built with a manual
`cargo build --release --lib` rather than maturin. The `patchPhase`
pre-compiles three `.pb` fixture files needed by `prototext-pyo3/build.rs`
(which links against `prototext-core`). Uses `pkgs.protobuf` (system
`protoc`) in `nativeBuildInputs` and `python3Packages.protobuf` in
`nativeCheckInputs` (for the Python `protobuf` module used by tests).

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files (`./result/bin/prototext`, `./result/bin/protoscan`)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525997
base-commit: 7efc7e3bb286675ef3e2f4d8789c83685d18ecfc
