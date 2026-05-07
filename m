From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rusty-v8 (deno, aarch64-linux)
Date: Thu, 07 May 2026 13:45:16 +0000
Message-ID: <517687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517687
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

build deno

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327870987

### Relevant log output
```console
Running phase: unpackPhase
unpacking source archive /nix/store/4zj3n8jvrcvglpxs5d6l7za7wj9rh0cv-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
applying patch /nix/store/4bi5p1scz06q69spq8fvhsb5jkm9klkx-librusty_v8_no_downloads.patch
patching file build.rs
Hunk #1 succeeded at 253 (offset 2 lines).
Hunk #2 succeeded at 490 (offset 30 lines).
applying patch /nix/store/ph3hvka1di4274djh1bh8ksngb3qp84l-chromium-146-revert-Update-fsanitizer=array-bounds-config.patch
patching file build/config/compiler/BUILD.gn
Hunk #1 succeeded at 1892 (offset 38 lines).
applying patch /nix/store/3d783nd33ilm1jj8dm1rlrw5m2x201vd-librusty_v8_revert_-fno-lifetime-dse.patch
patching file build/config/compiler/BUILD.gn
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/rusty-v8-147.4.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.guess
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 20 --target aarch64-unknown-linux-gnu --offline --profile release --features=simdutf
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
   Compiling libc v0.2.175
   Compiling cfg-if v1.0.3
   Compiling glob v0.3.3
   Compiling prettyplease v0.2.37
   Compiling icu_locale_data v2.2.0
   Compiling serde v1.0.228
   Compiling regex-syntax v0.8.6
   Compiling utf8_iter v1.0.4
   Compiling crc32fast v1.5.0
   Compiling rustix v0.38.44
   Compiling bitflags v2.9.3
   Compiling minimal-lexical v0.2.1
   Compiling icu_calendar_data v2.2.0
   Compiling memchr v2.7.5
   Compiling autocfg v1.5.0
   Compiling either v1.15.0
   Compiling libloading v0.8.8
   Compiling linux-raw-sys v0.4.15
   Compiling bindgen v0.72.0
   Compiling strck v1.0.0
   Compiling log v0.4.27
   Compiling home v0.5.11
   Compiling clang-sys v1.8.1
   Compiling rustc-hash v2.1.1
   Compiling smallvec v1.15.1
   Compiling adler2 v2.0.1
   Compiling shlex v1.3.0
   Compiling itertools v0.13.0
   Compiling gzip-header v1.0.0
   Compiling ixdtf v0.6.4
   Compiling paste v1.0.15
   Compiling diplomat-runtime v0.15.1
   Compiling miniz_oxide v0.8.9
   Compiling nom v7.1.3
   Compiling num-traits v0.2.19
   Compiling syn v2.0.106
   Compiling fslock v0.2.1
   Compiling regex-automata v0.4.10
   Compiling core_maths v0.1.1
   Compiling cexpr v0.6.0
   Compiling which v6.0.3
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
   Compiling potential_utf v0.1.3
   Compiling tinystr v0.8.3
   Compiling resb v0.1.2
   Compiling icu_collections v2.2.0
   Compiling icu_locale_core v2.2.0
   Compiling diplomat_core v0.15.0
   Compiling icu_provider v2.2.0
   Compiling zoneinfo64 v0.3.0
   Compiling timezone_provider v0.2.3
   Compiling icu_locale v2.2.0
   Compiling v8 v147.4.0 (/build/source)
   Compiling diplomat v0.15.0
warning: unused variable: `arch`
   --> build.rs:492:26
    |
492 | fn maybe_install_sysroot(arch: &str) {
    |                          ^^^^ help: if this is intentional, prefix it with an underscore: `_arch`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: function `download_rust_toolchain` is never used
   --> build.rs:528:4
    |
528 | fn download_rust_toolchain() {
    |    ^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

   Compiling icu_calendar v2.2.1
warning: `v8` (build script) generated 2 warnings
   Compiling temporal_rs v0.2.3
   Compiling temporal_capi v0.2.3
warning: v8@147.4.0: Not using sccache or ccache
    Finished `release` profile [optimized] target(s) in 25m 20s
Finished cargoBuildHook
buildPhase completed in 25 minutes 21 seconds
Running phase: checkPhase
Executing cargoCheckHook
cargoCheckHook flags: -j 20 --profile release --features=simdutf --target aarch64-unknown-linux-gnu --offline -- --skip=ui --skip=scope
warning: /build/source/Cargo.toml: file `/build/source/build.rs` found to be present in multiple build targets:
  * `integration-test` target `build`
  * `build-script` target `build-script-build`
   Compiling serde_core v1.0.228
   Compiling serde v1.0.228
   Compiling proc-macro2 v1.0.101
   Compiling memchr v2.7.5
   Compiling unicode-ident v1.0.18
   Compiling quote v1.0.45
   Compiling cfg-if v1.0.3
   Compiling libc v0.2.175
   Compiling bitflags v2.9.3
   Compiling clang-sys v1.8.1
   Compiling prettyplease v0.2.37
   Compiling either v1.15.0
   Compiling minimal-lexical v0.2.1
   Compiling winnow v0.7.13
   Compiling glob v0.3.3
   Compiling regex-syntax v0.8.6
   Compiling serde_json v1.0.143
   Compiling target-triple v0.1.4
warning: unused variable: `arch`
   --> build.rs:492:26
    |
492 | fn maybe_install_sysroot(arch: &str) {
    |                          ^^^^ help: if this is intentional, prefix it with an underscore: `_arch`
    |
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: function `download_rust_toolchain` is never used
   --> build.rs:528:4
    |
528 | fn download_rust_toolchain() {
    |    ^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: `#[warn(dead_code)]` (part of `#[warn(unused)]`) on by default

