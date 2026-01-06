From: "Blastra" <Blastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hvm
Date: Tue, 06 Jan 2026 17:35:48 +0000
Message-ID: <477501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477501
X-GitHub-Login: Blastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Step 1: Include the `bend` package in the list of packets to be installed in configuration.nix in /etc/configuration.nix within the square brackets of environment.systemPackages = with pkgs; [];

Step 2: `sudo nixos-rebuild switch` in terminal

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-25.11/nixpkgs.hvm.x86_64-linux/all (all builds)

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ahzc890ipjfbnc7p4162fg5q4zazzqvw-hvm-2.0.22.tar.gz
source root is hvm-2.0.22.tar.gz
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/hvm-2.0.22.tar.gz/Cargo.lock and /build/hvm-2.0.22-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
   Compiling libc v0.2.155
   Compiling utf8parse v0.2.1
   Compiling anstyle-query v1.0.3
   Compiling colorchoice v1.0.1
   Compiling is_terminal_polyfill v1.70.0
   Compiling anstyle v1.0.7
   Compiling clap_lex v0.7.0
   Compiling cc v1.0.97
   Compiling anstyle-parse v0.2.4
   Compiling strsim v0.11.1
   Compiling highlight_error v0.1.1
   Compiling TSPL v0.0.13
   Compiling anstream v0.6.14
   Compiling clap_builder v4.5.2
   Compiling num_cpus v1.16.0
   Compiling hvm v2.0.22 (/build/hvm-2.0.22.tar.gz)
warning: hvm@2.0.22: WARNING: CUDA compiler not found. HVM will not be able to run on GPU.
   Compiling clap v4.5.4
    Finished `release` profile [optimized] target(s) in 8.75s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 8 --profile release --target x86_64-unknown-linux-gnu --offline --
   Compiling memchr v2.7.2
   Compiling regex-syntax v0.8.3
   Compiling log v0.4.21
   Compiling lazy_static v1.4.0
   Compiling same-file v1.0.6
   Compiling similar v2.5.0
warning: hvm@2.0.22: WARNING: CUDA compiler not found. HVM will not be able to run on GPU.
   Compiling linked-hash-map v0.5.6
   Compiling console v0.15.8
   Compiling walkdir v2.5.0
   Compiling aho-corasick v1.1.3
   Compiling bstr v1.9.1
   Compiling regex-automata v0.4.6
   Compiling globset v0.4.14
   Compiling insta v1.39.0
   Compiling hvm v2.0.22 (/build/hvm-2.0.22.tar.gz)
    Finished `release` profile [optimized] target(s) in 14.72s
     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/hvm-a1a1ff053d6dce88)

running 1 test
test hvm::test_f24 ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/hvm-b48a933485ee8dd5)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/run.rs (target/x86_64-unknown-linux-gnu/release/deps/run-4647d3ff7ca4e3ef)

running 2 tests
stored new snapshot /build/hvm-2.0.22.tar.gz/tests/snapshots/run__file@empty.hvm.snap.new
test test_run_programs ... FAILED
test test_run_examples ... FAILED

failures:

---- test_run_programs stdout ----
testing "/build/hvm-2.0.22.tar.gz/tests/programs/empty.hvm"...
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ Snapshot Summary ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Snapshot file: tests/snapshots/run__file@empty.hvm.snap
Snapshot: file@empty.hvm
Source: tests/run.rs:46
Input file: tests/programs/empty.hvm
────────────────────────────────────────────────────────────────────────────────
Expression: rust_output
────────────────────────────────────────────────────────────────────────────────
-old snapshot
+new results
────────────┬───────────────────────────────────────────────────────────────────
    0     0 │ exit status: 101
    1     1 │ 
    2       │-thread 'main' panicked at src/ast.rs:545:41:
          2 │+thread 'main' (859) panicked at src/ast.rs:545:41:
    3     3 │ missing `@main` definition
    4     4 │ note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
