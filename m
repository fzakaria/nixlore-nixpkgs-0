From: "denisotree" <denisotree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qrow: init at 1.0.0
Date: Thu, 20 Aug 2026 18:54:05 +0000
Message-ID: <554785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554785
X-GitHub-Login: denisotree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `qrow`, which queries rows in tables, documents and databases — CSV, TSV, JSON, JSONL,
YAML, TOML, Markdown, Parquet, Arrow, Excel, SQLite and DuckDB — from the terminal (filtering,
sorting, pivots, joins, computed columns, charts) or through an AI assistant via its MCP server.
Homepage: https://qrow.dev, source: https://github.com/denisotree/qrow

**Retargeted while this PR was open.** It was opened as `tuitab: init at 0.9.5`. Upstream
froze tuitab at 0.11.1 and continues development as the separate project qrow, starting at
1.0.0 (the old name also collided with an unrelated tool on its `ttab` alias), so this PR now adds
`pkgs/by-name/qr/qrow` at 1.0.0. tuitab never reached Nixpkgs and is not proposed.

I am the upstream author and will maintain the package.

Two decisions a reviewer will likely ask about, answered up front.

**DuckDB and SQLite are statically linked from the crates' own bundled sources.**
`libduckdb-sys` ships the DuckDB amalgamation inside the crate and builds it with `cc` — no
network, no CMake, no bindgen — so the default build is already hermetic in the sandbox and needs
no `buildInputs` at all. Unbundling just DuckDB via `--no-default-features` would be a half
measure: `rusqlite`'s `bundled` feature is hard-wired in upstream's `[dependencies]` and cannot be
switched off without patching `Cargo.toml`, so SQLite stays vendored either way. It would also
couple the package to `pkgs.duckdb`'s version — they match today (both 1.5.5), but the crate pins a
specific DuckDB release, so the next duckdb bump would break the build. For the record, if you do
want the system library: `pkgs.duckdb` installs no `duckdb.pc`, so it needs
`DUCKDB_LIB_DIR`/`DUCKDB_INCLUDE_DIR` rather than pkg-config. Happy to switch if you prefer.

**`qrw` is a symlink to `qrow`.**
Upstream declares it as a separate `[[bin]]` target whose source is byte-identical to
`fn main() { qrow::run() }`, so an unrestricted build installs two full copies of a ~120 MB
binary. `cargoBuildFlags = [ "--bin" "qrow" ]` plus a `postInstall` symlink avoids that; `argv[0]`
is read only for the name in the usage line, which the symlink keeps. `cargoTestFlags` is
deliberately left unrestricted, because `tests/mcp_tests.rs` needs `CARGO_BIN_EXE_qrow` and
`tests/terminal_tests.rs` `CARGO_BIN_EXE_qrw`. The AUR, Homebrew and Debian packages do the same.

The full upstream test suite runs in `checkPhase` and passes unmodified — 42 integration test
targets plus the unit and doc tests, no `checkFlags`, no `doCheck = false`. It exercises the
SQLite, DuckDB and Parquet read/write paths, which is what actually demonstrates the vendored
libraries work. `versionCheckHook` passes, `qrw` is a symlink to `qrow`, and
`nix-store -q --references` on the output lists only `glibc` and `gcc-lib`.

**Heads-up on build resources.** `checkPhase` links about 45 separate test binaries, each a full
release-LTO link of a statically-bundled DuckDB + Polars binary. This peaked around 15 GB RSS on
my builder and `checkPhase` alone took 1 h 38 min on 10 cores; an 8 GB machine OOM-killed `polars-core` outright. `cargoBuildFlags` keeps the install
side to one binary, but the test link is unavoidable short of disabling tests.

**Platform coverage.** Only `aarch64-linux` was built and tested locally. I declare
`meta.platforms = lib.platforms.unix` on the strength of upstream's own CI, which builds and tests
on both Linux and macOS and ships darwin release binaries — but I have no Nix darwin builder, so
the other platforms are unverified by me. Happy to narrow to `platforms.linux` if darwin fails.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
      (Not run: nothing in Nixpkgs depends on this new leaf package, and my builder is a
      container without a full clone. `ci.nixpkgs-vet` passed for the earlier `tuitab`
      revision of this PR and was not re-run locally after the move to `pkgs/by-name/qr/qrow`;
      the PR's CI runs it.)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation disclosure

Per the [automation/AI policy]: this contribution was produced with substantial assistance from
Claude Code (model `claude-opus-5`), covering the packaging investigation, the `package.nix`
expression, the maintainer entry, and this pull request summary. Both commits carry an
`Assisted-by: Claude Code (claude-opus-5)` trailer.

I am the upstream author of qrow and of tuitab, and I am accountable for both commits. The output was verified rather than taken on trust: the
package was built in a `nixos/nix` container on aarch64-linux (Nix's own sandbox off, as
Docker on macOS does not allow it), upstream's full test suite runs and passes in
`checkPhase`, `versionCheckHook` passes, `nixfmt-rfc-style --check` is clean, and both
installed commands were run. For the earlier `tuitab` revision I additionally read back
`.duckdb`/`.sqlite` files written by `pkgs.duckdb`/`pkgs.sqlite` and did a JSON-RPC round
trip against the MCP mode. The
verification tooling is exactly the standard Nixpkgs CI checks named above.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/554785
base-commit: 6f928b7387cbd7d5f1416244db5a3cabcd8fed01
