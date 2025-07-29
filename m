From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openobserve
Date: Tue, 29 Jul 2025 04:58:04 +0000
Message-ID: <429262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429262
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix shell 'github:nixos/nixpkgs/nixos-unstable#openobserve'

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303597623

### Relevant log output

```console
> note: we would appreciate a report at https://github.com/rust-lang/rust
       > help: you can increase rustc's stack size by setting RUST_MIN_STACK=16777216
       > error: could not compile `datafusion` (lib)
       >
       > Caused by:
       >   process didn't exit successfully: `rustc --crate-name datafusion --edition=2021 /build/openobserve-0.14.7-vendor/datafusion-45.0.0/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --deny=unused_qualifications --warn=unexpected_cfgs '--warn=clippy::large_futures' --check-cfg 'cfg(tarpaulin)' --cfg 'feature="async-compression"' --cfg 'feature="bzip2"' --cfg 'feature="compression"' --cfg 'feature="crypto_expressions"' --cfg 'feature="datafusion-functions-nested"' --cfg 'feature="datetime_expressions"' --cfg 'feature="default"' --cfg 'feature="encoding_expressions"' --cfg 'feature="flate2"' --cfg 'feature="nested_expressions"' --cfg 'feature="parquet"' --cfg 'feature="recursive_protection"' --cfg 'feature="regex_expressions"' --cfg 'feature="string_expressions"' --cfg 'feature="tokio-util"' --cfg 'feature="unicode_expressions"' --cfg 'feature="xz2"' --cfg 'feature="zstd"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("apache-avro", "array_expressions", "async-compression", "avro", "backtrace", "bzip2", "compression", "crypto_expressions", "datafusion-functions-nested", "datetime_expressions", "default", "encoding_expressions", "extended_tests", "flate2", "force_hash_collisions", "math_expressions", "nested_expressions", "num-traits", "parquet", "pyarrow", "recursive_protection", "regex_expressions", "serde", "string_expressions", "tokio-util", "unicode_expressions", "xz2", "zstd"))' -C metadata=79827a415072605d -C extra-filename=-8166f5d5b7039496 --out-dir /build/source/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/67x7pknz0qa2j16x02idf0x98lpcspah-gcc-wrapper-14.3.0/bin/cc -L dependency=/build/source/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern arrow=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libarrow-75efae3cc6495094.rmeta --extern arrow_array=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libarrow_array-248916d2794aacd0.rmeta --extern arrow_ipc=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libarrow_ipc-6f843ac30caa5dca.rmeta --extern arrow_schema=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libarrow_schema-034651ecca34dfa4.rmeta --extern async_compression=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libasync_compression-24028c68b1d454b1.rmeta --extern async_trait=/build/source/target/release/deps/libasync_trait-5d616c41fae7127f.so --extern bytes=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbytes-8e5b2b779291de4c.rmeta --extern bzip2=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libbzip2-5105610f0ddbf665.rmeta --extern chrono=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libchrono-08c80718422b03be.rmeta --extern datafusion_catalog=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_catalog-a40b838c3e8260b4.rmeta --extern datafusion_common=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_common-512aedfb124dd8a4.rmeta --extern datafusion_common_runtime=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_common_runtime-b0cace13bc7f0f66.rmeta --extern datafusion_execution=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_execution-e583c6805a861d37.rmeta --extern datafusion_expr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_expr-d25d97a156fed4ac.rmeta --extern datafusion_functions=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_functions-6710f2911bf43a5d.rmeta --extern datafusion_functions_aggregate=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_functions_aggregate-80ad43a047f54402.rmeta --extern datafusion_functions_nested=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_functions_nested-b241b67c767db5d7.rmeta --extern datafusion_functions_table=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_functions_table-0266c1e1aaf93eb5.rmeta --extern datafusion_functions_window=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_functions_window-61dee2b02e53ee57.rmeta --extern datafusion_optimizer=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_optimizer-2135acbeb2078950.rmeta --extern datafusion_physical_expr=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_physical_expr-4d88815204f40ff7.rmeta --extern datafusion_physical_expr_common=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_physical_expr_common-d22425ebbef1868d.rmeta --extern datafusion_physical_optimizer=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_physical_optimizer-fda2725f33694d66.rmeta --extern datafusion_physical_plan=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_physical_plan-a4103e9c33b46371.rmeta --extern datafusion_sql=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libdatafusion_sql-152c756dbb16ced5.rmeta --extern flate2=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libflate2-0f7b738976d585b6.rmeta --extern futures=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libfutures-e94107b6930ff0c5.rmeta --extern glob=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libglob-1dd332a8e0da281a.rmeta --extern itertools=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libitertools-d9ded67aa2a341b9.rmeta --extern log=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liblog-13d74bf6e7e5fbb0.rmeta --extern object_store=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libobject_store-311ccca7b23aa914.rmeta --extern parking_lot=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparking_lot-2c1165069659847e.rmeta --extern parquet=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libparquet-63ef607348f0c92d.rmeta --extern rand=/build/source/target/x86_64-unknown-linux-gnu/release/deps/librand-ee5ec1e7ccc6d0f5.rmeta --extern regex=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libregex-d6f3c563173da882.rmeta --extern sqlparser=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libsqlparser-e674f1466032e3b4.rmeta --extern tempfile=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtempfile-cb401124b902fcdb.rmeta --extern tokio=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtokio-d5cad560548a9252.rmeta --extern tokio_util=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libtokio_util-c76e00831ac062b6.rmeta --extern url=/build/source/target/x86_64-unknown-linux-gnu/release/deps/liburl-d3e8b067b84f8f40.rmeta --extern uuid=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libuuid-5a074364a51104e7.rmeta --extern xz2=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libxz2-b546fb224e7e354e.rmeta --extern zstd=/build/source/target/x86_64-unknown-linux-gnu/release/deps/libzstd-deb24bf9caef185f.rmeta --cap-lints allow -Cforce-frame-pointers=yes -C target-feature=+aes,+sse2,+ssse3,+sse4.1,+sse4.2 -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/lzma-sys-314fa0de124116e6/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-b4a631923fedbf2e/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/psm-7bcf1abb40e16be3/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-f1a3fd3c5d82631b/out -L native=/build/source/target/x86_64-unknown-linux-gnu/release/build/blake3-f1a3fd3c5d82631b/out -L native=/nix/store/s77wpgad8w4yydm9qzb6prm7g8fg23z3-zstd-1.5.7/lib -L native=/nix/store/d30jzadpdsxdk7jwp7h3znrfr5gpf816-bzip2-1.0.8/lib -L native=/nix/store/97jdzvwjgwy2g4xcijimadl0vpj6laqh-zlib-1.3.1/lib` (signal: 11, SIGSEGV: invalid memory reference)
       > warning: build failed, waiting for other jobs to finish...
       > warning: `config` (lib) generated 2 warnings
       For full logs, run:
         nix log /nix/store/7lwhf607zd1fszbi6faabxkpg6y6x8hr-openobserve-0.14.7.drv
error: 1 dependencies of derivation '/nix/store/8mry3qqbak6yi8agka93xw68znm7jw87-unit-openobserve.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zmrwwyw3bhsv5awhqkyaypyalhi1ri5x-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sxrxd8pdy4mfh1wjw9sdchjj9ki4r0yr-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ascis65pncsdp81xjsx6s3rkxinznzpm-nixos-system-servers2-25.05.20250724.3ff0e34.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b64cb7i23i5fkvjq33b12yaih3mgy2p6-activatable-nixos-system-servers2-25.05.20250724.3ff0e34.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2hw6yjhjscy60jhwjingnyz5i8w22802-deploy-rs-check-activate.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1ahgkzgaylz1hv6jikasinq9jcz57nv7-deploy.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qyp5d6cr6b8b7in09cy4ak82xj39rdn6-deploy.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yj0lpcjxvkvca4rdfiy7pkw78qmvbns5-nix-shell-env.drv' failed to build
direnv: nix-direnv: Evaluating current devShell failed. Falling back to previous environment!
direnv: export +AR +AS +CC +CONFIG_SHELL +CXX +HOST_PATH +IN_NIX_SHELL +LD +NIX_BINTOOLS +NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu +NIX_BUILD_CORES +NIX_CC +NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu +NIX_CFLAGS_COMPILE +NIX_DIRENV_DID_FALLBACK +NIX_ENFORCE_NO_NATIVE +NIX_HARDENING_ENABLE +NIX_LDFLAGS +NIX_STORE +NM +OBJCOPY +OBJDUMP +RANLIB +READELF +SIZE +SOURCE_DATE_EPOCH +STRINGS +STRIP +__structuredAttrs +buildInputs +buildPhase +builder +cmakeFlags +configureFlags +depsBuildBuild +depsBuildBuildPropagated +depsBuildTarget +depsBuildTargetPropagated +depsHostHost +depsHostHostPropagated +depsTargetTarget +depsTargetTargetPropagated +doCheck +doInstallCheck +dontAddDisableDepTrack +mesonFlags +name +nativeBuildInputs +out +outputs +patches +phases +preferLocalBuild +propagatedBuildInputs +propagatedNativeBuildInputs +shell +shellHook +stdenv +strictDeps +system ~PATH ~XDG_DATA_DIRS
```

### Additional context

The log on my box is different to hydra, but I think it is the same root cause (rustc's stack overflow)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.99, NixOS, 25.05 (Warbler), 25.05.20250724.3ff0e34`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/hxbzqr7lw1wfjj9havkpjp65031iq10p-source`

### Notify maintainers

@happysalada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/429262
