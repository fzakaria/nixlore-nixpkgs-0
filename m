From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cargo-valgrind
Date: Fri, 25 Jul 2025 15:41:03 +0000
Message-ID: <428375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428375
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)
- master

### Steps to reproduce
```shell
$ nix build github:NixOS/nixpkgs/master#cargo-valgrind
error: builder for '/nix/store/c58f5m6sc7r3j3fmx0qhi80naxq3sjlv-cargo-valgrind-2.3.2.drv' failed with exit code 101;
       last 25 log lines:
       > test environment_variables_are_passed_to_program_under_test ... ok
       > test stack_overflow_in_program_under_test ... ok
       >
       > failures:
       >
       > ---- empty_tests_not_leak_in_release_mode stdout ----
       >
       > thread 'empty_tests_not_leak_in_release_mode' panicked at /build/rustc-1.88.0-src/library/core/src/ops/function.rs:250:5:
       > Unexpected failure.
       > code-200
       > stderr=```"   Compiling ffi-bug v0.0.0 (/build/source/tests/ffi-bug)\n    Finished `release` profile [optimized] target(s) in 0.35s\n     Running unittests src/main.rs (tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd)\n       Error leaked 48 B in 1 block\n        Info stack trace (user code at the bottom)\n             at malloc\n             at std::thread::current::init_current\n             at std::sync::mpmc::context::Context::new\n             at std::sys::thread_local::native::lazy::Storage<T,D>::initialize\n             at std::sync::mpmc::list::Channel<T>::recv\n             at std::sync::mpmc::Receiver<T>::recv_timeout\n             at test::run_tests\n             at test::console::run_tests_console\n             at test::test_main\n             at test::test_main_static\n             at std::sys::backtrace::__rust_begin_short_backtrace\n             at std::rt::lang_start::{{closure}}\n     Summary Leaked 48 B total (0 other errors)\nerror: test failed, to rerun pass `--bin ffi-bug`\n\nCaused by:\n  process didn\'t exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind /build/source/tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd` (exit status: 127)\nnote: test exited abnormally; to see the full output pass --nocapture to the harness.\n"```
       > command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind" "valgrind" "test" "--release" "--manifest-path" "tests/ffi-bug/Cargo.toml"`
       > code=200
       > stdout="\nrunning 5 tests\ntest tests::t3 ... ok\ntest tests::t2 ... ok\ntest tests::t5 ... ok\ntest tests::t1 ... ok\ntest tests::t4 ... ok\n\ntest result: ok. 5 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.19s\n\n"
       > stderr="   Compiling ffi-bug v0.0.0 (/build/source/tests/ffi-bug)\n    Finished `release` profile [optimized] target(s) in 0.35s\n     Running unittests src/main.rs (tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd)\n       Error leaked 48 B in 1 block\n        Info stack trace (user code at the bottom)\n             at malloc\n             at std::thread::current::init_current\n             at std::sync::mpmc::context::Context::new\n             at std::sys::thread_local::native::lazy::Storage<T,D>::initialize\n             at std::sync::mpmc::list::Channel<T>::recv\n             at std::sync::mpmc::Receiver<T>::recv_timeout\n             at test::run_tests\n             at test::console::run_tests_console\n             at test::test_main\n             at test::test_main_static\n             at std::sys::backtrace::__rust_begin_short_backtrace\n             at std::rt::lang_start::{{closure}}\n     Summary Leaked 48 B total (0 other errors)\nerror: test failed, to rerun pass `--bin ffi-bug`\n\nCaused by:\n  process didn\'t exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind /build/source/tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd` (exit status: 127)\nnote: test exited abnormally; to see the full output pass --nocapture to the harness.\n"
       >
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     empty_tests_not_leak_in_release_mode
       >
       > test result: FAILED. 4 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.26s
       >
       > error: test failed, to rerun pass `--test regression`
       For full logs, run 'nix log /nix/store/c58f5m6sc7r3j3fmx0qhi80naxq3sjlv-cargo-valgrind-2.3.2.drv'.
