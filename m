From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deno
Date: Sat, 28 Nov 2026 22:39:34 +0000
Message-ID: <594759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594759
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #594454.

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

Check out nixpkgs 26.05.

```
$ nix build .#deno
```

This succeeds on current unstable but fails building dependency rusty-v8 on 26.05 as of this morning.


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/355638599/step/2/log

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/zvnpb42lpkf78m63slv6cy0skmd2j20g-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
applying patch /nix/store/4bi5p1scz06q69spq8fvhsb5jkm9klkx-librusty_v8_no_downloads.patch
patching file build.rs
Hunk #1 succeeded at 289 (offset 38 lines).
Hunk #2 succeeded at 609 (offset 149 lines).
applying patch /nix/store/c4shffrxva841v8y728n90lkx8zmdq36-llvm22.patch
patching file build/config/compiler/BUILD.gn
Hunk #1 succeeded at 1590 (offset -326 lines).
patching file build/config/compiler/BUILD.gn
Hunk #1 succeeded at 589 (offset -12 lines).
patching file build/config/sanitizers/sanitizers.gni
Hunk #1 succeeded at 536 (offset 1 line).
patching file build/config/compiler/BUILD.gn
Hunk #1 succeeded at 623 (offset -2 lines).
applying patch /nix/store/pkw8qancyl84l1pr2mr0iyacg2ga776z-gn_inputs_fix.patch
patching file build/toolchain/gcc_toolchain.gni
Hunk #1 succeeded at 756 (offset 44 lines).
Hunk #2 succeeded at 788 (offset 44 lines).
Hunk #3 succeeded at 809 (offset 44 lines).
Hunk #4 succeeded at 831 (offset 44 lines).
Hunk #5 succeeded at 855 (offset 44 lines).
Hunk #6 succeeded at 877 (offset 44 lines).
patching file build/toolchain/apple/toolchain.gni
Hunk #1 succeeded at 343 (offset 18 lines).
Hunk #2 succeeded at 376 (offset 18 lines).
Hunk #3 succeeded at 408 (offset 18 lines).
Hunk #4 succeeded at 442 (offset 18 lines).
Hunk #5 succeeded at 478 (offset 18 lines).
Hunk #6 succeeded at 512 (offset 18 lines).
applying patch /nix/store/spyvay9fl5m1b650p80y2bqhw0y0c6wx-c_additional_outputs.patch
patching file build/config/compiler/BUILD.gn
Hunk #1 succeeded at 2818 (offset -9 lines).
'third_party/rust-toolchain' -> '/nix/store/zwx5r9iq1g4vs1slr3cklc9ywar71xhm-rusty-v8-rust-toolchain'
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/rusty-v8-150.4.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.guess
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release --features=simdutf
warning: /build/source/Cargo.toml: file `/build/source/build.rs` found to be present in multiple build targets:
  * `integration-test` target `build`
  * `build-script` target `build-script-build`
   Compiling proc-macro2 v1.0.101
   Compiling unicode-ident v1.0.18
   Compiling quote v1.0.45
   Compiling stable_deref_trait v1.2.0
   Compiling serde_core v1.0.228
   Compiling libm v0.2.15
   Compiling litemap v0.8.0
   Compiling writeable v0.6.2
   Compiling glob v0.3.3
   Compiling cfg-if v1.0.3
   Compiling libc v0.2.175
   Compiling prettyplease v0.2.37
   Compiling icu_locale_data v2.2.0
   Compiling serde v1.0.228
   Compiling memchr v2.7.5
   Compiling regex-syntax v0.8.6
   Compiling rustix v0.38.44
   Compiling autocfg v1.5.0
   Compiling crc32fast v1.5.0
   Compiling either v1.15.0
   Compiling utf8_iter v1.0.4
   Compiling minimal-lexical v0.2.1
   Compiling bitflags v2.9.3
   Compiling icu_calendar_data v2.2.0
   Compiling libloading v0.8.8
   Compiling linux-raw-sys v0.4.15
   Compiling bindgen v0.72.0
   Compiling strck v1.0.0
   Compiling itertools v0.13.0
   Compiling home v0.5.11
   Compiling log v0.4.27
   Compiling smallvec v1.15.1
   Compiling adler2 v2.0.1
   Compiling shlex v1.3.0
   Compiling rustc-hash v2.1.1
   Compiling paste v1.0.15
   Compiling miniz_oxide v0.8.9
   Compiling ixdtf v0.6.4
   Compiling diplomat-runtime v0.15.1
   Compiling clang-sys v1.8.1
   Compiling num-traits v0.2.19
   Compiling gzip-header v1.0.0
   Compiling nom v7.1.3
   Compiling fslock v0.2.1
   Compiling syn v2.0.106
   Compiling regex-automata v0.4.10
   Compiling core_maths v0.1.1
   Compiling which v6.0.3
   Compiling cexpr v0.6.0
   Compiling regex v1.11.2
   Compiling synstructure v0.13.2
   Compiling zerofrom-derive v0.1.6
   Compiling yoke-derive v0.8.2
   Compiling zerovec-derive v0.11.3
   Compiling displaydoc v0.2.5
   Compiling serde_derive v1.0.228
   Compiling zerotrie v0.2.4
   Compiling calendrical_calculations v0.2.4
   Compiling zerofrom v0.1.6
   Compiling yoke v0.8.2
   Compiling zerovec v0.11.6
   Compiling tinystr v0.8.3
   Compiling potential_utf v0.1.3
   Compiling resb v0.1.2
   Compiling icu_collections v2.2.0
   Compiling icu_locale_core v2.2.0
   Compiling diplomat_core v0.15.0
   Compiling icu_provider v2.2.0
   Compiling zoneinfo64 v0.3.0
   Compiling v8 v150.4.0 (/build/source)
   Compiling icu_locale v2.2.0
   Compiling timezone_provider v0.2.3
   Compiling diplomat v0.15.0