warning: `v8` (build script) generated 2 warnings
   Compiling crc32fast v1.5.0
   Compiling rustix v0.38.44
   Compiling itoa v1.0.15
   Compiling libloading v0.8.8
   Compiling rustversion v1.0.22
   Compiling toml_writer v1.0.2
   Compiling linux-raw-sys v0.4.15
   Compiling ryu v1.0.20
warning: v8@147.4.0: Not using sccache or ccache
   Compiling bindgen v0.72.0
   Compiling itertools v0.13.0
   Compiling rustc-hash v2.1.1
   Compiling shlex v1.3.0
   Compiling log v0.4.27
   Compiling home v0.5.11
   Compiling adler2 v2.0.1
   Compiling termcolor v1.4.1
   Compiling gzip-header v1.0.0
   Compiling bytes v1.10.1
   Compiling align-data v0.1.0
   Compiling miniz_oxide v0.8.9
   Compiling nom v7.1.3
   Compiling fslock v0.2.1
   Compiling syn v2.0.106
   Compiling regex-automata v0.4.10
   Compiling toml_parser v1.0.2
   Compiling cexpr v0.6.0
   Compiling which v6.0.3
   Compiling resb v0.1.2
   Compiling regex v1.11.2
   Compiling zoneinfo64 v0.3.0
   Compiling toml_datetime v0.7.0
   Compiling serde_spanned v1.0.0
   Compiling toml v0.9.5
   Compiling timezone_provider v0.2.3
   Compiling temporal_rs v0.2.3
   Compiling trybuild v1.0.110
   Compiling temporal_capi v0.2.3
   Compiling v8 v147.4.0 (/build/source)
warning: `v8` (test "build") generated 2 warnings (2 duplicates)
    Finished `release` profile [optimized] target(s) in 41.99s
     Running unittests src/lib.rs (target/aarch64-unknown-linux-gnu/release/deps/v8-80bccad484e244fd)

running 12 tests
test array_buffer::test_rust_allocator ... ok
test V8::test_sandbox_use::test_sandbox_off ... ok
test inspector::string_view_display ... ok
test property_attribute::test_attr ... ok
test isolate_create_params::create_param_defaults ... ok
test inspector::tests::test_channel ... ok
test support::tests::shared_ptr_and_shared_ref ... ok
test property_handler_flags::test_attr ... ok
test property_filter::test_attr ... ok
test array_buffer::test_default_allocator ... ok
test support::tests::shared_ptr_use_count_assertion_failed - should panic ... ok
test support::tests::shared_ref_use_count_assertion_failed - should panic ... ok

test result: ok. 12 passed; 0 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.00s

     Running build.rs (target/aarch64-unknown-linux-gnu/release/deps/build-d986288ccfc27095)

running 1 test
test test::test_parse_ninja_graph ... ok

test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/slots.rs (target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7)

running 9 tests
test slots_general_1 ... ok
test slots_auto_boxing ... ok
test slots_general_2 ... ok
test dropped_context_slots_on_kept_context ... ok
test context_slots ... ok


#
# Fatal error in , line 0
# Check failed: IsFreeSpaceOrFiller(filler).
#
#
#
#FailureMessage Object: 0xfffff7cdd8f0<unknown>:0: Uncaught foo
<unknown>:0: Uncaught bar
test dropped_context_slots ... ok
test slots_layer1 ... ok
test slots_layer2 ... ok

==== C stack trace ===============================

    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0xc7f2dc) [0xaaaaab71f2dc]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x152a6c) [0xaaaaaabf2a6c]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0xc76a38) [0xaaaaab716a38]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x3483e8) [0xaaaaaade83e8]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x348494) [0xaaaaaade8494]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x346c18) [0xaaaaaade6c18]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x63fee0) [0xaaaaab0dfee0]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x14c82c) [0xaaaaaabec82c]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x1b56308) [0xaaaaac5f6308]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x1b55810) [0xaaaaac5f5810]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x1b5ae00) [0xaaaaac5fae00]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x1b646fc) [0xaaaaac6046fc]
    /build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7(+0x1b918e8) [0xaaaaac6318e8]
    /nix/store/m8ckqvgrqjipr958qckyvgcgjvfvjz94-glibc-2.42-61/lib/libc.so.6(+0x93380) [0xfffff7d73380]
    /nix/store/m8ckqvgrqjipr958qckyvgcgjvfvjz94-glibc-2.42-61/lib/libc.so.6(+0x102c1c) [0xfffff7de2c1c]
error: test failed, to rerun pass `--test slots`

Caused by:
  process didn't exit successfully: `/build/source/target/aarch64-unknown-linux-gnu/release/deps/slots-7f0e0d41f9b37db7 --skip=ui --skip=scope` (signal: 5, SIGTRAP: trace/breakpoint trap)
```
### Additional context

I can't actually finish the build - my machine doesn't have enough memory
the logs above are from hydra

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.19.14, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/3ncxwa4d7srv7xr3mni45acdzg55ssbk-source`

### Notify maintainers

@06kellyjac @ofalvai @Mynacol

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
GitHub: https://github.com/NixOS/nixpkgs/issues/517687
