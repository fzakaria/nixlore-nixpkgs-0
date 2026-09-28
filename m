From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.15
Date: Mon, 28 Sep 2026 16:42:55 +0000
Message-ID: <567937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567937
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Bumps `mise` `2026.8.6` → `2026.9.15` ([upstream changelog](https://github.com/jdx/mise/blob/v2026.9.15/CHANGELOG.md)).

The 2026.9.x releases split mise into a library plus a thin CLI (new `mise-util` / `mise-settings` / `mise-brew-*` workspace crates). This moved several of the call sites the package used to patch and changed how completions are generated, so this needed more than a version + hash bump. All crates are in-tree path crates and `Cargo.lock` has zero `git+` deps, so vendoring stays clean (`cargoHash` only).

### What changed in `package.nix` and why

- **Runtime `git`/`bash` now resolve via `PATH`.** The runtime `git` and `bash` spawns moved into the `mise-util` crate and now resolve through `file::which(...)`, so the old `src/git.rs` / `src/env_diff.rs` string substitutions no longer match anything. Rather than chase the moved call sites (which upstream may move again), the binary is wrapped with `makeBinaryWrapper` to put nixpkgs' own `git` and `bash` on its `PATH` — pure and robust, and ensuring both are available on NixOS. `env` + `direnv` are still invoked by name from the top-level crate and remain pinned via `substituteInPlace` on `src/cli/direnv/exec.rs`.
- **Completions no longer shell out to a separate `usage` binary** (they embed `mise __complete_word__`), so the old `postInstall` `usage`-rewrite is dropped and the completions are installed as-is.
- **Dropped obsolete patch targets:** the removed `snapshots/*.snap` `patchShebangs` target and the moved `src/test.rs` bash substitution.
- **`checkFlags`:** `mise` runs its full `cargo test --all-features` suite (~3900 tests) in `checkPhase`. A handful assume against things the Nix build sandbox forbids; each skip is documented inline with its reason (details below).

## Nix build-sandbox notes (skipped tests)

`mise` runs its **full `cargo test --all-features` suite in `checkPhase`** (~3900 tests). A handful assume against the sandbox (no network, unprivileged user, untrusted `/`, no host toolchains) and are skipped with an inline reason on each:

All-platform skips:

| test(s) | reason |
|---|---|
| `tera::tests::test_last_modified` | asserts on file mtime, normalised in the Nix store |
| `system::packages::brew::cask::tests::` (~21) | fail with `brew-cask: refusing operation through untrusted directory /`; macOS/Homebrew-oriented |
| `system_install::tests::archive_boundary` | privileged filesystem op → `Operation not permitted` |
| `backend::spm::tests::test_inline_install_command_uses_install_environment` | shells out to the Swift toolchain, which is unavailable |
| `mise_binary_services_aube_node_gyp_bootstrap_trampoline` | runs the built `mise` to write a node-gyp trampoline → `Permission denied` |

Darwin-only skip:

| test(s) | reason |
|---|---|
| `system::defaults::tests::` (whole module, 7 tests) | exercise the macOS `defaults` binary and per-user containers, which the darwin sandbox refuses to exec / write to |

The macOS-sandbox tests upstream's own `default.nix` also lists (`sandbox::macos::*`, `cmd::tests::test_macos_sandbox_*`) actually **passed** on the aarch64-darwin builder here, so they are left enabled. Overall this mirrors what upstream's in-repo `default.nix` skips (~30 tests), reached independently.

## Cross-architecture validation

Built (including the full `checkPhase`) on four systems:

| system | host | result |
|---|---|---|
| `x86_64-linux` | build host | ✅ 3927 pass, 0 fail |
| `aarch64-darwin` | Apple silicon | ✅ 3527 + 349 pass, 0 fail |
| `aarch64-linux` | Raspberry Pi 5 | ✅ 3578 + 349 pass, 0 fail |
| `riscv64-linux` | Banana Pi F3 | ⚠️ blocked by a dependency, not mise (see below) |

Only the darwin-gated `system::defaults::tests::` skip is platform-specific; the Linux arches share one skip set.

On `riscv64-linux`, mise could not be built end-to-end — but **not because of mise**. A transitive dependency, `sqlite-3.53.3` (via `rusqlite`), fails its own upstream `mdevtest` suite on riscv64: specifically the `fuzzcheck-asan` fuzz runs over `fuzzdata2.db` (5 errors out of 982,919 tests). This is an AddressSanitizer-under-riscv quirk in sqlite's test suite, is fully reproducible, and is independent of this change — the branch touches only `pkgs/by-name/mi/mise/package.nix`, so `sqlite` is identical to `master` and fails the same way there. mise never reaches its own compile/checkPhase on riscv because the dependency's tests abort first. The three architectures above exercise mise's own build and full test suite.

## Things done

- Built on platform(s): x86_64-linux, aarch64-darwin, aarch64-linux (riscv64-linux attempted; blocked upstream by `sqlite`, see above).
- Ran the package's full test suite (`cargo test --all-features` in `checkPhase`) on each of the three.
- `nix fmt` (nixfmt-rfc-style), `nixpkgs-vet` ("Validated successfully"), and statix/deadnix/editorconfig checks pass.
- `passthru.tests` (`version`, `usageCompat`) build.

cc maintainers @konradmalik @Br1ght0ne

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567937
base-commit: aeb99607ced8132ea71b5927781006ce13573b9c