warning: unused variable: `arch`
   --> build.rs:611:26
    |
611 | fn maybe_install_sysroot(arch: &str) {
    |                          ^^^^ help: if this is intentional, prefix it with an underscore: `_arch`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: function `download_rust_toolchain` is never used
   --> build.rs:647:4
    |
647 | fn download_rust_toolchain() {
    |    ^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

   Compiling icu_calendar v2.2.1
   Compiling temporal_rs v0.2.3
warning: `v8` (build script) generated 2 warnings
warning: v8@150.4.0: Not using sccache or ccache
error: failed to run custom build command for `v8 v150.4.0 (/build/source)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/v8-7e42b35caf09e035/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=.gn
  cargo:rerun-if-changed=BUILD.gn
  cargo:rerun-if-changed=src/binding.cc
  cargo:rerun-if-env-changed=CCACHE
  cargo:rerun-if-env-changed=CLANG_BASE_PATH
  cargo:rerun-if-env-changed=CXXSTDLIB
  cargo:rerun-if-env-changed=DENO_TRYBUILD
  cargo:rerun-if-env-changed=DOCS_RS
  cargo:rerun-if-env-changed=GN
  cargo:rerun-if-env-changed=GN_ARGS
  cargo:rerun-if-env-changed=HOST
  cargo:rerun-if-env-changed=NINJA
  cargo:rerun-if-env-changed=OUT_DIR
  cargo:rerun-if-env-changed=RUSTY_V8_ARCHIVE
  cargo:rerun-if-env-changed=RUSTY_V8_MIRROR
  cargo:rerun-if-env-changed=RUSTY_V8_SRC_BINDING_PATH
  cargo:rerun-if-env-changed=SCCACHE
  cargo:rerun-if-env-changed=V8_FORCE_DEBUG
  cargo:rerun-if-env-changed=V8_FROM_SOURCE
  cargo:rerun-if-env-changed=PYTHON
  cargo:rerun-if-env-changed=DISABLE_CLANG
  cargo:rerun-if-env-changed=EXTRA_GN_ARGS
  cargo:rerun-if-env-changed=PRINT_GN_ARGS
  cargo:rerun-if-env-changed=CARGO_ENCODED_RUSTFLAGS
  cargo:rustc-link-lib=static=rusty_v8
  lockfile: "/build/source/target/x86_64-unknown-linux-gnu/release/build/v8.fslock"
  clang_base_path (system): /nix/store/n2y1wcmwxks0x5kg9wh08cxp616ys1ws-rusty-v8-llvm-toolchain
  cargo:warning=Not using sccache or ccache
  The current directory is /build/source
  gn gen --root=/build/source /build/source/target/x86_64-unknown-linux-gnu/release/gn_out
  ERROR at //build/toolchain/gcc_toolchain.gni:413:13: Assignment had no effect.
              [ get_path_info(rebase_path(ar, ".", root_out_dir), "abspath") ]
              ^--------------------------------------------------------------
  You set the variable "inputs" here and it was unused before it went
  out of scope.

  Via these template invocations:
    clang_toolchain("clang_ppc64")  //build/toolchain/linux/BUILD.gn:11
    gcc_toolchain("clang_ppc64")  //build/toolchain/gcc_toolchain.gni:996
    single_gcc_toolchain("clang_ppc64")  //build/toolchain/gcc_toolchain.gni:961

  See //build/toolchain/gcc_toolchain.gni:961:3: whence it was called.
    single_gcc_toolchain(target_name) {
    ^----------------------------------
  See //build/toolchain/gcc_toolchain.gni:996:3: whence it was called.
    gcc_toolchain(target_name) {
    ^---------------------------
  See //build/toolchain/linux/BUILD.gn:11:1: whence it was called.
  clang_toolchain("clang_ppc64") {
  ^-------------------------------
  See //build/config/BUILDCONFIG.gn:571:5: which caused the file to be included.
      target(_target_type, target_name) {
      ^----------------------------------

  --- stderr

  thread 'main' (1562) panicked at build.rs:1244:3:
  assertion failed: Command::new(gn()).arg(format!("--root={}",
                                                      dirs.root.display())).arg(format!("--script-executable={}",
                                                  python())).arg("gen").arg(&gn_out_dir).arg("--ide=json").arg("--args=".to_owned()
                                  +
                                  &args).stdout(Stdio::inherit()).stderr(Stdio::inherit()).envs(env::vars()).status().expect("Could not run `gn`").success()
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 26.05 (Yarara), 26.05.20261127.2ced669`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/5xagzmc16k91566swbcq7a3a4dra730l-source`

### Notify maintainers

@06kellyjac @Mynacol @ofalvai 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594759
