From: "KirilMihaylov" <KirilMihaylov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cargo-llvm-cov
Date: Sun, 07 Dec 2025 11:20:14 +0000
Message-ID: <468654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468654
X-GitHub-Login: KirilMihaylov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Run:
* (without flakes) `nix-shell -p cargo-llvm-cov`,
* (with flakes) `nix shell nixpkgs#cargo-llvm-cov`;

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running tests/test.rs (target/x86_64-unknown-linux-gnu/release/deps/test-8533ee6e972b73ac)

running 19 tests
test merge ... ignored
test no_coverage ... ignored
test update_readme ... ok
test invalid_arg_no_passthrough ... ok
test version ... ok
test help ... ok
test invalid_arg ... ok
test show_env ... ok
test build_dir ... FAILED
test open_report ... ok
test clean_profraw_only ... ok
test instantiations ... ok
test cargo_config ... ok
test no_test ... ok
test merge_failure_mode_all ... ok
test clean_ws ... ok
test bin_crate ... ok
test real1 ... ok
test virtual1 ... ok

failures:

---- build_dir stdout ----
model=build_dir/name=build_dir

thread 'build_dir' (1106) panicked at tests/test.rs:40:9:
assertion failed: `self.status.success()`:

STDOUT:
------------------------------------------------------------

------------------------------------------------------------

STDERR:
------------------------------------------------------------
info: when --target option is used, coverage for proc-macro and build script will not be displayed because cargo does not pass RUSTFLAGS to them
info: cargo-llvm-cov currently setting cfg(coverage); you can opt-out it by passing --no-cfg-coverage
warning: process didn't exit successfully: `/nix/store/742kq790y4nd92s4l4arg7ij8h7is5ar-cargo-1.91.1/bin/cargo clean --package build_dir --target x86_64-unknown-linux-gnu --color never --manifest-path /build/.tmplYkBSP/Cargo.toml --target-dir /build/.tmplYkBSP/target/llvm-cov-target` (exit status: 101)
--- stderr
error: failed to create directory `/homeless-shelter/.cargo/build/25/26510573af7218`

Caused by:
  Permission denied (os error 13)

warning: /build/.tmplYkBSP/Cargo.toml: no edition set: defaulting to the 2015 edition while the latest is 2024
error: failed to create directory `/homeless-shelter/.cargo/build/25/26510573af7218`

Caused by:
  Permission denied (os error 13)
error: process didn't exit successfully: `/nix/store/742kq790y4nd92s4l4arg7ij8h7is5ar-cargo-1.91.1/bin/cargo test --tests --target x86_64-unknown-linux-gnu --manifest-path /build/.tmplYkBSP/Cargo.toml --target-dir /build/.tmplYkBSP/target/llvm-cov-target --color never` (exit status: 101)

------------------------------------------------------------

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    build_dir

test result: FAILED. 16 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out; finished in 25.30s

error: test failed, to rerun pass `--test test`
error: Cannot build '/nix/store/kc9kf4akqgcvwfzm57lzm5cp7p8wzyxv-cargo-llvm-cov-0.6.20.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/wqr8ry3mwyq0icjr9iin62pgh43bcfrp-cargo-llvm-cov-0.6.20
       Last 25 log lines:
       > warning: process didn't exit successfully: `/nix/store/742kq790y4nd92s4l4arg7ij8h7is5ar-cargo-1.91.1/bin/cargo clean --package build_dir --target x86_64-unknown-linux-gnu --color never --manifest-path /build/.tmplYkBSP/Cargo.toml --target-dir /build/.tmplYkBSP/target/llvm-cov-target` (exit status: 101)
       > --- stderr
       > error: failed to create directory `/homeless-shelter/.cargo/build/25/26510573af7218`
       >
       > Caused by:
       >   Permission denied (os error 13)
       >
       > warning: /build/.tmplYkBSP/Cargo.toml: no edition set: defaulting to the 2015 edition while the latest is 2024
       > error: failed to create directory `/homeless-shelter/.cargo/build/25/26510573af7218`
       >
       > Caused by:
       >   Permission denied (os error 13)
       > error: process didn't exit successfully: `/nix/store/742kq790y4nd92s4l4arg7ij8h7is5ar-cargo-1.91.1/bin/cargo test --tests --target x86_64-unknown-linux-gnu --manifest-path /build/.tmplYkBSP/Cargo.toml --target-dir /build/.tmplYkBSP/target/llvm-cov-target --color never` (exit status: 101)
       >
       > ------------------------------------------------------------
       >
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     build_dir
       >
       > test result: FAILED. 16 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out; finished in 25.30s
       >
       > error: test failed, to rerun pass `--test test`
       For full logs, run:
         nix log /nix/store/kc9kf4akqgcvwfzm57lzm5cp7p8wzyxv-cargo-llvm-cov-0.6.20.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hv1dx0bah4m1mw2asfrg29wl17by9ngd-source`

### Notify maintainers

@wucke13 @matthiasbeyer @CobaltCause

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/468654
