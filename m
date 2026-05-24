From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vector: version 0.55.0 fails to build on unstable
Date: Sun, 24 May 2026 01:36:55 +0000
Message-ID: <523507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523507
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In 29916453413845e54a65b8a1cf996842300cd299, building vector fails with this error:
```
[...]
   Compiling azure_identity v0.30.0
   Compiling azure_storage_blob v0.7.0
   Compiling vector-config v0.1.0 (/build/source/lib/vector-config)
   Compiling enrichment v0.1.0 (/build/source/lib/vector-vrl/enrichment)
error: a method with this name may be added to the standard library in the future
   --> lib/vector-config/src/schema/visitors/merge.rs:265:17
    |
265 |     destination.merge(source);
    |                 ^^^^^
    |
    = warning: once this associated item is added to the standard library, the ambiguity may cause an error or change in behavior!
    = note: for more information, see issue #48919 <https://github.com/rust-lang/rust/issues/48919>
    = help: call with fully qualified syntax `Mergeable::merge(...)` to keep using the current method
note: the lint level is defined here
   --> lib/vector-config/src/lib.rs:104:9
    |
104 | #![deny(warnings)]
    |         ^^^^^^^^
    = note: `#[deny(unstable_name_collisions)]` implied by `#[deny(warnings)]`

error: could not compile `vector-config` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```
### Steps to reproduce

1. `nix build github:nixos/nixpkgs/29916453413845e54a65b8a1cf996842300cd299#vector`
2. observe error

### Expected behaviour

Should build correctly

### Screenshots

_No response_