────────────┴───────────────────────────────────────────────────────────────────
snapshot assertion from glob for 'file@empty.hvm' failed in line 46

  testing "/build/hvm-2.0.22.tar.gz/tests/programs/empty.hvm", C...

thread 'test_run_programs' (857) panicked at tests/run.rs:55:3:
assertion `left == right` failed: "/build/hvm-2.0.22.tar.gz/tests/programs/empty.hvm": C output does not match rust output
  left: "exit status: 101\n\nthread 'main' (870) panicked at src/ast.rs:545:41:\nmissing `@main` definition\nnote: run with `RUST_BACKTRACE=1` environment variable to display a backtrace\n"
 right: "exit status: 101\n\nthread 'main' (859) panicked at src/ast.rs:545:41:\nmissing `@main` definition\nnote: run with `RUST_BACKTRACE=1` environment variable to display a backtrace\n"
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_run_examples stdout ----
  testing (io) "/build/hvm-2.0.22.tar.gz/examples/demo_io/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/sort_bitonic/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sort_bitonic/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/sort_radix/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sort_radix/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/stress/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/stress/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/sum_rec/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sum_rec/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/sum_tree/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sum_tree/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/tuples/tuples.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/tuples/tuples.hvm", C...
To update snapshots run `cargo insta review`

thread 'test_run_examples' (856) panicked at /build/hvm-2.0.22-vendor/insta-1.39.0/src/glob.rs:128:9:
glob! resulted in 1 snapshot assertion failure


failures:
    test_run_examples
    test_run_programs

test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 16.61s

error: test failed, to rerun pass `--test run`
```

### Additional context

Terminal output when running nixos-rebuild switch:

unpacking 1 channels...
building the system configuration...
error: Cannot build '/nix/store/vq0q35hki8zpsj6ac7vv3g0ybk4blbk0-hvm-2.0.22.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/kiwwqhvrws49y4xbsl2p5dwiz3fd58s2-hvm-2.0.22
       Last 25 log lines:
testing "/build/hvm-2.0.22.tar.gz/examples/sort_bitonic/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sort_bitonic/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/sort_radix/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sort_radix/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/stress/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/stress/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/sum_rec/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sum_rec/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/sum_tree/main.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/sum_tree/main.hvm", C...
testing "/build/hvm-2.0.22.tar.gz/examples/tuples/tuples.hvm"...
  testing "/build/hvm-2.0.22.tar.gz/examples/tuples/tuples.hvm", C...
To update snapshots run `cargo insta review`
       >
thread 'test_run_examples' (856) panicked at /build/hvm-2.0.22-vendor/insta-1.39.0/src/glob.rs:128:9:
glob! resulted in 1 snapshot assertion failure
       >
       >
failures:
    test_run_examples
    test_run_programs
       >
test result: FAILED. 0 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 16.61s
       >
error: test failed, to rerun pass `--test run`
       For full logs, run:
         nix log /nix/store/vq0q35hki8zpsj6ac7vv3g0ybk4blbk0-hvm-2.0.22.drv
error: Cannot build '/nix/store/rnxwbxiyv4281jyya4ifdif1yxjickw9-Bend-0.2.37.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rvciidd9a5bi0wlh7a9pkrxiq861845l-Bend-0.2.37
error: Cannot build '/nix/store/c198c7418316vj8353j87mjxn95kl1pg-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vgg4fpbzpj5vvmvlf4898g82rywzpwva-system-path
error: Cannot build '/nix/store/b83cbpnksvh92byizgryal5nzg082b03-nixos-system-rapu-25.11.20251229.89dbf01.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p1g2g51333hyi1n62vf32dgbm7vms3qm-nixos-system-rapu-25.11.20251229.89dbf01
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."machine".config.system.build.toplevel' --no-link' returned non-zero exit status 1

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260103.30a3c51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477501