[Failed with 1]
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303188859

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rv4xjbhv4k5qvg0npvl6bmm3d0r7nflw-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-valgrind-2.3.2-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[32m   Compiling[0m proc-macro2 v1.0.94
[1m[32m   Compiling[0m unicode-ident v1.0.18
[1m[32m   Compiling[0m libc v0.2.163
[1m[32m   Compiling[0m io-lifetimes v1.0.11
[1m[32m   Compiling[0m rustix v0.37.28
[1m[32m   Compiling[0m linux-raw-sys v0.3.8
[1m[32m   Compiling[0m log v0.4.18
[1m[32m   Compiling[0m thiserror v1.0.65
[1m[32m   Compiling[0m serde v1.0.210
[1m[32m   Compiling[0m bitflags v1.3.2
[1m[32m   Compiling[0m unicode-linebreak v0.1.5
[1m[32m   Compiling[0m cargo-valgrind v2.3.2 (/build/source)
[1m[32m   Compiling[0m unicode-width v0.1.12
[1m[32m   Compiling[0m lazy_static v1.5.0
[1m[32m   Compiling[0m smawk v0.3.2
[1m[32m   Compiling[0m xml-rs v0.8.20
[1m[32m   Compiling[0m bytesize v1.1.0
[1m[32m   Compiling[0m temp-file v0.1.9
[1m[32m   Compiling[0m quote v1.0.40
[1m[32m   Compiling[0m syn v2.0.56
[1m[32m   Compiling[0m terminal_size v0.1.17
[1m[32m   Compiling[0m textwrap v0.14.2
[1m[32m   Compiling[0m thiserror-impl v1.0.65
[1m[32m   Compiling[0m serde_derive v1.0.210
[1m[32m   Compiling[0m is-terminal v0.4.7
[1m[32m   Compiling[0m colored v1.9.4
[1m[32m   Compiling[0m serde-xml-rs v0.5.1
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 14.96s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 16 --profile release --target x86_64-unknown-linux-gnu --offline -- --skip tests_are_runnable --skip default_cargo_project_reports_no_violations
[1m[32m   Compiling[0m memchr v2.5.0
[1m[32m   Compiling[0m autocfg v1.4.0
[1m[32m   Compiling[0m either v1.13.0
[1m[32m   Compiling[0m predicates-core v1.0.3
[1m[32m   Compiling[0m doc-comment v0.3.3
[1m[32m   Compiling[0m regex-syntax v0.6.29
[1m[32m   Compiling[0m normalize-line-endings v0.3.0
[1m[32m   Compiling[0m regex-automata v0.1.10
[1m[32m   Compiling[0m termtree v0.2.4
[1m[32m   Compiling[0m difflib v0.4.0
[1m[32m   Compiling[0m wait-timeout v0.2.1
[1m[32m   Compiling[0m predicates-tree v1.0.5
[1m[32m   Compiling[0m itertools v0.10.5
[1m[32m   Compiling[0m num-traits v0.2.18
[1m[32m   Compiling[0m aho-corasick v0.7.20
[1m[32m   Compiling[0m bstr v0.2.17
[1m[32m   Compiling[0m float-cmp v0.9.0
[1m[32m   Compiling[0m regex v1.7.3
[1m[32m   Compiling[0m predicates v2.1.1
[1m[32m   Compiling[0m assert_cmd v2.0.5
[1m[32m   Compiling[0m cargo-valgrind v2.3.2 (/build/source)
[1m[32m    Finished[0m `release` profile [optimized] target(s) in 30.56s
[1m[32m     Running[0m unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/cargo_valgrind-df0d3cd0abeafcc2)

running 6 tests
test valgrind::xml::tests::invalid_hex_digits_are_an_error ... ok
test valgrind::xml::tests::missing_hex_prefix_is_an_error ... ok
test valgrind::xml::tests::hex_and_prefix_case_is_ignored ... ok
test valgrind::xml::tests::unique_ids_have_to_be_in_hex_with_prefix ... ok
test valgrind::xml::tests::unique_id_is_64bit ... ok
test valgrind::xml::tests::sample_output ... ok

test result: ok. 6 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

[1m[32m     Running[0m tests/a-default-cargo-project.rs (target/x86_64-unknown-linux-gnu/release/deps/a_default_cargo_project-3a376e9b19bda1fc)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.00s

[1m[32m     Running[0m tests/cli.rs (target/x86_64-unknown-linux-gnu/release/deps/cli-871783fdb2b7c329)

running 3 tests
test help_is_supported ... ok
test examples_are_runnable ... ok
test leak_detected ... ok

test result: ok. 3 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.19s

[1m[32m     Running[0m tests/regression.rs (target/x86_64-unknown-linux-gnu/release/deps/regression-c7a433a4bfba0ebe)

running 5 tests
test invalid_free ... ok
test empty_tests_not_leak_in_release_mode ... FAILED
test duplicate_stack_fields ... ok
test environment_variables_are_passed_to_program_under_test ... ok
test stack_overflow_in_program_under_test ... ok

failures:

---- empty_tests_not_leak_in_release_mode stdout ----

thread 'empty_tests_not_leak_in_release_mode' panicked at /build/rustc-1.88.0-src/library/core/src/ops/function.rs:250:5:
Unexpected failure.
code-200
stderr="   Compiling ffi-bug v0.0.0 (/build/source/tests/ffi-bug)\n    Finished `release` profile [optimized] target(s) in 0.35s\n     Running unittests src/main.rs (tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd)\n       Error leaked 48 B in 1 block\n        Info stack trace (user code at the bottom)\n             at malloc\n             at std::thread::current::init_current\n             at std::sync::mpmc::context::Context::new\n             at std::sys::thread_local::native::lazy::Storage<T,D>::initialize\n             at std::sync::mpmc::list::Channel<T>::recv\n             at std::sync::mpmc::Receiver<T>::recv_timeout\n             at test::run_tests\n             at test::console::run_tests_console\n             at test::test_main\n             at test::test_main_static\n             at std::sys::backtrace::__rust_begin_short_backtrace\n             at std::rt::lang_start::{{closure}}\n     Summary Leaked 48 B total (0 other errors)\nerror: test failed, to rerun pass `--bin ffi-bug`\n\nCaused by:\n  process didn\'t exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind /build/source/tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd` (exit status: 127)\nnote: test exited abnormally; to see the full output pass --nocapture to the harness.\n"
command=`"/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind" "valgrind" "test" "--release" "--manifest-path" "tests/ffi-bug/Cargo.toml"`
code=200
stdout="\nrunning 5 tests\ntest tests::t3 ... ok\ntest tests::t2 ... ok\ntest tests::t5 ... ok\ntest tests::t1 ... ok\ntest tests::t4 ... ok\n\ntest result: ok. 5 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.19s\n\n"
stderr="   Compiling ffi-bug v0.0.0 (/build/source/tests/ffi-bug)\n    Finished `release` profile [optimized] target(s) in 0.35s\n     Running unittests src/main.rs (tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd)\n       Error leaked 48 B in 1 block\n        Info stack trace (user code at the bottom)\n             at malloc\n             at std::thread::current::init_current\n             at std::sync::mpmc::context::Context::new\n             at std::sys::thread_local::native::lazy::Storage<T,D>::initialize\n             at std::sync::mpmc::list::Channel<T>::recv\n             at std::sync::mpmc::Receiver<T>::recv_timeout\n             at test::run_tests\n             at test::console::run_tests_console\n             at test::test_main\n             at test::test_main_static\n             at std::sys::backtrace::__rust_begin_short_backtrace\n             at std::rt::lang_start::{{closure}}\n     Summary Leaked 48 B total (0 other errors)\nerror: test failed, to rerun pass `--bin ffi-bug`\n\nCaused by:\n  process didn\'t exit successfully: `/build/source/target/x86_64-unknown-linux-gnu/release/cargo-valgrind /build/source/tests/ffi-bug/target/x86_64-unknown-linux-gnu/release/deps/ffi_bug-242da120b68e75dd` (exit status: 127)\nnote: test exited abnormally; to see the full output pass --nocapture to the harness.\n"

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    empty_tests_not_leak_in_release_mode

test result: FAILED. 4 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.26s

[1m[31merror[0m[1m:[0m test failed, to rerun pass `--test regression`
```
### Additional context

_No response_

### System metadata

---

### Notify maintainers

@otavio @matthiasbeyer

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
GitHub: https://github.com/NixOS/nixpkgs/issues/428375
