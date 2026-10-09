From: "ambiso" <ambiso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greptimedb: init at 1.1.4
Date: Fri, 09 Oct 2026 21:02:37 +0000
Message-ID: <557956.c6089205377@nixpkgs.nixlore.dev>
In-Reply-To: <557956@nixpkgs.nixlore.dev>
References: <557956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557956#issuecomment-6089205377
X-GitHub-Login: ambiso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs some cross-compile fixes.
```
nix build github:NixOS/nixpkgs/nixos-unstable#pkgsCross.aarch64-multiplatform.greptimedb
error: Cannot build '/nix/store/s96hqzkxhqzbnhsiy3jqx94mw6hiwizx-greptimedb-aarch64-unknown-linux-gnu-1.1.4.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/hmmnacmx8knw4np3n6r3iv82j8c2sxm8-greptimedb-aarch64-unknown-linux-gnu-1.1.4
       Last 25 log lines:
       >   CC_KNOWN_WRAPPER_CUSTOM = None
       >   RUSTC_WRAPPER = None
       >   cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
       >   cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
       >   CRATE_CC_NO_DEFAULTS = None
       >   DEBUG = Some(false)
       >   CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
       >   cargo:rerun-if-env-changed=CFLAGS
       >   CFLAGS = None
       >   cargo:rerun-if-env-changed=HOST_CFLAGS
       >   HOST_CFLAGS = None
       >   cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
       >   CFLAGS_x86_64_unknown_linux_gnu = None
       >   cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
       >   CFLAGS_x86_64-unknown-linux-gnu = None
       >   CARGO_ENCODED_RUSTFLAGS = Some()
       >
       >   --- stderr
       >
       >   thread 'main' (13061) panicked at /build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/builder/cc_builder.rs:748:9:
       >   COMPILER: aarch64-unknown-linux-gnu-gccARGS: ["-O0", "-ffunction-sections", "-fdata-sections", "-fPIC", "-m64", "-Wall", "-Wextra", "/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/memcmp_invalid_stripped_check.c", "-Wno-unused-parameter", "-o", "/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/memcmp_invalid_stripped_check"]EXECUTED: trueERROR: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
       >   OUTPUT: Failed to compile memcmp_invalid_stripped_check
       >
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/s96hqzkxhqzbnhsiy3jqx94mw6hiwizx-greptimedb-aarch64-unknown-linux-gnu-1.1.4.drv
```
Full logs
```
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/n0y6sf8kxxwg3312zvcsnmqh6cffy67p-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/greptimedb-1.1.4-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target aarch64-unknown-linux-gnu --offline --profile release --package cmd
[1m[92m   Compiling[0m quote v1.0.44
[1m[92m   Compiling[0m proc-macro2 v1.0.105
[1m[92m   Compiling[0m unicode-ident v1.0.22
[1m[92m   Compiling[0m serde_core v1.0.228
[1m[92m   Compiling[0m serde v1.0.228
[1m[92m   Compiling[0m libc v0.2.186
[1m[92m   Compiling[0m cfg-if v1.0.1
[1m[92m   Compiling[0m autocfg v1.5.0
[1m[92m   Compiling[0m version_check v0.9.5
[1m[92m   Compiling[0m memchr v2.8.0
[1m[92m   Compiling[0m libm v0.2.15
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m allocator-api2 v0.2.21
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m once_cell v1.21.3
[1m[92m   Compiling[0m foldhash v0.2.0
[1m[92m   Compiling[0m itoa v1.0.15
[1m[92m   Compiling[0m zerocopy v0.8.26
[1m[92m   Compiling[0m log v0.4.29
[1m[92m   Compiling[0m pin-project-lite v0.2.16
[1m[92m   Compiling[0m zmij v1.0.12
[1m[92m   Compiling[0m getrandom v0.3.4
[1m[92m   Compiling[0m pkg-config v0.3.32
[1m[92m   Compiling[0m adler2 v2.0.1
[1m[92m   Compiling[0m simd-adler32 v0.3.7
[1m[92m   Compiling[0m futures-core v0.3.31
[1m[92m   Compiling[0m object v0.36.7
[1m[92m   Compiling[0m gimli v0.31.1
[1m[92m   Compiling[0m miniz_oxide v0.8.9
[1m[92m   Compiling[0m rustc-demangle v0.1.25
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m parking_lot_core v0.9.11
[1m[92m   Compiling[0m fixedbitset v0.4.2
[1m[92m   Compiling[0m serde_json v1.0.149
[1m[92m   Compiling[0m futures-io v0.3.31
[1m[92m   Compiling[0m futures-sink v0.3.31
[1m[92m   Compiling[0m hashbrown v0.16.1
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m slab v0.4.12
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m lock_api v0.4.13
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m futures-channel v0.3.31
[1m[92m   Compiling[0m futures-task v0.3.31
[1m[92m   Compiling[0m subtle v2.6.1
[1m[92m   Compiling[0m typenum v1.20.1
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m tracing-core v0.1.34
[1m[92m   Compiling[0m spin v0.9.8
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m anyhow v1.0.102
[1m[92m   Compiling[0m crunchy v0.2.4
[1m[92m   Compiling[0m indexmap v2.13.0
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m rustversion v1.0.21
[1m[92m   Compiling[0m zstd-safe v7.2.4
[1m[92m   Compiling[0m stable_deref_trait v1.2.0
[1m[92m   Compiling[0m tiny-keccak v2.0.2
[1m[92m   Compiling[0m thiserror v2.0.17
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m syn v2.0.117
[1m[92m   Compiling[0m ryu v1.0.20
[1m[92m   Compiling[0m crc32fast v1.4.2
[1m[92m   Compiling[0m ahash v0.8.12
[1m[92m   Compiling[0m icu_normalizer_data v2.0.0
[1m[92m   Compiling[0m icu_properties_data v2.0.1
[1m[92m   Compiling[0m form_urlencoded v1.2.2
[1m[92m   Compiling[0m lazy_static v1.5.0
[1m[92m   Compiling[0m zlib-rs v0.6.2
[1m[92m   Compiling[0m const-oid v0.9.6
[1m[92m   Compiling[0m iana-time-zone v0.1.63
[1m[92m   Compiling[0m jobserver v0.1.33
[1m[92m   Compiling[0m getrandom v0.2.16
[1m[92m   Compiling[0m fastrand v2.3.0
[1m[92m   Compiling[0m thread-id v4.2.2
[1m[92m   Compiling[0m mio v1.2.1
[1m[92m   Compiling[0m cc v1.2.27
[1m[92m   Compiling[0m petgraph v0.6.5
[1m[92m   Compiling[0m socket2 v0.6.4
[1m[92m   Compiling[0m signal-hook-registry v1.4.5
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m const-random-macro v0.1.16
[1m[92m   Compiling[0m addr2line v0.24.2
[1m[92m   Compiling[0m rand_core v0.9.3
[1m[92m   Compiling[0m cpufeatures v0.2.17
[1m[92m   Compiling[0m writeable v0.6.1
[1m[92m   Compiling[0m regex-syntax v0.8.10
[1m[92m   Compiling[0m litemap v0.8.0
[1m[92m   Compiling[0m aho-corasick v1.1.3
[1m[92m   Compiling[0m dunce v1.0.5
[1m[92m   Compiling[0m num-integer v0.1.46
[1m[92m   Compiling[0m fs_extra v1.3.0
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m const-random v0.1.18
[1m[92m   Compiling[0m getrandom v0.4.1
[1m[92m   Compiling[0m alloc-no-stdlib v2.0.4
[1m[92m   Compiling[0m rand_core v0.10.0
[1m[92m   Compiling[0m num-complex v0.4.6
[1m[92m   Compiling[0m siphasher v1.0.1
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m bytes v1.11.1
[1m[92m   Compiling[0m alloc-stdlib v0.2.2
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m hex v0.4.3
[1m[92m   Compiling[0m num-bigint v0.4.6
[1m[92m   Compiling[0m aws-lc-rs v1.17.0
[1m[92m   Compiling[0m brotli-decompressor v5.0.0
[1m[92m   Compiling[0m rustix v1.0.7
[1m[92m   Compiling[0m semver v1.0.27
[1m[92m   Compiling[0m uncased v0.9.10
[1m[92m   Compiling[0m untrusted v0.7.1
[1m[92m   Compiling[0m rustls v0.23.28
[1m[92m   Compiling[0m atomic-waker v1.1.2
[1m[92m   Compiling[0m httpdate v1.0.3
[1m[92m   Compiling[0m tower-service v0.3.3
[1m[92m   Compiling[0m cmake v0.1.54
[1m[92m   Compiling[0m bitflags v2.12.1
[1m[92m   Compiling[0m backtrace v0.3.75
[1m[92m   Compiling[0m unicase v2.8.1
[1m[92m   Compiling[0m try-lock v0.2.5
[1m[92m   Compiling[0m sync_wrapper v1.0.2
[1m[92m   Compiling[0m rustc_version v0.4.1
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m phf_shared v0.12.1
[1m[92m   Compiling[0m static_assertions v1.1.0
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m ipnet v2.11.0
[1m[92m   Compiling[0m tower-layer v0.3.3
[1m[92m   Compiling[0m hdrhistogram v7.5.4
[1m[92m   Compiling[0m parse-zoneinfo v0.4.1
[1m[92m   Compiling[0m num-iter v0.1.45
[1m[92m   Compiling[0m libbz2-rs-sys v0.2.1
[1m[92m   Compiling[0m brotli v8.0.1
[1m[92m   Compiling[0m regex-automata v0.4.13
[1m[92m   Compiling[0m phf_generator v0.12.1
[1m[92m   Compiling[0m openssl-probe v0.1.6
[1m[92m   Compiling[0m lexical-util v1.0.6
[1m[92m   Compiling[0m hashbrown v0.17.1
[1m[92m   Compiling[0m compression-core v0.4.31
[1m[92m   Compiling[0m phf_codegen v0.12.1
[1m[92m   Compiling[0m phf v0.12.1
[1m[92m   Compiling[0m unicode-width v0.2.1
[1m[92m   Compiling[0m atoi v2.0.0
[1m[92m   Compiling[0m bzip2 v0.6.1
[1m[92m   Compiling[0m chrono-tz-build v0.5.0
[1m[92m   Compiling[0m humantime v2.2.0
[1m[92m   Compiling[0m smallvec v1.15.1
[1m[92m   Compiling[0m zstd-sys v2.0.15+zstd.1.5.7
[1m[92m   Compiling[0m libz-sys v1.1.22
[1m[92m   Compiling[0m aws-lc-sys v0.41.0
[1m[92m   Compiling[0m ring v0.17.14
[1m[92m   Compiling[0m liblzma-sys v0.4.4
[1m[92m   Compiling[0m lexical-parse-integer v1.0.5
[1m[92m   Compiling[0m lexical-write-integer v1.0.5
[1m[92m   Compiling[0m paste v1.0.15
[1m[92m   Compiling[0m flatbuffers v25.2.10
[1m[92m   Compiling[0m lexical-parse-float v1.0.5
[1m[92m   Compiling[0m simdutf8 v0.1.5
[1m[92m   Compiling[0m lexical-write-float v1.0.5
[1m[92m   Compiling[0m twox-hash v2.1.1
[1m[92m   Compiling[0m chrono-tz v0.10.4
[1m[92m   Compiling[0m synstructure v0.13.2
[1m[92m   Compiling[0m csv-core v0.1.12
[1m[92m   Compiling[0m strum v0.26.3
[1m[92m   Compiling[0m lz4_flex v0.13.1
[1m[92m   Compiling[0m lexical-core v1.0.5
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m snap v1.1.1
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m arrayvec v0.7.6
[1m[92m   Compiling[0m psm v0.1.26
[1m[92m   Compiling[0m thiserror v1.0.69
[1m[92m   Compiling[0m stacker v0.1.21
[1m[92m   Compiling[0m linux-raw-sys v0.9.4
[1m[92m   Compiling[0m ordered-float v2.10.1
[1m[92m   Compiling[0m integer-encoding v3.0.4
[1m[92m   Compiling[0m mime_guess v2.0.5
[1m[92m   Compiling[0m thrift v0.17.0
[1m[92m   Compiling[0m base64ct v1.8.0
[1m[92m   Compiling[0m seq-macro v0.3.6
[1m[92m   Compiling[0m pem-rfc7468 v0.7.0
[1m[92m   Compiling[0m foldhash v0.1.5
[1m[92m   Compiling[0m regex v1.12.2
[1m[92m   Compiling[0m hashbrown v0.15.4
[1m[92m   Compiling[0m http-range-header v0.4.2
[1m[92m   Compiling[0m heck v0.4.1
[1m[92m   Compiling[0m num-bigint-dig v0.8.6
[1m[92m   Compiling[0m encoding_rs v0.8.35
[1m[92m   Compiling[0m serde_derive v1.0.228
[1m[92m   Compiling[0m zerocopy-derive v0.8.26
[1m[92m   Compiling[0m zeroize_derive v1.4.2
[1m[92m   Compiling[0m tokio-macros v2.7.0
[1m[92m   Compiling[0m tracing-attributes v0.1.28
[1m[92m   Compiling[0m futures-macro v0.3.31
[1m[92m   Compiling[0m zerofrom-derive v0.1.6
[1m[92m   Compiling[0m yoke-derive v0.8.0
[1m[92m   Compiling[0m zerovec-derive v0.11.1
[1m[92m   Compiling[0m displaydoc v0.2.5
[1m[92m   Compiling[0m zeroize v1.8.1
[1m[92m   Compiling[0m thiserror-impl v2.0.17
[1m[92m   Compiling[0m async-trait v0.1.89
[1m[92m   Compiling[0m rustls-pki-types v1.12.0
[1m[92m   Compiling[0m futures-util v0.3.31
[1m[92m   Compiling[0m strum_macros v0.26.4
[1m[92m   Compiling[0m thiserror-impl v1.0.69
[1m[92m   Compiling[0m flate2 v1.1.9
[1m[92m   Compiling[0m tracing v0.1.41
[1m[92m   Compiling[0m rustls-native-certs v0.8.1
[1m[92m   Compiling[0m crypto-common v0.1.6
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m block-padding v0.3.3
[1m[92m   Compiling[0m recursive-proc-macro-impl v0.1.1
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m inout v0.1.4
[1m[92m   Compiling[0m pin-project-internal v1.1.10
[1m[92m   Compiling[0m sqlparser_derive v0.5.0 (https://github.com/GreptimeTeam/sqlparser-rs.git?rev=2aefa08a8d69c96eec2d6d6703598a009bba6e4c#2aefa08a)
[1m[92m   Compiling[0m zerofrom v0.1.6
[1m[92m   Compiling[0m cipher v0.4.4
[1m[92m   Compiling[0m yoke v0.8.0
[1m[92m   Compiling[0m sha2 v0.10.9
[1m[92m   Compiling[0m hmac v0.12.1
[1m[92m   Compiling[0m md-5 v0.10.6
[1m[92m   Compiling[0m recursive v0.1.1
[1m[92m   Compiling[0m zerovec v0.11.2
[1m[92m   Compiling[0m zerotrie v0.2.2
[1m[92m   Compiling[0m der v0.7.10
[1m[92m   Compiling[0m pbkdf2 v0.12.2
[1m[92m   Compiling[0m salsa20 v0.10.2
[1m[92m   Compiling[0m aes v0.8.4
[1m[92m   Compiling[0m signature v2.2.0
[1m[92m   Compiling[0m tempfile v3.23.0
[1m[92m   Compiling[0m tokio v1.52.3
[1m[92m   Compiling[0m multer v3.1.0
[1m[92m   Compiling[0m winnow v0.7.11
[1m[92m   Compiling[0m cbc v0.1.2
[1m[92m   Compiling[0m futures-executor v0.3.31
[1m[92m   Compiling[0m comfy-table v7.1.2
[1m[92m   Compiling[0m futures v0.3.31
[1m[92m   Compiling[0m hybrid-array v0.4.12
[1m[92m   Compiling[0m pin-project v1.1.10
[1m[92m   Compiling[0m spki v0.7.3
[1m[92m   Compiling[0m either v1.15.0
[1m[92m   Compiling[0m chrono v0.4.44
[1m[92m   Compiling[0m ppv-lite86 v0.2.21
[1m[92m   Compiling[0m half v2.7.1
[1m[92m   Compiling[0m itertools v0.14.0
[1m[92m   Compiling[0m rand_chacha v0.9.0
[1m[92m   Compiling[0m serde_urlencoded v0.7.1
[1m[92m   Compiling[0m arrow-schema v58.3.0
[1m[92m   Compiling[0m tinystr v0.8.1
[1m[92m   Compiling[0m parking_lot v0.12.4
[1m[92m   Compiling[0m potential_utf v0.1.2
[1m[92m   Compiling[0m hashbrown v0.14.5
[1m[92m   Compiling[0m rand v0.9.4
[1m[92m   Compiling[0m icu_locale_core v2.0.0
[1m[92m   Compiling[0m csv v1.3.1
[1m[92m   Compiling[0m icu_collections v2.0.0
[1m[92m   Compiling[0m http v1.3.1
[1m[92m   Compiling[0m uuid v1.21.0
[1m[92m   Compiling[0m arrow-buffer v58.3.0
[1m[92m   Compiling[0m prost-derive v0.14.1
[1m[92m   Compiling[0m toml_datetime v0.6.11
[1m[92m   Compiling[0m icu_provider v2.0.0
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m icu_properties v2.0.1
[1m[92m   Compiling[0m icu_normalizer v2.0.0
[1m[92m   Compiling[0m http-body v1.0.1
[1m[92m   Compiling[0m arrow-data v58.3.0
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m sqlparser v0.61.0 (https://github.com/GreptimeTeam/sqlparser-rs.git?rev=2aefa08a8d69c96eec2d6d6703598a009bba6e4c#2aefa08a)
[1m[92m   Compiling[0m http-body-util v0.1.3
[1m[92m   Compiling[0m serde_spanned v0.6.9
[1m[92m   Compiling[0m toml_edit v0.22.27
[1m[92m   Compiling[0m idna_adapter v1.2.1
[1m[92m   Compiling[0m idna v1.1.0
[1m[92m   Compiling[0m axum-core v0.5.2
[1m[92m   Compiling[0m dashmap v6.1.0
[1m[92m   Compiling[0m serde_path_to_error v0.1.17
[1m[92m   Compiling[0m scrypt v0.11.0
[1m[92m   Compiling[0m url v2.5.7
[1m[92m   Compiling[0m matchit v0.8.4
[1m[92m   Compiling[0m cmov v0.5.4
[1m[92m   Compiling[0m datafusion-doc v53.1.0 (https://github.com/GreptimeTeam/datafusion.git?rev=7a84c45104d35408f00bbf880268c47193b73b28#7a84c451)
[1m[92m   Compiling[0m ctutils v0.4.2
[1m[92m   Compiling[0m prost v0.14.1
[1m[92m   Compiling[0m pkcs5 v0.7.1
[1m[92m   Compiling[0m prost-types v0.14.1
[1m[92m   Compiling[0m crypto-common v0.2.2
[1m[92m   Compiling[0m block-buffer v0.12.0
[1m[92m   Compiling[0m const-oid v0.10.2
[1m[92m   Compiling[0m num-rational v0.4.2
[1m[92m   Compiling[0m fixedbitset v0.5.7
[1m[92m   Compiling[0m pkcs8 v0.10.2
[1m[92m   Compiling[0m petgraph v0.8.3
[1m[92m   Compiling[0m pkcs1 v0.7.5
[1m[92m   Compiling[0m digest v0.11.3
[1m[92m   Compiling[0m unicode-segmentation v1.12.0
[1m[92m   Compiling[0m tinyvec_macros v0.1.1
[1m[92m   Compiling[0m datafusion-macros v53.1.0 (https://github.com/GreptimeTeam/datafusion.git?rev=7a84c45104d35408f00bbf880268c47193b73b28#7a84c451)
[1m[92m   Compiling[0m tinyvec v1.9.0
[1m[92m   Compiling[0m num v0.4.3
[1m[92m   Compiling[0m arrow-array v58.3.0
[1m[92m   Compiling[0m blake3 v1.8.2
[1m[92m   Compiling[0m jiff v0.2.28
[1m[92m   Compiling[0m cpufeatures v0.3.0
[1m[92m   Compiling[0m unicode-xid v0.2.6
[1m[92m   Compiling[0m tokio-util v0.7.18
[1m[92m   Compiling[0m object_store v0.13.2
[1m[92m   Compiling[0m rsa v0.9.10
[1m[92m   Compiling[0m arrayref v0.3.9
[1m[92m   Compiling[0m unicode-bidi v0.3.18
[1m[92m   Compiling[0m unicode-properties v0.1.3
[1m[92m   Compiling[0m unicode-normalization v0.1.24
[1m[92m   Compiling[0m h2 v0.4.11
[1m[92m   Compiling[0m tower v0.5.2
[1m[92m   Compiling[0m tokio-stream v0.1.17
[1m[92m   Compiling[0m constant_time_eq v0.3.1
[1m[92m   Compiling[0m sha2 v0.11.0
[1m[92m   Compiling[0m sha1 v0.11.0
[1m[92m   Compiling[0m liblzma v0.4.6
[1m[92m   Compiling[0m hmac v0.13.0
[1m[92m   Compiling[0m prost-derive v0.13.5
[1m[92m   Compiling[0m stringprep v0.1.5
[1m[92m   Compiling[0m blake2 v0.10.6
[1m[92m   Compiling[0m powerfmt v0.2.0
[1m[92m   Compiling[0m deranged v0.5.8
[1m[92m   Compiling[0m snafu-derive v0.8.6
[1m[92m   Compiling[0m libgit2-sys v0.18.3+1.9.2
[1m[92m   Compiling[0m time-core v0.1.8
[1m[92m   Compiling[0m num-conv v0.2.0
[1m[92m   Compiling[0m strum_macros v0.25.3
[1m[92m   Compiling[0m toml v0.8.23
[1m[92m   Compiling[0m crossbeam-channel v0.5.15
[1m[92m   Compiling[0m ident_case v1.0.1
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m fallible-iterator v0.2.0
[1m[92m   Compiling[0m arrow-select v58.3.0
[1m[92m   Compiling[0m arrow-row v58.3.0
[1m[92m   Compiling[0m arrow-arith v58.3.0
[1m[92m   Compiling[0m reqsign-core v3.0.1
[1m[92m   Compiling[0m time v0.3.47
[1m[92m   Compiling[0m prost v0.13.5
[1m[92m   Compiling[0m postgres-protocol v0.6.8
[1m[92m   Compiling[0m cargo-manifest v0.19.1
[1m[92m   Compiling[0m strum_macros v0.27.1
[1m[92m   Compiling[0m snafu v0.8.6
[1m[92m   Compiling[0m syn v1.0.109
[1m[92m   Compiling[0m array-init v2.1.0
[1m[92m   Compiling[0m const_format_proc_macros v0.2.34
[1m[92m   Compiling[0m postgres-types v0.2.9
[1m[92m   Compiling[0m datafusion-common-runtime v53.1.0 (https://github.com/GreptimeTeam/datafusion.git?rev=7a84c45104d35408f00bbf880268c47193b73b28#7a84c451)
[1m[92m   Compiling[0m rustix v0.38.44
[1m[92m   Compiling[0m arrow-ord v58.3.0
[1m[92m   Compiling[0m arrow-string v58.3.0
[1m[92m   Compiling[0m axum v0.8.4
[1m[92m   Compiling[0m md-5 v0.11.0
[1m[92m   Compiling[0m quick-xml v0.39.4
[1m[92m   Compiling[0m mea v0.6.4
[1m[92m   Compiling[0m strum v0.27.1
[1m[92m   Compiling[0m linux-raw-sys v0.4.15
[1m[92m   Compiling[0m hyper v1.6.0
[1m[92m   Compiling[0m protobuf v3.7.2
[1m[92m   Compiling[0m radium v0.7.0
[1m[92m   Compiling[0m arrow-cast v58.3.0
[1m[92m   Compiling[0m procfs v0.17.0
[1m[92m   Compiling[0m protobuf-support v3.7.2
[1m[92m   Compiling[0m opentelemetry v0.30.0
[1m[92m   Compiling[0m hyper-util v0.1.17
[1m[92m   Compiling[0m procfs-core v0.17.0
[1m[92m   Compiling[0m hyper-timeout v0.5.2
[1m[92m   Compiling[0m tap v1.0.1
[1m[92m   Compiling[0m tonic v0.14.2
[1m[92m   Compiling[0m prometheus v0.14.0
[1m[92m   Compiling[0m strum v0.25.0
[1m[92m   Compiling[0m glob v0.3.2
[1m[92m   Compiling[0m wyz v0.5.1
[1m[92m   Compiling[0m arrow-json v58.3.0
[1m[92m   Compiling[0m arrow-csv v58.3.0
[1m[92m   Compiling[0m rust_decimal v1.42.0
[1m[92m   Compiling[0m funty v2.0.0
[1m[92m   Compiling[0m tonic-prost v0.14.2
[1m[92m   Compiling[0m greptime-proto v0.1.0 (https://github.com/GreptimeTeam/greptime-proto.git?rev=5e358318890606a2961e12dcdf9674f6763cec3a#5e358318)
[1m[92m   Compiling[0m opentelemetry_sdk v0.30.0
[1m[92m   Compiling[0m tracing-serde v0.2.0
[1m[92m   Compiling[0m bitvec v1.0.1
[1m[92m   Compiling[0m matchers v0.2.0
[1m[92m   Compiling[0m sharded-slab v0.1.7
[1m[92m   Compiling[0m tracing-log v0.2.0
[1m[92m   Compiling[0m bigdecimal v0.4.8
[1m[92m   Compiling[0m thread_local v1.1.9
[1m[92m   Compiling[0m prettyplease v0.2.37
[1m[92m   Compiling[0m nu-ansi-term v0.50.3
[1m[92m   Compiling[0m anymap2 v0.13.0
[1m[92m   Compiling[0m tracing-subscriber v0.3.20
[1m[92m   Compiling[0m tonic v0.13.1
[1m[92m   Compiling[0m const_format v0.2.34
[1m[92m   Compiling[0m darling_core v0.20.11
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m opentelemetry-proto v0.30.0
[1m[92m   Compiling[0m common-macro v1.1.4 (/build/source/src/common/macro)
[1m[92m   Compiling[0m darling_macro v0.20.11
[1m[92m   Compiling[0m humantime-serde v1.1.1
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m anstyle v1.0.11
[1m[92m   Compiling[0m darling v0.20.11
[1m[92m   Compiling[0m tracing-opentelemetry v0.31.0
[1m[92m   Compiling[0m common-base v1.1.4 (/build/source/src/common/base)
[1m[92m   Compiling[0m tracing-appender v0.2.3
[1m[92m   Compiling[0m opentelemetry-semantic-conventions v0.30.0
[1m[92m   Compiling[0m anstyle-parse v0.2.7
[1m[92m   Compiling[0m dlv-list v0.5.2
[1m[92m   Compiling[0m pem v3.0.5
[1m[92m   Compiling[0m anstyle-query v1.1.3
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.1
[1m[92m   Compiling[0m colorchoice v1.0.4
[1m[92m   Compiling[0m anstream v0.6.19
[1m[92m   Compiling[0m ordered-multimap v0.7.3
[1m[92m   Compiling[0m trim-in-place v0.1.7
[1m[92m   Compiling[0m rust-ini v0.21.1
[1m[92m   Compiling[0m multimap v0.10.1
[1m[92m   Compiling[0m clap_lex v0.7.5
[1m[92m   Compiling[0m bytemuck v1.23.1
[1m[92m   Compiling[0m clap_builder v4.5.40
[1m[92m   Compiling[0m petgraph v0.7.1
[1m[92m   Compiling[0m clap_derive v4.5.40
[1m[92m   Compiling[0m crc32c v0.6.8
[1m[92m   Compiling[0m ucd-trie v0.1.7
[1m[92m   Compiling[0m reqsign-file-read-tokio v3.0.1
[1m[92m   Compiling[0m quick-xml v0.40.1
[1m[92m   Compiling[0m pest v2.8.1
[1m[92m   Compiling[0m proc-macro-error-attr2 v2.0.0
[1m[92m   Compiling[0m pulldown-cmark v0.13.0
[1m[92m   Compiling[0m proc-macro-error2 v2.0.1
[1m[92m   Compiling[0m ordered-float v4.6.0
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m num_cpus v1.17.0
[1m[92m   Compiling[0m ahash v0.7.8
[1m[92m   Compiling[0m fast-float2 v0.2.3
[1m[92m   Compiling[0m reqsign-aws-v4 v3.0.1
[1m[92m   Compiling[0m jsonb v0.4.4
[1m[92m   Compiling[0m reqsign-aliyun-oss v3.1.0
[1m[92m   Compiling[0m reqsign-azure-storage v3.0.1
[1m[92m   Compiling[0m sqlparser_derive v0.1.1
[1m[92m   Compiling[0m pest_meta v2.8.1
[1m[92m   Compiling[0m clap v4.5.40
[1m[92m   Compiling[0m pulldown-cmark-to-cmark v21.1.0
[1m[92m   Compiling[0m backon v1.6.0
[1m[92m   Compiling[0m proc-macro-crate v3.3.0
[1m[92m   Compiling[0m xattr v1.5.1
[1m[92m   Compiling[0m enum_dispatch v0.3.13
[1m[92m   Compiling[0m link-section v0.18.1
[1m[92m   Compiling[0m reqsign-google v3.0.1
[1m[92m   Compiling[0m pest_generator v2.8.1
[1m[92m   Compiling[0m linktime-proc-macro v0.2.0
[1m[92m   Compiling[0m prost-build v0.14.1
[1m[92m   Compiling[0m derive_builder_core v0.20.2
[1m[92m   Compiling[0m clocksource v0.8.1
[1m[92m   Compiling[0m filetime v0.2.25
[1m[92m   Compiling[0m ratelimit v0.10.0
[1m[92m   Compiling[0m hashbrown v0.12.3
[1m[92m   Compiling[0m ctor v1.0.7
[1m[92m   Compiling[0m lz4-sys v1.11.1+lz4-1.10.0
[1m[92m   Compiling[0m toml_write v0.1.2
[1m[92m   Compiling[0m dlv-list v0.3.0
[1m[92m   Compiling[0m pest_derive v2.8.1
[1m[92m   Compiling[0m derive_builder_macro v0.20.2
[1m[92m   Compiling[0m inotify-sys v0.1.5
[1m[92m   Compiling[0m linked-hash-map v0.5.6
[1m[92m   Compiling[0m arc-swap v1.7.1
[1m[92m   Compiling[0m derive_builder v0.20.2
[1m[92m   Compiling[0m base64 v0.13.1
[1m[92m   Compiling[0m json5 v0.4.1
[1m[92m   Compiling[0m ordered-multimap v0.4.3
[1m[92m   Compiling[0m yaml-rust v0.4.5
[1m[92m   Compiling[0m inotify v0.11.0
[1m[92m   Compiling[0m ron v0.7.1
[1m[92m   Compiling[0m rust-ini v0.18.0
[1m[92m   Compiling[0m toml v0.5.11
[1m[92m   Compiling[0m notify-types v2.0.0
[1m[92m   Compiling[0m pathdiff v0.2.3
[1m[92m   Compiling[0m notify v8.0.0
[1m[92m   Compiling[0m config v0.13.4
[1m[92m   Compiling[0m core2 v0.4.0
[1m[92m   Compiling[0m rsasl v2.2.1
[1m[92m   Compiling[0m num_enum_derive v0.7.4
[1m[92m   Compiling[0m serde_with_macros v3.1.0
[1m[92m   Compiling[0m rustls-pemfile v2.2.0
[1m[92m   Compiling[0m crossbeam-epoch v0.9.18
[1m[92m   Compiling[0m git2 v0.20.4
[1m[92m   Compiling[0m vergen v8.3.2
[1m[92m   Compiling[0m include_dir_macros v0.7.4
[1m[92m   Compiling[0m vec1 v1.12.1
[1m[92m   Compiling[0m num_threads v0.1.7
[1m[92m   Compiling[0m integer-encoding v4.0.2
[1m[92m   Compiling[0m rustls-native-certs v0.7.3
[1m[92m   Compiling[0m num_enum v0.7.4
[1m[92m   Compiling[0m itertools v0.10.5
[1m[92m   Compiling[0m include_dir v0.7.4
[1m[92m   Compiling[0m winnow v0.5.40
[1m[92m   Compiling[0m tonic-build v0.14.2
[1m[92m   Compiling[0m concurrent-queue v2.5.0
[1m[92m   Compiling[0m serde_with v3.1.0
[1m[92m   Compiling[0m parking v2.2.1
[1m[92m   Compiling[0m sha1 v0.10.6
[1m[92m   Compiling[0m lz4_flex v0.11.6
[1m[92m   Compiling[0m event-listener v5.4.0
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Environment Variable found 'CARGO_ENCODED_RUSTFLAGS': ''
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Emitting configuration: cargo:rustc-cfg=universal
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Building with: CC
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Symbol Prefix: Some("aws_lc_0_41_0")
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Target platform: 'x86_64-unknown-linux-gnu'
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Compilation of 'c11.c' succeeded - Ok(["/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-c11/7dfda64fdf5a526c-c11.o"]).
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Environment Variable found 'CC': 'aarch64-unknown-linux-gnu-gcc'
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Setting CC_x86_64_unknown_linux_gnu: aarch64-unknown-linux-gnu-gcc
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Environment Variable found 'CXX': 'aarch64-unknown-linux-gnu-g++'
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Setting CXX_x86_64_unknown_linux_gnu: aarch64-unknown-linux-gnu-g++
[1m[33mwarning[0m: aws-lc-sys@0.41.0: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Compilation of 'stdalign_check.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-stdalign_check/7dfda64fdf5a526c-stdalign_check.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/stdalign_check.c\"" }).
[1m[33mwarning[0m: aws-lc-sys@0.41.0: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Compilation of 'builtin_swap_check.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-builtin_swap_check/7dfda64fdf5a526c-builtin_swap_check.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/builtin_swap_check.c\"" }).
[1m[33mwarning[0m: aws-lc-sys@0.41.0: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Compilation of 'linux_random_h.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-linux_random_h/7dfda64fdf5a526c-linux_random_h.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/linux_random_h.c\"" }).
[1m[33mwarning[0m: aws-lc-sys@0.41.0: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
[1m[33mwarning[0m: aws-lc-sys@0.41.0: Compilation of 'linux_random_h.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-DDEFINE_U32\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-linux_random_h/7dfda64fdf5a526c-linux_random_h.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/linux_random_h.c\"" }).
[1m[91merror[0m: failed to run custom build command for `aws-lc-sys v0.41.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/aws-lc-sys-dc8565fb9ae2c254/build-script-main` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREFIX_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREFIX
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREGENERATING_BINDINGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREGENERATING_BINDINGS
  cargo:rerun-if-env-changed=AWS_LC_SYS_EXTERNAL_BINDGEN_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EXTERNAL_BINDGEN
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_ASM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_ASM
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREBUILT_NASM_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_PREBUILT_NASM
  cargo:rerun-if-env-changed=AWS_LC_SYS_C_STD_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_C_STD
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_JITTER_ENTROPY_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_JITTER_ENTROPY
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_U1_BINDINGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_U1_BINDINGS
  cargo:rerun-if-env-changed=AWS_LC_SYS_INCLUDES_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_INCLUDES
  cargo:rerun-if-env-changed=AWS_LC_SYS_SANITIZER_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_SANITIZER
  cargo:rerun-if-env-changed=CARGO_ENCODED_RUSTFLAGS
  cargo:warning=Environment Variable found 'CARGO_ENCODED_RUSTFLAGS': ''
  cargo:warning=Emitting configuration: cargo:rustc-cfg=universal
  cargo:rustc-cfg=universal
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC
  cargo:rerun-if-env-changed=CARGO_FEATURE_SSL
  cargo:warning=Building with: CC
  cargo:warning=Symbol Prefix: Some("aws_lc_0_41_0")
  cargo:rerun-if-env-changed=CARGO_FEATURE_SSL
  cargo:warning=Target platform: 'x86_64-unknown-linux-gnu'
  cargo:root=/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out
  cargo:rerun-if-env-changed=AWS_LC_SYS_TARGET_CFLAGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_TARGET_CFLAGS
  cargo:rerun-if-env-changed=TARGET_CFLAGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_CFLAGS
  cargo:rerun-if-env-changed=AWS_LC_SYS_CFLAGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CFLAGS
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=CFLAGS
  OPT_LEVEL = Some(0)
  OUT_DIR = Some(/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some(/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/cc)
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  OPT_LEVEL = Some(0)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some(/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/cc)
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  cargo:warning=Compilation of 'c11.c' succeeded - Ok(["/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-c11/7dfda64fdf5a526c-c11.o"]).
  cargo:rerun-if-env-changed=AWS_LC_SYS_TARGET_CC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_TARGET_CC
  cargo:rerun-if-env-changed=TARGET_CC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_CC
  cargo:rerun-if-env-changed=AWS_LC_SYS_CC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CC
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=CC
  cargo:warning=Environment Variable found 'CC': 'aarch64-unknown-linux-gnu-gcc'
  cargo:warning=Setting CC_x86_64_unknown_linux_gnu: aarch64-unknown-linux-gnu-gcc
  cargo:rerun-if-env-changed=AWS_LC_SYS_TARGET_CXX_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_TARGET_CXX
  cargo:rerun-if-env-changed=TARGET_CXX_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=TARGET_CXX
  cargo:rerun-if-env-changed=AWS_LC_SYS_CXX_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CXX
  cargo:rerun-if-env-changed=CXX_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=CXX
  cargo:warning=Environment Variable found 'CXX': 'aarch64-unknown-linux-gnu-g++'
  cargo:warning=Setting CXX_x86_64_unknown_linux_gnu: aarch64-unknown-linux-gnu-g++
  OPT_LEVEL = Some(0)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = Some(aarch64-unknown-linux-gnu-gcc)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
  cargo:warning=Compilation of 'stdalign_check.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-stdalign_check/7dfda64fdf5a526c-stdalign_check.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/stdalign_check.c\"" }).
  OPT_LEVEL = Some(0)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = Some(aarch64-unknown-linux-gnu-gcc)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
  cargo:warning=Compilation of 'builtin_swap_check.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-builtin_swap_check/7dfda64fdf5a526c-builtin_swap_check.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/builtin_swap_check.c\"" }).
  OPT_LEVEL = Some(0)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = Some(aarch64-unknown-linux-gnu-gcc)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
  cargo:warning=Compilation of 'linux_random_h.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-linux_random_h/7dfda64fdf5a526c-linux_random_h.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/linux_random_h.c\"" }).
  OPT_LEVEL = Some(0)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = Some(aarch64-unknown-linux-gnu-gcc)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()
  cargo:warning=aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
  cargo:warning=Compilation of 'linux_random_h.c' failed - Err(Error { kind: ToolExecError, message: "command did not execute successfully (status code exit status: 1): LC_ALL=\"C\" \"aarch64-unknown-linux-gnu-gcc\" \"-O0\" \"-ffunction-sections\" \"-fdata-sections\" \"-fPIC\" \"-m64\" \"-Werror\" \"-Wall\" \"-Wextra\" \"-DDEFINE_U32\" \"-Wno-unused-parameter\" \"-o\" \"/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/out-linux_random_h/7dfda64fdf5a526c-linux_random_h.o\" \"-c\" \"/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/linux_random_h.c\"" }).
  OPT_LEVEL = Some(0)
  OUT_DIR = Some(/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out)
  TARGET = Some(x86_64-unknown-linux-gnu)
  HOST = Some(x86_64-unknown-linux-gnu)
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = Some(aarch64-unknown-linux-gnu-gcc)
  cargo:rerun-if-env-changed=CC_KNOWN_WRAPPER_CUSTOM
  CC_KNOWN_WRAPPER_CUSTOM = None
  RUSTC_WRAPPER = None
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some(false)
  CARGO_CFG_TARGET_FEATURE = Some(fxsr,sse,sse2,x87)
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  CARGO_ENCODED_RUSTFLAGS = Some()

  --- stderr

  thread 'main' (13061) panicked at /build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/builder/cc_builder.rs:748:9:
  COMPILER: aarch64-unknown-linux-gnu-gccARGS: ["-O0", "-ffunction-sections", "-fdata-sections", "-fPIC", "-m64", "-Wall", "-Wextra", "/build/greptimedb-1.1.4-vendor/source-registry-0/aws-lc-sys-0.41.0/aws-lc/tests/compiler_features_tests/memcmp_invalid_stripped_check.c", "-Wno-unused-parameter", "-o", "/build/source/target/release/build/aws-lc-sys-af91ad99a88fd419/out/memcmp_invalid_stripped_check"]EXECUTED: trueERROR: aarch64-unknown-linux-gnu-gcc: error: unrecognized command-line option '-m64'
  OUTPUT: Failed to compile memcmp_invalid_stripped_check
              
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
```