### Relevant log output
```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/d818zh3451b8752kcgiqbh9f3jwcxq7k-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/vector-0.55.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 40 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[92m   Compiling[0m quote v1.0.44
[1m[92m   Compiling[0m proc-macro2 v1.0.106
[1m[92m   Compiling[0m unicode-ident v1.0.13
[1m[92m   Compiling[0m serde v1.0.228
[1m[92m   Compiling[0m serde_core v1.0.228
[1m[92m   Compiling[0m libc v0.2.182
[1m[92m   Compiling[0m cfg-if v1.0.4
[1m[92m   Compiling[0m autocfg v1.1.0
[1m[92m   Compiling[0m version_check v0.9.4
[1m[92m   Compiling[0m memchr v2.8.0
[1m[92m   Compiling[0m log v0.4.29
[1m[92m   Compiling[0m pin-project-lite v0.2.14
[1m[92m   Compiling[0m portable-atomic v1.13.1
[1m[92m   Compiling[0m critical-section v1.2.0
[1m[92m   Compiling[0m futures-core v0.3.31
[1m[92m   Compiling[0m zeroize v1.8.1
[1m[92m   Compiling[0m parking_lot_core v0.9.12
[1m[92m   Compiling[0m itoa v1.0.17
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m shlex v1.3.0
[1m[92m   Compiling[0m futures-io v0.3.31
[1m[92m   Compiling[0m libm v0.2.8
[1m[92m   Compiling[0m allocator-api2 v0.2.21
[1m[92m   Compiling[0m futures-sink v0.3.31
[1m[92m   Compiling[0m equivalent v1.0.1
[1m[92m   Compiling[0m foldhash v0.2.0
[1m[92m   Compiling[0m typenum v1.17.0
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m futures-task v0.3.31
[1m[92m   Compiling[0m ryu v1.0.23
[1m[92m   Compiling[0m subtle v2.5.0
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m pkg-config v0.3.32
[1m[92m   Compiling[0m percent-encoding v2.3.2
[1m[92m   Compiling[0m regex-syntax v0.8.5
[1m[92m   Compiling[0m const-oid v0.9.5
[1m[92m   Compiling[0m once_cell v1.21.3
[1m[92m   Compiling[0m httparse v1.10.1
[1m[92m   Compiling[0m tower-service v0.3.3
[1m[92m   Compiling[0m num-conv v0.2.0
[1m[92m   Compiling[0m serde_json v1.0.145
[1m[92m   Compiling[0m time-core v0.1.8
[1m[92m   Compiling[0m form_urlencoded v1.2.1
[1m[92m   Compiling[0m powerfmt v0.2.0
[1m[92m   Compiling[0m slab v0.4.9
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m num_threads v0.1.6
[1m[92m   Compiling[0m httpdate v1.0.3
[1m[92m   Compiling[0m try-lock v0.2.4
[1m[92m   Compiling[0m hashbrown v0.16.0
[1m[92m   Compiling[0m atomic-waker v1.1.2
[1m[92m   Compiling[0m stable_deref_trait v1.2.0
[1m[92m   Compiling[0m ppv-lite86 v0.2.17
[1m[92m   Compiling[0m futures-channel v0.3.31
[1m[92m   Compiling[0m crc32fast v1.5.0
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m time-macros v0.2.27
[1m[92m   Compiling[0m cpufeatures v0.2.11
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m litemap v0.7.3
[1m[92m   Compiling[0m writeable v0.5.5
[1m[92m   Compiling[0m glob v0.3.3
[1m[92m   Compiling[0m anyhow v1.0.102
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m icu_locid_transform_data v1.5.0
[1m[92m   Compiling[0m rustls-pki-types v1.14.0
[1m[92m   Compiling[0m lock_api v0.4.14
[1m[92m   Compiling[0m icu_properties_data v1.5.0
[1m[92m   Compiling[0m write16 v1.0.0
[1m[92m   Compiling[0m utf16_iter v1.0.5
[1m[92m   Compiling[0m utf8_iter v1.0.4
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m icu_normalizer_data v1.5.0
[1m[92m   Compiling[0m base64 v0.22.1
[1m[92m   Compiling[0m aho-corasick v1.1.3
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m libloading v0.8.9
[1m[92m   Compiling[0m bindgen v0.72.1
[1m[92m   Compiling[0m rustversion v1.0.22
[1m[92m   Compiling[0m rustc-hash v2.1.1
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m openssl-probe v0.1.6
[1m[92m   Compiling[0m openssl v0.10.75
[1m[92m   Compiling[0m rand_core v0.10.0
[1m[92m   Compiling[0m foreign-types-shared v0.1.1
[1m[92m   Compiling[0m getrandom v0.4.2
[1m[92m   Compiling[0m cpufeatures v0.3.0
[1m[92m   Compiling[0m parking v2.2.0
[1m[92m   Compiling[0m vsimd v0.8.0
[1m[92m   Compiling[0m outref v0.5.1
[1m[92m   Compiling[0m indexmap v2.12.0
[1m[92m   Compiling[0m iana-time-zone v0.1.60
[1m[92m   Compiling[0m adler2 v2.0.0
[1m[92m   Compiling[0m foreign-types v0.3.2
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m simd-adler32 v0.3.8
[1m[92m   Compiling[0m clang-sys v1.8.1
[1m[92m   Compiling[0m bytes v1.11.1
[1m[92m   Compiling[0m fixedbitset v0.4.2
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m tower-layer v0.3.3
[1m[92m   Compiling[0m thiserror v2.0.17
[1m[92m   Compiling[0m zlib-rs v0.6.0
[1m[92m   Compiling[0m ahash v0.8.11
[1m[92m   Compiling[0m spin v0.5.2
[1m[92m   Compiling[0m thiserror v1.0.68
[1m[92m   Compiling[0m zerocopy v0.7.31
[1m[92m   Compiling[0m chacha20 v0.10.0
[1m[92m   Compiling[0m hex v0.4.3
[1m[92m   Compiling[0m semver v1.0.27
[1m[92m   Compiling[0m getrandom v0.3.4
[1m[92m   Compiling[0m zerocopy v0.8.16
[1m[92m   Compiling[0m miniz_oxide v0.8.9
[1m[92m   Compiling[0m native-tls v0.2.14
[1m[92m   Compiling[0m rustls v0.23.37
[1m[92m   Compiling[0m base64-simd v0.8.0
[1m[92m   Compiling[0m num-iter v0.1.43
[1m[92m   Compiling[0m lazy_static v1.4.0
[1m[92m   Compiling[0m alloc-no-stdlib v2.0.4
[1m[92m   Compiling[0m tracing-core v0.1.36
[1m[92m   Compiling[0m petgraph v0.6.4
[1m[92m   Compiling[0m zstd-safe v7.2.1
[1m[92m   Compiling[0m prettyplease v0.2.37
[1m[92m   Compiling[0m webpki-roots v0.26.1
[1m[92m   Compiling[0m alloc-stdlib v0.2.2
[1m[92m   Compiling[0m concurrent-queue v2.5.0
[1m[92m   Compiling[0m unicase v2.7.0
[1m[92m   Compiling[0m brotli-decompressor v5.0.0
[1m[92m   Compiling[0m rustix v0.38.40
[1m[92m   Compiling[0m rustix v1.1.4
[1m[92m   Compiling[0m syn v2.0.117
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m compression-core v0.4.31
[1m[92m   Compiling[0m ident_case v1.0.1
[1m[92m   Compiling[0m jobserver v0.1.32
[1m[92m   Compiling[0m event-listener v5.3.1
[1m[92m   Compiling[0m linux-raw-sys v0.12.1
[1m[92m   Compiling[0m base64 v0.21.7
[1m[92m   Compiling[0m linux-raw-sys v0.4.14
[1m[92m   Compiling[0m fastrand v2.3.0
[1m[92m   Compiling[0m sync_wrapper v1.0.1
[1m[92m   Compiling[0m multimap v0.8.3
[1m[92m   Compiling[0m syn v1.0.109
[1m[92m   Compiling[0m cc v1.2.15
[1m[92m   Compiling[0m event-listener-strategy v0.5.2
[1m[92m   Compiling[0m litrs v0.4.1
[1m[92m   Compiling[0m iri-string v0.7.9
[1m[92m   Compiling[0m siphasher v1.0.1
[1m[92m   Compiling[0m num-integer v0.1.46
[1m[92m   Compiling[0m half v2.4.1
[1m[92m   Compiling[0m cookie v0.18.1
[1m[92m   Compiling[0m psl-types v2.0.11
[1m[92m   Compiling[0m getrandom v0.2.15
[1m[92m   Compiling[0m signal-hook-registry v1.4.1
[1m[92m   Compiling[0m mio v1.0.1
[1m[92m   Compiling[0m socket2 v0.6.0
[1m[92m   Compiling[0m cexpr v0.6.0
[1m[92m   Compiling[0m rustc_version v0.4.1
[1m[92m   Compiling[0m socket2 v0.5.10
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m brotli v8.0.0
[1m[92m   Compiling[0m async-lock v3.4.0
[1m[92m   Compiling[0m rand v0.10.1
[1m[92m   Compiling[0m mime_guess v2.0.4
[1m[92m   Compiling[0m num-complex v0.4.4
[1m[92m   Compiling[0m rustls-native-certs v0.8.1
[1m[92m   Compiling[0m regex-automata v0.4.14
[1m[92m   Compiling[0m home v0.5.5
[1m[92m   Compiling[0m webpki-roots v1.0.4
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m heck v0.4.1
[1m[92m   Compiling[0m crypto-common v0.1.6
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m phf_shared v0.12.1
[1m[92m   Compiling[0m chrono-tz v0.10.4
[1m[92m   Compiling[0m unicode-xid v0.2.4
[1m[92m   Compiling[0m toml_datetime v0.6.11
[1m[92m   Compiling[0m unicode-segmentation v1.12.0
[1m[92m   Compiling[0m bitflags v2.10.0
[1m[92m   Compiling[0m data-encoding v2.10.0
[1m[92m   Compiling[0m ordered-float v2.10.1
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m crc-catalog v2.4.0
[1m[92m   Compiling[0m nom v8.0.0
[1m[92m   Compiling[0m crc v3.3.0
[1m[92m   Compiling[0m phf v0.12.1
[1m[92m   Compiling[0m block-padding v0.3.3
[1m[92m   Compiling[0m memoffset v0.9.0
[1m[92m   Compiling[0m ucd-trie v0.1.6
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m inout v0.1.3
[1m[92m   Compiling[0m pest v2.8.6
[1m[92m   Compiling[0m document-features v0.2.11
[1m[92m   Compiling[0m cfg_aliases v0.2.1
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m unicode-width v0.2.0
[1m[92m   Compiling[0m crossbeam-epoch v0.9.15
[1m[92m   Compiling[0m simdutf8 v0.1.5
[1m[92m   Compiling[0m utf8parse v0.2.1
[1m[92m   Compiling[0m openssl-src v300.5.5+3.5.5
[1m[92m   Compiling[0m cipher v0.4.4
[1m[92m   Compiling[0m dyn-clone v1.0.20
[1m[92m   Compiling[0m ahash v0.7.7
[1m[92m   Compiling[0m winnow v0.5.18
[1m[92m   Compiling[0m siphasher v0.3.11
[1m[92m   Compiling[0m ref-cast v1.0.24
[1m[92m   Compiling[0m deranged v0.5.5
[1m[92m   Compiling[0m uuid v1.22.0
[1m[92m   Compiling[0m sha2 v0.10.9
[1m[92m   Compiling[0m hmac v0.12.1
[1m[92m   Compiling[0m md-5 v0.10.6
[1m[92m   Compiling[0m sha1 v0.10.6
[1m[92m   Compiling[0m unsafe-libyaml v0.2.11
[1m[92m   Compiling[0m phf_shared v0.10.0
[1m[92m   Compiling[0m anstyle-parse v0.2.2
[1m[92m   Compiling[0m lua-src v547.0.0
[1m[92m   Compiling[0m term v1.0.1
[1m[92m   Compiling[0m bit-vec v0.8.0
[1m[92m   Compiling[0m indoc v2.0.7
[1m[92m   Compiling[0m anstyle-query v1.0.0
[1m[92m   Compiling[0m raw-cpuid v11.0.1
[1m[92m   Compiling[0m colorchoice v1.0.0
[1m[92m   Compiling[0m new_debug_unreachable v1.0.4
[1m[92m   Compiling[0m nohash v0.2.0
[1m[92m   Compiling[0m keccak v0.1.6
[1m[92m   Compiling[0m precomputed-hash v0.1.1
[1m[92m   Compiling[0m anstyle v1.0.8
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m doc-comment v0.3.3
[1m[92m   Compiling[0m bit-set v0.8.0
[1m[92m   Compiling[0m ascii-canvas v4.0.0
[1m[92m   Compiling[0m sha3 v0.10.8
[1m[92m   Compiling[0m nix v0.30.1
[1m[92m   Compiling[0m universal-hash v0.5.1
[1m[92m   Compiling[0m anstream v0.6.13
[1m[92m   Compiling[0m aead v0.5.2
[1m[92m   Compiling[0m dirs-sys-next v0.1.2
[1m[92m   Compiling[0m pest_meta v2.8.6
[1m[92m   Compiling[0m lalrpop-util v0.22.0
[1m[92m   Compiling[0m flate2 v1.1.9
[1m[92m   Compiling[0m tempfile v3.27.0
[1m[92m   Compiling[0m walkdir v2.4.0
[1m[92m   Compiling[0m proc-macro-error-attr2 v2.0.0
[1m[92m   Compiling[0m ena v0.14.2
[1m[92m   Compiling[0m unicode-width v0.1.13
[1m[92m   Compiling[0m unicode-general-category v1.1.0
[1m[92m   Compiling[0m moka v0.12.7
[1m[92m   Compiling[0m borrow-or-share v0.2.4
[1m[92m   Compiling[0m regex v1.12.3
[1m[92m   Compiling[0m opaque-debug v0.3.0
[1m[92m   Compiling[0m clap_lex v1.0.0
[1m[92m   Compiling[0m nu-ansi-term v0.50.1
[1m[92m   Compiling[0m rand_core v0.9.0
[1m[92m   Compiling[0m snap v1.1.1
[1m[92m   Compiling[0m owo-colors v4.2.3
[1m[92m   Compiling[0m hashbrown v0.12.3
[1m[92m   Compiling[0m poly1305 v0.8.0
[1m[92m   Compiling[0m dirs-next v2.0.0
[1m[92m   Compiling[0m aes v0.8.3
[1m[92m   Compiling[0m quanta v0.12.6
[1m[92m   Compiling[0m dbl v0.3.2
[1m[92m   Compiling[0m rand_chacha v0.9.0
[1m[92m   Compiling[0m hostname v0.4.2
[1m[92m   Compiling[0m ordered-float v4.6.0
[1m[92m   Compiling[0m crossbeam-channel v0.5.8
[1m[92m   Compiling[0m openssl-sys v0.9.111
[1m[92m   Compiling[0m time v0.3.47
[1m[92m   Compiling[0m ring v0.17.14
[1m[92m   Compiling[0m onig_sys v69.9.1
[1m[92m   Compiling[0m rand v0.9.4
[1m[92m   Compiling[0m grok v2.4.0
[1m[92m   Compiling[0m vte v0.14.1
[1m[92m   Compiling[0m triomphe v0.1.12
[1m[92m   Compiling[0m base64 v0.13.1
[1m[92m   Compiling[0m ciborium-io v0.2.2
[1m[92m   Compiling[0m arrayvec v0.7.4
[1m[92m   Compiling[0m woothee v0.13.0
[1m[92m   Compiling[0m tagptr v0.2.0
[1m[92m   Compiling[0m rust_decimal v1.40.0
[1m[92m   Compiling[0m base64ct v1.6.0
[1m[92m   Compiling[0m ciborium-ll v0.2.2
[1m[92m   Compiling[0m strip-ansi-escapes v0.2.1
[1m[92m   Compiling[0m cmac v0.7.2
[1m[92m   Compiling[0m term v0.7.0
[1m[92m   Compiling[0m pad v0.1.6
[1m[92m   Compiling[0m ctr v0.9.2
[1m[92m   Compiling[0m pem-rfc7468 v0.7.0
[1m[92m   Compiling[0m chacha20 v0.9.1
[1m[92m   Compiling[0m salsa20 v0.10.2
[1m[92m   Compiling[0m uuid-simd v0.8.0
[1m[92m   Compiling[0m csv-core v0.1.13
[1m[92m   Compiling[0m onig v6.5.1
[1m[92m   Compiling[0m retry-policies v0.5.1
[1m[92m   Compiling[0m bstr v1.12.1
[1m[92m   Compiling[0m indexmap v1.9.3
[1m[92m   Compiling[0m twox-hash v2.1.2
[1m[92m   Compiling[0m bytecount v0.6.9
[1m[92m   Compiling[0m num-cmp v0.1.0
[1m[92m   Compiling[0m seahash v4.1.0
[1m[92m   Compiling[0m rustls v0.22.4
[1m[92m   Compiling[0m winnow v0.7.13
[1m[92m   Compiling[0m tinyvec_macros v0.1.1
[1m[92m   Compiling[0m cidr v0.3.1
[1m[92m   Compiling[0m termcolor v1.3.0
[1m[92m   Compiling[0m encode_unicode v1.0.0
[1m[92m   Compiling[0m lz4_flex v0.11.6
[1m[92m   Compiling[0m csv v1.4.0
[1m[92m   Compiling[0m tinyvec v1.6.0
[1m[92m   Compiling[0m nom-language v0.1.0
[1m[92m   Compiling[0m chacha20poly1305 v0.10.1
[1m[92m   Compiling[0m der v0.7.8
[1m[92m   Compiling[0m aes-siv v0.7.0
[1m[92m   Compiling[0m crypto_secretbox v0.1.1
[1m[92m   Compiling[0m ipcrypt-rs v0.9.4
[1m[92m   Compiling[0m codespan-reporting v0.12.0
[1m[92m   Compiling[0m sha-1 v0.10.1
[1m[92m   Compiling[0m toml_datetime v0.7.3
[1m[92m   Compiling[0m serde_spanned v1.0.3
[1m[92m   Compiling[0m cbc v0.1.2
[1m[92m   Compiling[0m ofb v0.6.1
[1m[92m   Compiling[0m cfb-mode v0.8.2
[1m[92m   Compiling[0m convert_case v0.7.1
[1m[92m   Compiling[0m convert_case v0.8.0
[1m[92m   Compiling[0m dns-lookup v3.0.1
[1m[92m   Compiling[0m psl v2.1.22
[1m[92m   Compiling[0m base62 v2.2.1
[1m[92m   Compiling[0m axum-core v0.3.4
[1m[92m   Compiling[0m rustls-pemfile v2.1.0
[1m[92m   Compiling[0m roxmltree v0.21.1
[1m[92m   Compiling[0m peeking_take_while v1.0.0
[1m[92m   Compiling[0m quoted_printable v0.5.0
[1m[92m   Compiling[0m utf8-width v0.1.7
[1m[92m   Compiling[0m exitcode v1.1.2
[1m[92m   Compiling[0m zstd-safe v6.0.6
[1m[92m   Compiling[0m toml_writer v1.0.4
[1m[92m   Compiling[0m base16 v0.2.1
[1m[92m   Compiling[0m parse-size v1.1.0
[1m[92m   Compiling[0m prettydiff v0.8.0
[1m[92m   Compiling[0m toml_edit v0.19.15
[1m[92m   Compiling[0m fancy-regex v0.17.0
[1m[92m   Compiling[0m strum v0.26.3
[1m[92m   Compiling[0m relative-path v2.0.1
[1m[92m   Compiling[0m xxhash-rust v0.8.15
[1m[92m   Compiling[0m rustls-native-certs v0.7.0
[1m[92m   Compiling[0m axum v0.6.20
[1m[92m   Compiling[0m sync_wrapper v0.1.2
[1m[92m   Compiling[0m regex-lite v0.1.8
[1m[92m   Compiling[0m inventory v0.3.22
[1m[92m   Compiling[0m foldhash v0.1.3
[1m[92m   Compiling[0m matchit v0.7.3
[1m[92m   Compiling[0m aws-types v1.3.14
[1m[92m   Compiling[0m env_filter v0.1.0
[1m[92m   Compiling[0m hashbrown v0.15.2
[1m[92m   Compiling[0m env_logger v0.11.6
[1m[92m   Compiling[0m spki v0.7.3
[1m[92m   Compiling[0m synstructure v0.13.1
[1m[92m   Compiling[0m darling_core v0.20.11
[1m[92m   Compiling[0m pest_generator v2.8.6
[1m[92m   Compiling[0m proc-macro-error2 v2.0.1
[1m[92m   Compiling[0m quickcheck v1.1.0
[1m[92m   Compiling[0m serde_derive_internals v0.29.1
[1m[92m   Compiling[0m pkcs8 v0.10.2
[1m[92m   Compiling[0m futures-lite v2.6.0
[1m[92m   Compiling[0m pastey v0.2.1
[1m[92m   Compiling[0m crossbeam-queue v0.3.12
[1m[92m   Compiling[0m bytecheck v0.6.11
[1m[92m   Compiling[0m tokio-openssl v0.6.5
[1m[92m   Compiling[0m arrow-schema v56.2.0
[1m[92m   Compiling[0m toml_parser v1.0.4
[1m[92m   Compiling[0m signature v2.2.0
[1m[92m   Compiling[0m rustyline v17.0.2
[1m[92m   Compiling[0m convert_case v0.10.0
[1m[92m   Compiling[0m async-channel v2.3.1
[1m[92m   Compiling[0m rend v0.4.1
[1m[92m   Compiling[0m async-task v4.7.1
[1m[92m   Compiling[0m num-bigint-dig v0.8.6
[1m[92m   Compiling[0m urlencoding v2.1.3
[1m[92m   Compiling[0m matchers v0.2.0
[1m[92m   Compiling[0m tracing-log v0.2.0
[1m[92m   Compiling[0m sharded-slab v0.1.7
[1m[92m   Compiling[0m thread_local v1.1.9
[1m[92m   Compiling[0m endian-type v0.1.2
[1m[92m   Compiling[0m terminal_size v0.4.0
[1m[92m   Compiling[0m is-terminal v0.4.9
[1m[92m   Compiling[0m rkyv v0.7.46
[1m[92m   Compiling[0m clap_builder v4.5.60
[1m[92m   Compiling[0m prettytable-rs v0.10.0
[1m[92m   Compiling[0m piper v0.2.1
[1m[92m   Compiling[0m crunchy v0.2.2
[1m[92m   Compiling[0m lexical-util v1.0.7
[1m[92m   Compiling[0m sketches-ddsketch v0.3.0
[1m[92m   Compiling[0m proc-macro-crate v1.3.1
[1m[92m   Compiling[0m toml v0.9.8
[1m[92m   Compiling[0m hkdf v0.12.3
[1m[92m   Compiling[0m memmap2 v0.9.10
[1m[92m   Compiling[0m fslock v0.2.1
[1m[92m   Compiling[0m memoffset v0.6.5
[1m[92m   Compiling[0m blocking v1.6.2
[1m[92m   Compiling[0m num-rational v0.3.2
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m tiny-keccak v2.0.2
[1m[92m   Compiling[0m lockfree-object-pool v0.1.5
[1m[92m   Compiling[0m unicode-normalization v0.1.22
[1m[92m   Compiling[0m atoi v2.0.0
[1m[92m   Compiling[0m unicode-bidi v0.3.13
[1m[92m   Compiling[0m linked-hash-map v0.5.6
[1m[92m   Compiling[0m finl_unicode v1.2.0
[1m[92m   Compiling[0m float_eq v1.0.1
[1m[92m   Compiling[0m lexical-write-integer v1.0.6
[1m[92m   Compiling[0m lexical-parse-integer v1.0.6
[1m[92m   Compiling[0m async-fs v2.2.0
[1m[92m   Compiling[0m async-executor v1.14.0
[1m[92m   Compiling[0m darling_core v0.21.3
[1m[92m   Compiling[0m serde_bytes v0.11.19
[1m[92m   Compiling[0m ff v0.13.0
[1m[92m   Compiling[0m arc-swap v1.8.2
[1m[92m   Compiling[0m signal-hook v0.3.17
[1m[92m   Compiling[0m base16ct v0.2.0
[1m[92m   Compiling[0m stringprep v0.1.4
[1m[92m   Compiling[0m futures-timer v3.0.3
[1m[92m   Compiling[0m heim-common v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m lexical-write-float v1.0.6
[1m[92m   Compiling[0m lexical-parse-float v1.0.6
[1m[92m   Compiling[0m sec1 v0.7.3
[1m[92m   Compiling[0m tokio v1.50.0
[1m[92m   Compiling[0m group v0.13.0
[1m[92m   Compiling[0m nix v0.23.2
[1m[92m   Compiling[0m const-random-macro v0.1.16
[1m[92m   Compiling[0m libz-sys v1.1.22
[1m[92m   Compiling[0m crypto-bigint v0.5.5
[1m[92m   Compiling[0m curve25519-dalek v4.1.3
[1m[92m   Compiling[0m flatbuffers v25.9.23
[1m[92m   Compiling[0m castaway v0.2.3
[1m[92m   Compiling[0m shared_child v1.0.0
[1m[92m   Compiling[0m os_pipe v1.1.4
[1m[92m   Compiling[0m lru v0.16.3
[1m[92m   Compiling[0m static_assertions v1.1.0
[1m[92m   Compiling[0m k8s-openapi v0.27.1
[1m[92m   Compiling[0m uom v0.31.1
[1m[92m   Compiling[0m chrono v0.4.44
[1m[92m   Compiling[0m compact_str v0.9.0
[1m[92m   Compiling[0m const-random v0.1.18
[1m[92m   Compiling[0m lexical-core v1.0.6
[1m[92m   Compiling[0m futures-util v0.3.31
[1m[92m   Compiling[0m duct v0.13.6
[1m[92m   Compiling[0m hashlink v0.10.0
[1m[92m   Compiling[0m bigdecimal v0.4.9
[1m[92m   Compiling[0m toml_write v0.1.2
[1m[92m   Compiling[0m radium v0.7.0
[1m[92m   Compiling[0m const-str v1.1.0
[1m[92m   Compiling[0m serde_derive v1.0.228
[1m[92m   Compiling[0m tokio-macros v2.6.0
[1m[92m   Compiling[0m tracing-attributes v0.1.31
[1m[92m   Compiling[0m futures-macro v0.3.31
[1m[92m   Compiling[0m zerofrom-derive v0.1.4
[1m[92m   Compiling[0m yoke-derive v0.7.4
[1m[92m   Compiling[0m zerovec-derive v0.10.3
[1m[92m   Compiling[0m displaydoc v0.2.5
[1m[92m   Compiling[0m icu_provider_macros v1.5.0
[1m[92m   Compiling[0m openssl-macros v0.1.1
[1m[92m   Compiling[0m async-trait v0.1.89
[1m[92m   Compiling[0m thiserror-impl v2.0.17
[1m[92m   Compiling[0m thiserror-impl v1.0.68
[1m[92m   Compiling[0m pin-project-internal v1.1.11
[1m[92m   Compiling[0m async-stream-impl v0.3.6
[1m[92m   Compiling[0m pest_derive v2.8.6
[1m[92m   Compiling[0m ref-cast-impl v1.0.24
[1m[92m   Compiling[0m clap_derive v4.5.55
[1m[92m   Compiling[0m snafu-derive v0.8.9
[1m[92m   Compiling[0m num_enum_derive v0.6.1
[1m[92m   Compiling[0m snafu-derive v0.9.0
[1m[92m   Compiling[0m snafu-derive v0.7.5
[1m[92m   Compiling[0m darling_macro v0.20.11
[1m[92m   Compiling[0m derive_arbitrary v1.3.2
[1m[92m   Compiling[0m domain-macros v0.11.0
[1m[92m   Compiling[0m strum_macros v0.26.4
[1m[92m   Compiling[0m derivative v2.2.0
[1m[92m   Compiling[0m vector-common-macros v0.1.0 (/build/source/lib/vector-common-macros)
[1m[92m   Compiling[0m ptr_meta_derive v0.1.4
[1m[92m   Compiling[0m bytecheck_derive v0.6.11
[1m[92m   Compiling[0m async-stream v0.3.6
[1m[92m   Compiling[0m darling v0.20.11
[1m[92m   Compiling[0m derive_more-impl v2.1.1
[1m[92m   Compiling[0m rkyv_derive v0.7.46
[1m[92m   Compiling[0m serde_with_macros v3.14.0
[1m[92m   Compiling[0m enumflags2_derive v0.7.12
[1m[92m   Compiling[0m ptr_meta v0.1.4
[1m[92m   Compiling[0m async-recursion v1.1.1
[1m[92m   Compiling[0m strum_macros v0.27.2
[1m[92m   Compiling[0m enum-as-inner v0.6.0
[1m[92m   Compiling[0m bitmask-enum v2.2.5
[1m[92m   Compiling[0m strum_macros v0.28.0
[1m[92m   Compiling[0m zerofrom v0.1.4
[1m[92m   Compiling[0m tracing v0.1.44
[1m[92m   Compiling[0m pin-project v1.1.11
[1m[92m   Compiling[0m yoke v0.7.4
[1m[92m   Compiling[0m arbitrary v1.3.2
[1m[92m   Compiling[0m polling v3.7.4
[1m[92m   Compiling[0m darling_macro v0.21.3
[1m[92m   Compiling[0m num_enum v0.6.1
[1m[92m   Compiling[0m kasuari v0.4.11
[1m[92m   Compiling[0m zerovec v0.10.4
[1m[92m   Compiling[0m community-id v0.2.3
[1m[92m   Compiling[0m elliptic-curve v0.13.7
[1m[92m   Compiling[0m async-io v2.4.0
[1m[92m   Compiling[0m curve25519-dalek-derive v0.1.1
[1m[92m   Compiling[0m macro_magic_core_macros v0.5.1
[1m[92m   Compiling[0m derive-syn-parse v0.2.0
[1m[92m   Compiling[0m toml_edit v0.22.27
[1m[92m   Compiling[0m futures-executor v0.3.31
[1m[92m   Compiling[0m enumflags2 v0.7.12
[1m[92m   Compiling[0m snafu v0.7.5
[1m[92m   Compiling[0m async-signal v0.2.5
[1m[92m   Compiling[0m futures v0.3.31
[1m[92m   Compiling[0m async-net v2.0.0
[1m[92m   Compiling[0m snafu v0.8.9
[1m[92m   Compiling[0m tinystr v0.7.6
[1m[92m   Compiling[0m icu_collections v1.5.0
[1m[92m   Compiling[0m sasl2-sys v0.1.22+2.1.28
[1m[92m   Compiling[0m snafu v0.9.0
[1m[92m   Compiling[0m pkcs1 v0.7.5
[1m[92m   Compiling[0m instability v0.3.2
[1m[92m   Compiling[0m async-process v2.5.0
[1m[92m   Compiling[0m rustls-webpki v0.103.12
[1m[92m   Compiling[0m tokio-stream v0.1.18
[1m[92m   Compiling[0m icu_locid v1.5.0
[1m[92m   Compiling[0m signal-hook-mio v0.2.4
[1m[92m   Compiling[0m darling v0.21.3
[1m[92m   Compiling[0m smol v2.0.2
[1m[92m   Compiling[0m bon-macros v3.8.1
[1m[92m   Compiling[0m heim-runtime v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m linked_hash_set v0.1.4
[1m[92m   Compiling[0m ed25519 v2.2.3
[1m[92m   Compiling[0m either v1.9.0
[1m[92m   Compiling[0m smallvec v1.15.1
[1m[92m   Compiling[0m serde_yaml v0.9.34+deprecated
[1m[92m   Compiling[0m vector-config-common v0.1.0 (/build/source/lib/vector-config-common)
[1m[92m   Compiling[0m curl-sys v0.4.84+curl-8.17.0
[1m[92m   Compiling[0m rfc6979 v0.4.0
[1m[92m   Compiling[0m jiff v0.2.23
[1m[92m   Compiling[0m whoami v1.5.0
[1m[92m   Compiling[0m itertools v0.13.0
[1m[92m   Compiling[0m icu_provider v1.5.0
[1m[92m   Compiling[0m ipnet v2.12.0
[1m[92m   Compiling[0m itertools v0.12.1
[1m[92m   Compiling[0m num-bigint v0.4.6
[1m[92m   Compiling[0m serde_urlencoded v0.7.1
[1m[92m   Compiling[0m parking_lot v0.12.5
[1m[92m   Compiling[0m encoding_rs v0.8.35
[1m[92m   Compiling[0m itertools v0.14.0
[1m[92m   Compiling[0m serde-value v0.7.0
[1m[92m   Compiling[0m icu_locid_transform v1.5.0
[1m[92m   Compiling[0m hashbrown v0.14.5
[1m[92m   Compiling[0m which v5.0.0
[1m[92m   Compiling[0m fluent-uri v0.4.1
[1m[92m   Compiling[0m email_address v0.2.9
[1m[92m   Compiling[0m clap v4.5.60
[1m[92m   Compiling[0m luajit-src v210.5.2+113a168
[1m[92m   Compiling[0m string_cache v0.8.7
[1m[92m   Compiling[0m serde_yaml_ng v0.10.0
[1m[92m   Compiling[0m http v1.3.1
[1m[92m   Compiling[0m http v0.2.12
[1m[92m   Compiling[0m bytes-utils v0.1.3
[1m[92m   Compiling[0m mlua-sys v0.6.8
[1m[92m   Compiling[0m octseq v0.5.2
[1m[92m   Compiling[0m influxdb-line-protocol v2.0.0
[1m[92m   Compiling[0m serde_with v3.14.0
[1m[92m   Compiling[0m syslog_loose v0.22.0
[1m[92m   Compiling[0m regex-filtered v0.2.0
[1m[92m   Compiling[0m lalrpop v0.22.0
[1m[92m   Compiling[0m icu_properties v1.5.1
[1m[92m   Compiling[0m prost-derive v0.13.5
[1m[92m   Compiling[0m referencing v0.38.1
[1m[92m   Compiling[0m http-body v0.4.6
[1m[92m   Compiling[0m http-body v1.0.1
[1m[92m   Compiling[0m num-rational v0.4.2
[1m[92m   Compiling[0m http-body-util v0.1.3
[1m[92m   Compiling[0m ua-parser v0.2.0
[1m[92m   Compiling[0m mlua_derive v0.10.1
[1m[92m   Compiling[0m charset v0.1.3
[1m[92m   Compiling[0m prost-derive v0.12.6
[1m[92m   Compiling[0m ciborium v0.2.2
[1m[92m   Compiling[0m vector-config-macros v0.1.0 (/build/source/lib/vector-config-macros)
[1m[92m   Compiling[0m metrics v0.24.2
[1m[92m   Compiling[0m no-proxy v0.3.6
[1m[92m   Compiling[0m dashmap v6.1.0
[1m[92m   Compiling[0m num v0.4.1
[1m[92m   Compiling[0m headers-core v0.2.0
[1m[92m   Compiling[0m nibble_vec v0.1.0
[1m[92m   Compiling[0m fraction v0.15.1
[1m[92m   Compiling[0m arrow-buffer v56.2.0
[1m[92m   Compiling[0m tracing-serde v0.2.0
[1m[92m   Compiling[0m headers v0.3.9
[1m[92m   Compiling[0m radix_trie v0.2.1
[1m[92m   Compiling[0m tracing-subscriber v0.3.22
[1m[92m   Compiling[0m rustls-webpki v0.102.8
[1m[92m   Compiling[0m derive_more v2.1.1
[1m[92m   Compiling[0m metrics-util v0.18.0
[1m[92m   Compiling[0m strum v0.27.2
[1m[92m   Compiling[0m strum v0.28.0
[1m[92m   Compiling[0m vector-vrl-category v0.1.0 (/build/source/lib/vector-vrl/category)
[1m[92m   Compiling[0m unicode-truncate v2.0.0
[1m[92m   Compiling[0m arrow-data v56.2.0
[1m[92m   Compiling[0m futures-intrusive v0.5.0
[1m[92m   Compiling[0m quick-xml v0.38.4
[1m[92m   Compiling[0m macro_magic_core v0.5.1
[1m[92m   Compiling[0m ratatui-core v0.1.0
[1m[92m   Compiling[0m icu_normalizer v1.5.0
[1m[92m   Compiling[0m jsonptr v0.7.1
[1m[92m   Compiling[0m dotenvy v0.15.7
[1m[92m   Compiling[0m hyper-openssl v0.10.2
[1m[92m   Compiling[0m prost v0.13.5
[1m[92m   Compiling[0m idna_adapter v1.2.0
[1m[92m   Compiling[0m tap v1.0.1
[1m[92m   Compiling[0m cookie-factory v0.3.2
[1m[92m   Compiling[0m prost v0.12.6
[1m[92m   Compiling[0m idna v1.0.3
[1m[92m   Compiling[0m xmlparser v0.13.6
[1m[92m   Compiling[0m prost-types v0.13.5
[1m[92m   Compiling[0m prost-types v0.12.6
[1m[92m   Compiling[0m amq-protocol-types v10.0.1
[1m[92m   Compiling[0m wyz v0.5.1
[1m[92m   Compiling[0m json-patch v4.1.0
[1m[92m   Compiling[0m url v2.5.4
[1m[92m   Compiling[0m publicsuffix v2.3.0
[1m[92m   Compiling[0m jsonschema v0.38.1
[1m[92m   Compiling[0m aws-smithy-xml v0.60.15
[1m[92m   Compiling[0m rsa v0.9.10
[1m[92m   Compiling[0m macro_magic_macros v0.5.1
[1m[92m   Compiling[0m metrics-tracing-context v0.17.0
[1m[92m   Compiling[0m cookie_store v0.22.0
[1m[92m   Compiling[0m webbrowser v1.0.0
[1m[92m   Compiling[0m hickory-proto v0.25.2
[1m[92m   Compiling[0m typespec v0.10.1
[1m[92m   Compiling[0m crossterm v0.29.0
[1m[92m   Compiling[0m ed25519-dalek v2.2.0
[1m[92m   Compiling[0m proc-macro-crate v3.2.0
[1m[92m   Compiling[0m prost-build v0.12.6
[1m[92m   Compiling[0m prost-reflect v0.14.7
[1m[92m   Compiling[0m tokio-util v0.7.18
[1m[92m   Compiling[0m aws-smithy-async v1.2.14
[1m[92m   Compiling[0m domain v0.11.0
[1m[92m   Compiling[0m tokio-rustls v0.25.0
[1m[92m   Compiling[0m tokio-io-timeout v1.2.0
[1m[92m   Compiling[0m stream-cancel v0.8.2
[1m[92m   Compiling[0m arrow-array v56.2.0
[1m[92m   Compiling[0m backon v1.6.0
[1m[92m   Compiling[0m async-compat v0.2.5
[1m[92m   Compiling[0m ecdsa v0.16.9
[1m[92m   Compiling[0m primeorder v0.13.6
[1m[92m   Compiling[0m tonic-build v0.11.0
[1m[92m   Compiling[0m typespec_macros v0.9.1
[1m[92m   Compiling[0m enum-ordinalize-derive v4.3.2
[1m[92m   Compiling[0m lz4-sys v1.11.1+lz4-1.10.0
[1m[92m   Compiling[0m line-clipping v0.3.5
[1m[92m   Compiling[0m azure_core v0.30.1
[1m[92m   Compiling[0m pem v3.0.5
[1m[92m   Compiling[0m spin v0.9.8
[1m[92m   Compiling[0m proc-macro-hack v0.5.20+deprecated
[1m[92m   Compiling[0m minicbor v0.24.4
[1m[92m   Compiling[0m funty v2.0.0
[1m[92m   Compiling[0m platforms v1.1.0
[1m[92m   Compiling[0m mongocrypt-sys v0.1.4+1.12.0
[1m[92m   Compiling[0m fallible-iterator v0.2.0
[1m[92m   Compiling[0m h2 v0.4.13
[1m[92m   Compiling[0m h2 v0.3.26
[1m[92m   Compiling[0m tower v0.5.3
[1m[92m   Compiling[0m aws-smithy-types v1.4.6
[1m[92m   Compiling[0m tower v0.4.13
[1m[92m   Compiling[0m ratatui-widgets v0.3.0
[1m[92m   Compiling[0m ratatui-crossterm v0.1.0
[1m[92m   Compiling[0m num_enum_derive v0.7.3
[1m[92m   Compiling[0m amq-protocol-uri v10.0.1
[1m[92m   Compiling[0m prost-build v0.13.5
[1m[92m   Compiling[0m serde-aux v4.7.0
[1m[92m   Compiling[0m bitvec v1.0.1
[1m[92m   Compiling[0m postgres-protocol v0.6.10
[1m[92m   Compiling[0m bon v3.8.1
[1m[92m   Compiling[0m apache-avro v0.20.0
[1m[92m   Compiling[0m vector-core v0.1.0 (/build/source/lib/vector-core)
[1m[92m   Compiling[0m dnstap-parser v0.1.0 (/build/source/lib/vector-vrl/dnstap-parser)
[1m[92m   Compiling[0m prometheus-parser v0.1.0 (/build/source/lib/prometheus-parser)
[1m[92m   Compiling[0m enum-ordinalize v4.3.2
[1m[92m   Compiling[0m zstd-sys v2.0.16+zstd.1.5.7
[1m[92m   Compiling[0m async-rs v0.8.1
[1m[92m   Compiling[0m syslog_loose v0.23.0
[1m[92m   Compiling[0m serde_path_to_error v0.1.14
[1m[92m   Compiling[0m azure_core_macros v0.4.1
[1m[92m   Compiling[0m tokio-rustls v0.26.2
[1m[92m   Compiling[0m vector-api-client v0.2.0 (/build/source/lib/vector-api-client)
[1m[92m   Compiling[0m aws-smithy-runtime-api v1.11.6
[1m[92m   Compiling[0m aws-smithy-eventstream v0.60.20
[1m[92m   Compiling[0m aws-smithy-json v0.62.5
[1m[92m   Compiling[0m opentelemetry-proto v0.1.0 (/build/source/lib/opentelemetry-proto)
[1m[92m   Compiling[0m aws-smithy-query v0.60.13
[1m[92m   Compiling[0m greptime-proto v0.1.0 (https://github.com/GreptimeTeam/greptime-proto.git?tag=v0.9.0#396206c2)
[1m[92m   Compiling[0m sqlx-core v0.8.6
[1m[92m   Compiling[0m jsonpath-rust v1.0.4
[1m[92m   Compiling[0m derive_builder_core v0.20.0
[1m[92m   Compiling[0m serde_repr v0.1.17
[1m[92m   Compiling[0m strum_macros v0.25.3
[1m[92m   Compiling[0m tikv-jemalloc-sys v0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
[1m[92m   Compiling[0m rustc_version_runtime v0.3.0
[1m[92m   Compiling[0m phf_shared v0.13.1
[1m[92m   Compiling[0m tracing-core v0.2.0 (https://github.com/tokio-rs/tracing?rev=e0642d949891546a3bb7e47080365ee7274f05cd#e0642d94)
[1m[92m   Compiling[0m rdkafka-sys v4.10.0+2.12.1
[1m[92m   Compiling[0m core2 v0.4.0
[1m[92m   Compiling[0m secrecy v0.10.3
[1m[92m   Compiling[0m error-chain v0.12.4
[1m[92m   Compiling[0m amq-protocol v10.0.1
[1m[92m   Compiling[0m rle-decode-fast v1.0.3
[1m[92m   Compiling[0m heim-host v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m strum v0.25.0
[1m[92m   Compiling[0m spin v0.10.0
[1m[92m   Compiling[0m proc-macro-nested v0.1.7
[1m[92m   Compiling[0m tracing v0.2.0 (https://github.com/tokio-rs/tracing?rev=e0642d949891546a3bb7e47080365ee7274f05cd#e0642d94)
[1m[92m   Compiling[0m libflate_lz77 v2.2.0
[1m[92m   Compiling[0m arrow-select v56.2.0
[1m[92m   Compiling[0m arrow-arith v56.2.0
[1m[92m   Compiling[0m arrow-row v56.2.0
[1m[92m   Compiling[0m crc-fast v1.9.0
[1m[92m   Compiling[0m phf v0.13.1
[1m[92m   Compiling[0m num_enum v0.7.3
[1m[92m   Compiling[0m pulsar v6.7.1
[1m[92m   Compiling[0m ratatui v0.30.0
[1m[92m   Compiling[0m postgres-types v0.2.12
[1m[92m   Compiling[0m educe v0.6.0
[1m[92m   Compiling[0m loki-logproto v0.1.0 (/build/source/lib/loki-logproto)
[1m[92m   Compiling[0m derive_builder_macro v0.20.0
[1m[92m   Compiling[0m aws-smithy-http v0.63.6
[1m[92m   Compiling[0m aws-credential-types v1.2.14
[1m[92m   Compiling[0m aws-smithy-observability v0.2.6
[1m[92m   Compiling[0m bson v2.15.0
[1m[92m   Compiling[0m aws-sigv4 v1.4.2
[1m[92m   Compiling[0m p384 v0.13.0
[1m[92m   Compiling[0m p256 v0.13.2
[1m[92m   Compiling[0m macro_magic v0.5.1
[1m[92m   Compiling[0m hickory-proto v0.24.4
[1m[92m   Compiling[0m num-format v0.4.4
[1m[92m   Compiling[0m itertools v0.10.5
[1m[92m   Compiling[0m serde_plain v1.0.2
[1m[92m   Compiling[0m dnsmsg-parser v0.1.0 (/build/source/lib/dnsmsg-parser)
[1m[92m   Compiling[0m typed-builder-macro v0.20.1
[1m[92m   Compiling[0m typed-builder-macro v0.16.2
[1m[92m   Compiling[0m hyper v0.14.32
[1m[92m   Compiling[0m lru-cache v0.1.2
[1m[92m   Compiling[0m signatory v0.27.1
[1m[92m   Compiling[0m nix v0.31.2
[1m[92m   Compiling[0m inotify-sys v0.1.5
[1m[92m   Compiling[0m async-broadcast v0.7.1
[1m[92m   Compiling[0m arrow-cast v56.2.0
[1m[92m   Compiling[0m hyper v1.7.0
[1m[92m   Compiling[0m arrow-ipc v56.2.0
[1m[92m   Compiling[0m arrow-ord v56.2.0
[1m[92m   Compiling[0m arrow-string v56.2.0
[1m[92m   Compiling[0m sqlx-mysql v0.8.6
[1m[92m   Compiling[0m sqlx-postgres v0.8.6
[1m[92m   Compiling[0m rmp v0.8.15
[1m[92m   Compiling[0m macaddr v1.0.1
[1m[92m   Compiling[0m lapin v4.3.0
[1m[92m   Compiling[0m vrl v0.32.0
[1m[92m   Compiling[0m resolv-conf v0.7.5
[1m[92m   Compiling[0m humantime v2.3.0
[1m[92m   Compiling[0m convert_case v0.4.0
[1m[92m   Compiling[0m dary_heap v0.3.8
[1m[92m   Compiling[0m adler32 v1.2.0
[1m[92m   Compiling[0m match_cfg v0.1.0
[1m[92m   Compiling[0m hyper-openssl v0.9.2
[1m[92m   Compiling[0m colored v3.1.1
[1m[92m   Compiling[0m utf-8 v0.7.6
[1m[92m   Compiling[0m typetag v0.2.21
[1m[92m   Compiling[0m procfs v0.18.0
[1m[92m   Compiling[0m unit-prefix v0.5.2
[1m[92m   Compiling[0m simpl v0.1.0
[1m[92m   Compiling[0m tungstenite v0.20.1
[1m[92m   Compiling[0m hyper-util v0.1.17
[1m[92m   Compiling[0m derive_more v0.99.17
[1m[92m   Compiling[0m libflate v2.2.0
[1m[92m   Compiling[0m hostname v0.3.1
[1m[92m   Compiling[0m typed-builder v0.16.2
[1m[92m   Compiling[0m typed-builder v0.20.1
[1m[92m   Compiling[0m heim-net v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m aws-smithy-cbor v0.61.4
[1m[92m   Compiling[0m inotify v0.11.0
[1m[92m   Compiling[0m nkeys v0.4.5
[1m[92m   Compiling[0m heim-disk v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m heim-memory v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m mongocrypt v0.3.1
[1m[92m   Compiling[0m mlua v0.10.5
[1m[92m   Compiling[0m heim-cpu v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m mongodb-internal-macros v3.3.0
[1m[92m   Compiling[0m hickory-resolver v0.24.4
[1m[92m   Compiling[0m arr_macro_impl v0.2.1
[1m[92m   Compiling[0m derive_builder v0.20.0
[1m[92m   Compiling[0m aws-smithy-checksums v0.64.6
[1m[92m   Compiling[0m tokio-postgres v0.7.15
[1m[92m   Compiling[0m aws-smithy-compression v0.1.3
[1m[92m   Compiling[0m hyper-rustls v0.27.5
[1m[92m   Compiling[0m hyper-timeout v0.5.1
[1m[92m   Compiling[0m hyperlocal v0.9.1
[1m[92m   Compiling[0m tracing-futures v0.3.0 (https://github.com/tokio-rs/tracing?rev=e0642d949891546a3bb7e47080365ee7274f05cd#e0642d94)
[1m[92m   Compiling[0m bollard-stubs v1.52.1-rc.29.1.3
[1m[92m   Compiling[0m tokio-websockets v0.10.1
[1m[92m   Compiling[0m vector v0.55.0 (/build/source)
[1m[92m   Compiling[0m combine v4.6.6
[1m[92m   Compiling[0m flume v0.11.0
[1m[92m   Compiling[0m flume v0.12.0
[1m[92m   Compiling[0m arrow-json v56.2.0
[1m[92m   Compiling[0m tokio-retry v0.3.0
[1m[92m   Compiling[0m tryhard v0.5.2
[1m[92m   Compiling[0m deadpool-runtime v0.3.1
[1m[92m   Compiling[0m serde_nanos v0.1.3
[1m[92m   Compiling[0m erased-serde v0.4.0
[1m[92m   Compiling[0m quick-xml v0.37.4
[1m[92m   Compiling[0m typetag-impl v0.2.21
[1m[92m   Compiling[0m derive-where v1.6.0
[1m[92m   Compiling[0m enum_dispatch v0.3.13
[1m[92m   Compiling[0m newtype-uuid v1.3.2
[1m[92m   Compiling[0m procfs-core v0.18.0
[1m[92m   Compiling[0m pbkdf2 v0.11.0
[1m[92m   Compiling[0m arrow v56.2.0
[1m[92m   Compiling[0m num_cpus v1.16.0
[1m[92m   Compiling[0m rustls-pemfile v1.0.4
[1m[92m   Compiling[0m spinning_top v0.3.0
[1m[92m   Compiling[0m http-range-header v0.3.1
[1m[92m   Compiling[0m scoped-tls v1.0.1
[1m[92m   Compiling[0m nonzero_ext v0.3.0
[1m[92m   Compiling[0m notify-types v2.0.0
[1m[92m   Compiling[0m data-url v0.3.1
[1m[92m   Compiling[0m ipnetwork v0.21.1
[1m[92m   Compiling[0m web-time v1.1.0
[1m[92m   Compiling[0m bytemuck v1.21.0
[1m[92m   Compiling[0m hashbag v0.1.12
[1m[92m   Compiling[0m take_mut v0.2.2
[1m[92m   Compiling[0m murmur3 v0.5.2
[1m[92m   Compiling[0m maxminddb v0.27.3
[1m[92m   Compiling[0m governor v0.10.4
[1m[92m   Compiling[0m notify v8.2.0
[1m[92m   Compiling[0m bloomy v1.2.0
[1m[92m   Compiling[0m evmap v10.0.2
[1m[92m   Compiling[0m deadpool v0.13.0
[1m[92m   Compiling[0m roaring v0.11.3
[1m[92m   Compiling[0m sqlx-macros-core v0.8.6
[1m[92m   Compiling[0m quick-junit v0.6.0
[1m[92m   Compiling[0m async-nats v0.46.0
[1m[92m   Compiling[0m hyper-timeout v0.4.1
[1m[92m   Compiling[0m aws-smithy-http-client v1.1.12
[1m[92m   Compiling[0m warp v0.3.7
[1m[92m   Compiling[0m rumqttc v0.24.0
[1m[92m   Compiling[0m syslog v6.1.1
[1m[92m   Compiling[0m aws-smithy-runtime v1.10.3
[1m[92m   Compiling[0m mongodb v3.3.0
[1m[92m   Compiling[0m arr_macro v0.2.1
[1m[92m   Compiling[0m tikv-jemallocator v0.6.1
[1m[92m   Compiling[0m tracing-tower v0.1.0 (https://github.com/tokio-rs/tracing?rev=e0642d949891546a3bb7e47080365ee7274f05cd#e0642d94)
[1m[92m   Compiling[0m heim v0.1.0-rc.1 (https://github.com/vectordotdev/heim.git?branch=update-deps#b62e0420)
[1m[92m   Compiling[0m tokio-tungstenite v0.20.1
[1m[92m   Compiling[0m apache-avro v0.16.0
[1m[92m   Compiling[0m rmpv v1.3.1
[1m[92m   Compiling[0m rmp-serde v1.3.1
[1m[92m   Compiling[0m tracing-limit v0.1.0 (/build/source/lib/tracing-limit)
[1m[92m   Compiling[0m http-serde v1.1.3
[1m[92m   Compiling[0m fakedata v0.1.0 (/build/source/lib/fakedata)
[1m[92m   Compiling[0m kube-core v3.0.1
[1m[92m   Compiling[0m clap_complete v4.5.66
[1m[92m   Compiling[0m tracing-futures v0.2.5
[1m[92m   Compiling[0m evmap-derive v0.2.0
[1m[92m   Compiling[0m serde-toml-merge v0.3.11
[1m[92m   Compiling[0m rand_distr v0.5.1
[1m[92m   Compiling[0m listenfd v1.0.2
[1m[92m   Compiling[0m sysinfo v0.37.2
[1m[92m   Compiling[0m bytesize v2.3.1
[1m[92m   Compiling[0m hash_hasher v2.0.4
[1m[92m   Compiling[0m sqlx-macros v0.8.6
[1m[92m   Compiling[0m lz4 v1.28.1
[1m[92m   Compiling[0m aws-runtime v1.7.2
[1m[92m   Compiling[0m sqlx v0.8.6
[1m[92m   Compiling[0m aws-sdk-sts v1.97.0
[1m[92m   Compiling[0m aws-sdk-ssooidc v1.95.0
[1m[92m   Compiling[0m aws-sdk-sso v1.93.0
[1m[92m   Compiling[0m aws-sdk-cloudwatchlogs v1.116.0
[1m[92m   Compiling[0m aws-sdk-sqs v1.93.0
[1m[92m   Compiling[0m aws-sdk-kinesis v1.99.0
[1m[92m   Compiling[0m aws-sdk-sns v1.94.0
[1m[92m   Compiling[0m aws-sdk-secretsmanager v1.99.0
[1m[92m   Compiling[0m aws-sdk-s3 v1.125.0
[1m[92m   Compiling[0m aws-sdk-firehose v1.101.0
[1m[92m   Compiling[0m aws-sdk-kms v1.99.0
[1m[92m   Compiling[0m aws-sdk-cloudwatch v1.102.0
[1m[92m   Compiling[0m aws-config v1.8.13
[1m[92m   Compiling[0m bollard v0.20.2
[1m[92m   Compiling[0m zstd v0.13.2
[1m[92m   Compiling[0m zstd v0.12.4
[1m[92m   Compiling[0m tonic v0.11.0
[1m[92m   Compiling[0m compression-codecs v0.4.37
[1m[92m   Compiling[0m async-compression v0.4.41
[1m[92m   Compiling[0m tower-http v0.6.8
[1m[92m   Compiling[0m tower-http v0.4.4
[1m[92m   Compiling[0m tonic-health v0.11.0
[1m[92m   Compiling[0m tonic-reflection v0.11.0
[1m[92m   Compiling[0m rdkafka v0.39.0
[1m[92m   Compiling[0m smpl_jwt v0.8.0
[1m[92m   Compiling[0m hyper-proxy v0.9.1
[1m[92m   Compiling[0m postgres-openssl v0.5.2
[1m[92m   Compiling[0m tokio-native-tls v0.3.1
[1m[92m   Compiling[0m async-native-tls v0.5.0
[1m[92m   Compiling[0m kube-client v3.0.1
[1m[92m   Compiling[0m hyper-tls v0.6.0
[1m[92m   Compiling[0m hyper-tls v0.5.0
[1m[92m   Compiling[0m redis v0.32.5
[1m[92m   Compiling[0m tcp-stream v0.34.2
[1m[92m   Compiling[0m reqwest v0.12.28
[1m[92m   Compiling[0m reqwest v0.11.26
[1m[92m   Compiling[0m amq-protocol-tcp v10.0.1
[1m[92m   Compiling[0m greptimedb-ingester v0.1.0 (https://github.com/GreptimeTeam/greptimedb-ingester-rust?rev=f7243393808640f5123b0d5b7b798da591a4df6e#f7243393)
[1m[92m   Compiling[0m reqwest-middleware v0.4.2
[1m[92m   Compiling[0m typespec_client_core v0.9.1
[1m[92m   Compiling[0m oauth2 v5.0.0
[1m[92m   Compiling[0m databend-client v0.28.2
[1m[92m   Compiling[0m goauth v0.16.0
[1m[92m   Compiling[0m opendal v0.54.0
[1m[92m   Compiling[0m reqwest-retry v0.8.0
[1m[92m   Compiling[0m kube-runtime v3.0.1
[1m[92m   Compiling[0m openidconnect v4.0.1
[1m[92m   Compiling[0m kube v3.0.1
[1m[92m   Compiling[0m azure_identity v0.30.0
[1m[92m   Compiling[0m azure_storage_blob v0.7.0
[1m[92m   Compiling[0m vector-config v0.1.0 (/build/source/lib/vector-config)
[1m[92m   Compiling[0m enrichment v0.1.0 (/build/source/lib/vector-vrl/enrichment)
[1m[91merror[0m[1m: a method with this name may be added to the standard library in the future[0m
   [1m[94m--> [0mlib/vector-config/src/schema/visitors/merge.rs:265:17
    [1m[94m|[0m
[1m[94m265[0m [1m[94m|[0m     destination.merge(source);
    [1m[94m|[0m                 [1m[91m^^^^^[0m
    [1m[94m|[0m
    [1m[94m= [0m[1mwarning[0m: once this associated item is added to the standard library, the ambiguity may cause an error or change in behavior!
    [1m[94m= [0m[1mnote[0m: for more information, see issue #48919 <https://github.com/rust-lang/rust/issues/48919>
    [1m[94m= [0m[1mhelp[0m: call with fully qualified syntax `Mergeable::merge(...)` to keep using the current method
[1m[92mnote[0m: the lint level is defined here
   [1m[94m--> [0mlib/vector-config/src/lib.rs:104:9
    [1m[94m|[0m
[1m[94m104[0m [1m[94m|[0m #![deny(warnings)]
    [1m[94m|[0m         [1m[92m^^^^^^^^[0m
    [1m[94m= [0m[1mnote[0m: `#[deny(unstable_name_collisions)]` implied by `#[deny(warnings)]`

[1m[91merror[0m: could not compile `vector-config` (lib) due to 1 previous error
[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
```
### Additional context

Think this is a new lint in Rust 1.95.0

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260515.d233902`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/asf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/asf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/asf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/asf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9vljvnpw3fs9nnlgvg5qrllna3hv70mc-lix-2.95.2/share`
 - nixpkgs: `/nix/store/77dbgds155bbz3vd3qywq1sii07i5ljs-source`

### Notify maintainers

@adamcstephens @thoughtpolice @happysalada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523507
