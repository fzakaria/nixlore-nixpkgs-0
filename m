From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: add extraRustcOptsForProcMacro
Date: Thu, 23 Apr 2026 04:04:20 +0000
Message-ID: <512632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512632
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proc-macro crates are compiled as host dylibs that rustc loads via dlopen. When callers pass instrumentation flags through `extraRustcOpts` (e.g. `-Zsanitizer=address`, `-Cpasses=sancov-module`, `-Cinstrument-coverage`), the proc-macro dylib ends up with unresolved references to the corresponding runtime and fails to link or load.

Cargo avoids this by not applying `RUSTFLAGS` to host artifacts (build scripts, proc-macros, build-dependencies). buildRustCrate already exposes a separate `extraRustcOptsForBuildRs` for the build-script case; this adds the analogous knob for proc-macros.

The new attribute defaults to `null`, which falls back to `extraRustcOpts` so existing callers see no change. Setting it to `[]` is the typical opt-out when applying sanitizer/coverage flags tree-wide via `crateOverrides`.

Out of scope: build-dependency crates that are also linked into a build.rs binary. Since buildRustCrate compiles each crate once with a single flag set, a crate that appears in both the target and build-dep graphs cannot have different flags per role; addressing that needs a host/target compile split at the dependency-graph level (crate2nix or similar).

## Things done

- [x] Added two test cases (`procMacroExtraOptsInherit`, `procMacroExtraOptsOverride`) under `tests.buildRustCrate`
- [x] Verified existing test drv hashes unchanged (no behavior change for callers not setting the new attr)
- [x] Updated `doc/languages-frameworks/rust.section.md`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512632
base-commit: 8cd8ee769a1acfbae84cb6d18fd2717c1afca2e1
