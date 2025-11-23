From: "soni801" <soni801@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: turbo-unwrapped
Date: Sun, 23 Nov 2025 15:56:15 +0000
Message-ID: <464302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464302
X-GitHub-Login: soni801
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- Try to build the package (it fails)
  - This will fail both using configuration.nix and nix-shell.
  - The easiest way to reproduce this is using `nix-shell` with the following command:
```zsh
nix-shell -p turbo-unwrapped -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314059402

### Relevant log output

```console
this derivation will be built:
  /nix/store/fvr80qksfy2k45hsji74q50a6qg8h2hm-turbo-unwrapped-2.5.8.drv
building '/nix/store/fvr80qksfy2k45hsji74q50a6qg8h2hm-turbo-unwrapped-2.5.8.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/hgfrm09x2b098z7csy1bz7afnx7715jy-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/turbo-unwrapped-2.5.8-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Executing cargoBuildHook
cargoBuildHook flags: -j 24 --target x86_64-unknown-linux-gnu --offline --profile release --package turbo
   Compiling proc-macro2 v1.0.85
   Compiling unicode-ident v1.0.11
   Compiling libc v0.2.172
   Compiling cfg-if v1.0.0
   Compiling autocfg v1.1.0
   Compiling serde v1.0.210
   Compiling version_check v0.9.4
   Compiling once_cell v1.19.0
   Compiling log v0.4.20
   Compiling memchr v2.6.3
   Compiling pin-project-lite v0.2.14
   Compiling itoa v1.0.9
   Compiling zerocopy v0.7.32
   Compiling allocator-api2 v0.2.16
   Compiling scopeguard v1.2.0
   Compiling smallvec v1.13.1
   Compiling parking_lot_core v0.9.8
   Compiling equivalent v1.0.1
   Compiling syn v1.0.109
   Compiling thiserror v1.0.63
   Compiling futures-core v0.3.30
   Compiling ryu v1.0.15
   Compiling bitflags v2.5.0
   Compiling pin-utils v0.1.0
   Compiling serde_json v1.0.117
   Compiling futures-sink v0.3.30
   Compiling hashbrown v0.12.3
   Compiling futures-io v0.3.30
   Compiling futures-task v0.3.30
   Compiling unicode-width v0.1.13
   Compiling crossbeam-utils v0.8.20
   Compiling futures-channel v0.3.30
   Compiling tracing-core v0.1.32
   Compiling fnv v1.0.7
   Compiling shlex v1.3.0
   Compiling unicode-segmentation v1.10.1
   Compiling rustc-hash v1.1.0
   Compiling object v0.36.7
   Compiling ahash v0.8.9
   Compiling proc-macro-error-attr v1.0.4
   Compiling proc-macro-error v1.0.4
   Compiling gimli v0.31.1
   Compiling adler2 v2.0.0
   Compiling lock_api v0.4.10
   Compiling slab v0.4.9
   Compiling rustc-demangle v0.1.24
   Compiling rustversion v1.0.14
   Compiling either v1.13.0
   Compiling miniz_oxide v0.8.3
   Compiling memoffset v0.8.0
   Compiling termcolor v1.2.0
   Compiling regex-syntax v0.8.3
   Compiling httparse v1.8.0
   Compiling schemars v0.8.16
   Compiling rustix v0.38.31
   Compiling countme v3.0.1
   Compiling percent-encoding v2.3.0
   Compiling indexmap v1.9.3
   Compiling json-strip-comments v1.0.2
   Compiling similar v2.5.0
   Compiling quote v1.0.36
   Compiling hashbrown v0.14.5
   Compiling aho-corasick v1.1.2
   Compiling simdutf8 v0.1.4
   Compiling ppv-lite86 v0.2.17
   Compiling dyn-clone v1.0.11
   Compiling linux-raw-sys v0.4.13
   Compiling rustc-hash v2.0.0
   Compiling syn v2.0.87
   Compiling dunce v1.0.4
   Compiling form_urlencoded v1.2.0
   Compiling tower-service v0.3.3
   Compiling biome_diagnostics_categories v0.5.7
   Compiling tinyvec_macros v0.1.1
   Compiling jobserver v0.1.32
   Compiling tinyvec v1.6.0
   Compiling subtle v2.5.0
   Compiling drop_bomb v0.1.5
   Compiling cc v1.2.1
   Compiling tower-layer v0.3.3
   Compiling unicode-bidi v0.3.13
   Compiling unicode-bom v2.0.3
   Compiling biome_unicode_table v0.5.7
   Compiling num-traits v0.2.19
   Compiling try-lock v0.2.4
   Compiling owo-colors v4.1.0
   Compiling httpdate v1.0.2
   Compiling want v0.3.0
   Compiling typenum v1.16.0
   Compiling minimal-lexical v0.2.1
   Compiling generic-array v0.14.7
   Compiling mime v0.3.17
   Compiling is_ci v1.2.0
   Compiling same-file v1.0.6
   Compiling unicode-linebreak v0.1.5
   Compiling biome_string_case v0.5.7
   Compiling supports-color v3.0.2
   Compiling walkdir v2.5.0
   Compiling nom v7.1.3
   Compiling supports-hyperlinks v3.1.0
   Compiling textwrap v0.16.1
   Compiling supports-unicode v3.0.0
   Compiling unicode-xid v0.2.4
   Compiling const_format_proc_macros v0.2.29
   Compiling atomic-waker v1.1.0
   Compiling camino v1.1.6
   Compiling itertools v0.11.0
   Compiling spin v0.9.8
   Compiling unicode-normalization v0.1.22
   Compiling ucd-trie v0.1.6
   Compiling lazy_static v1.4.0
   Compiling fs-err v2.9.0
   Compiling parking_lot v0.12.1
   Compiling signal-hook-registry v1.4.1
   Compiling mio v1.0.1
   Compiling socket2 v0.5.6
   Compiling getrandom v0.2.10
   Compiling regex-automata v0.4.6
   Compiling dashmap v6.1.0
   Compiling idna v0.4.0
   Compiling rand_core v0.6.4
   Compiling const_format v0.2.30
   Compiling path-clean v1.0.1
   Compiling addr2line v0.24.2
   Compiling rand_chacha v0.3.1
   Compiling heck v0.5.0
   Compiling url v2.4.1
   Compiling memoffset v0.9.0
   Compiling sync_wrapper v1.0.1
   Compiling rand v0.8.5
   Compiling ring v0.17.7
   Compiling crossbeam-epoch v0.9.15
   Compiling rustls-pki-types v1.10.0
   Compiling static_assertions v1.1.0
   Compiling cpufeatures v0.2.9
   Compiling zeroize v1.8.1
   Compiling bitflags v1.3.2
   Compiling crypto-common v0.1.6
   Compiling block-buffer v0.10.4
   Compiling pkg-config v0.3.26
   Compiling base64 v0.22.1
   Compiling digest v0.10.7
   Compiling untrusted v0.9.0
   Compiling utf8parse v0.2.1
   Compiling pori v0.0.0
   Compiling signal-hook v0.3.17
   Compiling terminal_size v0.4.1
   Compiling sha1 v0.10.6
   Compiling utf-8 v0.7.6
   Compiling data-encoding v2.6.0
   Compiling crossbeam-deque v0.8.3
   Compiling serde_derive_internals v0.26.0
   Compiling rustls v0.23.16
   Compiling mio v0.8.11
   Compiling iana-time-zone v0.1.57
   Compiling strsim v0.11.1
   Compiling crunchy v0.2.4
   Compiling ident_case v1.0.1
   Compiling rayon-core v1.12.1
   Compiling rustls-pemfile v2.2.0
   Compiling thread_local v1.1.7
   Compiling openssl-probe v0.1.5
   Compiling tiny-keccak v2.0.2
   Compiling anyhow v1.0.82
   Compiling semver-parser v0.7.0
   Compiling rustls-native-certs v0.8.0
   Compiling webpki-roots v0.26.6
   Compiling itertools v0.10.5
   Compiling semver v0.9.0
   Compiling signal-hook-mio v0.2.3
   Compiling memoffset v0.7.1
   Compiling siphasher v0.3.11
   Compiling paste v1.0.14
   Compiling fastrand v2.1.0
   Compiling byteorder v1.4.3
   Compiling toml_datetime v0.6.6
   Compiling winnow v0.5.40
   Compiling sync_wrapper v0.1.2
   Compiling darling_core v0.20.10
   Compiling backtrace v0.3.74
   Compiling phf_shared v0.11.2
   Compiling tempfile v3.12.0
   Compiling rustc_version v0.2.3
   Compiling console v0.15.7
   Compiling rayon v1.10.0
   Compiling which v4.4.0
   Compiling convert_case v0.6.0
   Compiling castaway v0.2.2
   Compiling axum-core v0.4.3
   Compiling multer v3.1.0
   Compiling matchit v0.7.0
   Compiling ipnet v2.7.1
   Compiling base64 v0.21.4
   Compiling compact_str v0.7.1
   Compiling const-random-macro v0.1.16
   Compiling regex v1.10.4
   Compiling backtrace-ext v0.2.1
   Compiling schemars_derive v0.8.16
   Compiling biome_markup v0.5.7
   Compiling biome_diagnostics_macros v0.5.7
   Compiling biome_deserialize_macros v0.6.0
   Compiling Inflector v0.11.4
   Compiling stability v0.1.1
   Compiling biome_deserialize_macros v0.5.7
   Compiling phf_generator v0.11.2
   Compiling rustc_version_runtime v0.2.1
   Compiling crossterm v0.27.0
   Compiling lru v0.12.2
   Compiling axum v0.7.5
   Compiling itertools v0.12.0
   Compiling encoding_rs v0.8.32
   Compiling indoc v2.0.1
   Compiling ascii_utils v0.9.3
   Compiling shell-words v1.1.0
   Compiling stable_deref_trait v1.2.0
   Compiling semver v1.0.23
   Compiling portable-atomic v0.3.19
   Compiling getrandom v0.3.2
   Compiling cassowary v0.3.0
   Compiling fast_chemail v0.9.6
   Compiling nix v0.26.2
   Compiling const-random v0.1.18
   Compiling swc_macros_common v0.3.13
   Compiling atty v0.2.14
   Compiling serde_derive v1.0.210
   Compiling tracing-attributes v0.1.27
   Compiling thiserror-impl v1.0.63
   Compiling futures-macro v0.3.30
   Compiling tokio-macros v2.5.0
   Compiling bpaf_derive v0.5.7
   Compiling pin-project-internal v1.1.5
   Compiling miette-derive v7.5.0
   Compiling async-trait v0.1.81
   Compiling strum_macros v0.26.4
   Compiling async-stream-impl v0.3.5
   Compiling phf_macros v0.11.2
   Compiling vte_generate_state_changes v0.1.1
   Compiling darling_macro v0.20.10
   Compiling new_debug_unreachable v1.0.6
   Compiling fixedbitset v0.4.2
   Compiling path-slash v0.2.1
   Compiling arrayvec v0.7.4
   Compiling async-stream v0.3.5
   Compiling futures-util v0.3.30
   Compiling futures-timer v3.0.3
   Compiling static_assertions_next v1.1.2
   Compiling darling v0.20.10
   Compiling vte v0.11.1
   Compiling dlv-list v0.5.2
   Compiling bpaf v0.9.8
   Compiling phf v0.11.2
   Compiling tracing v0.1.40
   Compiling wax v0.6.0 (/build/source/crates/turborepo-wax)
   Compiling pest v2.7.11
   Compiling ptr_meta_derive v0.1.4
   Compiling fuzzy-matcher v0.3.7
   Compiling miette v7.5.0
   Compiling pin-project v1.1.5
   Compiling libz-sys v1.1.8
   Compiling number_prefix v0.4.0
   Compiling unsafe-libyaml v0.2.11
   Compiling indicatif v0.17.3
   Compiling dialoguer v0.11.0
   Compiling ordered-multimap v0.7.3
   Compiling ptr_meta v0.1.4
   Compiling rand_core v0.9.3
   Compiling lazy-regex-proc_macros v2.4.1
   Compiling zstd-sys v2.0.10+zstd.1.5.6
   Compiling anstyle-parse v0.2.1
   Compiling uuid v1.5.0
   Compiling num-integer v0.1.46
   Compiling dirs-sys-next v0.1.2
   Compiling strum v0.26.3
   Compiling bumpalo v3.16.0
   Compiling ratatui v0.26.1
   Compiling thiserror v2.0.12
   Compiling prettyplease v0.1.25
   Compiling colorchoice v1.0.0
   Compiling pest_meta v2.7.9
   Compiling regex-syntax v0.6.29
   Compiling anstyle v1.0.8
   Compiling anstyle-query v1.0.0
   Compiling scoped-tls v1.0.1
   Compiling bytecount v0.6.3
   Compiling lazy-regex v2.5.0
   Compiling better_scoped_tls v0.1.1
   Compiling prost-derive v0.11.8
   Compiling anstream v0.6.13
   Compiling dirs-next v2.0.0
   Compiling rust-ini v0.20.0
   Compiling rand_chacha v0.9.0
   Compiling swc_visit v0.6.2
   Compiling ast_node v0.9.9
   Compiling from_variant v0.1.9
   Compiling thiserror-impl v2.0.12
   Compiling pest_generator v2.7.9
   Compiling swc_eq_ignore_macros v0.1.4
   Compiling bstr v1.8.0
   Compiling libgit2-sys v0.18.0+1.9.0
   Compiling sha2 v0.10.8
   Compiling psm v0.1.24
   Compiling memoffset v0.6.5
   Compiling futures-executor v0.3.30
   Compiling overload v0.1.1
   Compiling async-once-cell v0.5.3
   Compiling nu-ansi-term v0.46.0
   Compiling futures v0.3.30
   Compiling pest_derive v2.7.9
   Compiling rand v0.9.1
   Compiling string_enum v0.4.4
   Compiling globset v0.4.14
   Compiling is-macro v0.3.6
   Compiling stacker v0.1.17
   Compiling filetime v0.2.22
   Compiling regex-automata v0.1.10
   Compiling tui-term v0.1.9
   Compiling termios v0.2.2
   Compiling serial-core v0.4.0
   Compiling turborepo-vt100 v0.15.2 (/build/source/crates/turborepo-vt100)
   Compiling ioctl-rs v0.1.6
   Compiling sharded-slab v0.1.4
   Compiling axum-core v0.3.3
   Compiling tracing-log v0.2.0
   Compiling smartstring v1.0.1
   Compiling clap_lex v0.7.4
   Compiling unicode-id-start v1.2.0
   Compiling powerfmt v0.2.0
   Compiling zstd-safe v6.0.5+zstd.1.5.4
   Compiling heck v0.4.1
   Compiling option-ext v0.2.0
   Compiling cfg_aliases v0.1.1
   Compiling erased-serde v0.3.25
   Compiling multimap v0.8.3
   Compiling hex v0.4.3
   Compiling pathdiff v0.2.1
   Compiling nix v0.28.0
   Compiling dirs-sys v0.4.1
   Compiling deranged v0.3.9
   Compiling clap_builder v4.5.27
   Compiling serial-unix v0.4.0
   Compiling ignore v0.4.22
   Compiling clap_derive v4.5.24
   Compiling dirs-sys v0.3.7
   Compiling seize v0.5.0
   Compiling inotify-sys v0.1.5
   Compiling axum v0.6.12
   Compiling matchers v0.1.0
   Compiling crossbeam-channel v0.5.13
   Compiling tracing-subscriber v0.3.18
   Compiling num-conv v0.1.0
   Compiling capnp v0.18.1
   Compiling libm v0.2.6
   Compiling time-core v0.1.2
   Compiling indexmap v2.2.6
   Compiling bytes v1.10.1
   Compiling time v0.3.36
   Compiling papaya v0.2.0
   Compiling dirs v4.0.0
   Compiling inotify v0.9.6
   Compiling biome_text_size v0.5.7
   Compiling biome_text_edit v0.5.7
   Compiling serde_urlencoded v0.7.1
   Compiling chrono v0.4.38
   Compiling toml_edit v0.21.1
   Compiling serde_path_to_error v0.1.16
   Compiling biome_rowan v0.5.7
   Compiling rustls-webpki v0.102.8
   Compiling async-graphql-value v7.0.17
   Compiling triomphe v0.1.13
   Compiling tokio v1.45.0
   Compiling http v1.1.0
   Compiling http v0.2.11
   Compiling async-graphql-parser v7.0.17
   Compiling petgraph v0.6.5
   Compiling hstr v0.2.12
   Compiling serde_yaml v0.9.29
   Compiling swc_atoms v0.6.7
   Compiling proc-macro-crate v3.1.0
   Compiling http-body v1.0.1
   Compiling http-body-util v0.1.2
   Compiling oxc_resolver v1.12.0
   Compiling biome_json_syntax v0.5.7
   Compiling tungstenite v0.21.0
   Compiling turborepo-ci v0.1.0 (/build/source/crates/turborepo-ci)
   Compiling biome_json_factory v0.5.7
   Compiling handlebars v5.1.2
   Compiling turborepo-vercel-api v0.1.0 (/build/source/crates/turborepo-vercel-api)
   Compiling http-body v0.4.5
   Compiling swc_allocator v0.1.8
   Compiling node-semver v2.2.0
   Compiling num-bigint v0.4.6
   Compiling async-graphql-derive v7.0.17
   Compiling prost v0.11.8
   Compiling biome_console v0.5.7
   Compiling config v0.13.4
   Compiling tungstenite v0.26.2
   Compiling prost-types v0.11.8
   Compiling serde_spanned v0.6.6
   Compiling axum-core v0.5.2
   Compiling biome_diagnostics v0.5.7
   Compiling toml_edit v0.22.15
   Compiling clap v4.5.27
   Compiling capnpc v0.18.0
   Compiling prost-derive v0.12.3
   Compiling serial v0.4.0
   Compiling swc_common v0.37.5
   Compiling prost-build v0.11.8
   Compiling directories v5.0.1
   Compiling biome_parser v0.5.7
   Compiling biome_suppression v0.5.7
   Compiling nix v0.25.1
   Compiling tonic-build v0.8.4
   Compiling filedescriptor v0.8.2
   Compiling biome_json_parser v0.5.7
   Compiling xattr v1.3.1
   Compiling nibble_vec v0.1.0
   Compiling match_cfg v0.1.0
   Compiling struct_iterable_internal v0.1.1
   Compiling turborepo-filewatch v0.1.0 (/build/source/crates/turborepo-filewatch)
   Compiling matchit v0.8.4
   Compiling biome_deserialize v0.6.0
   Compiling biome_deserialize v0.5.7
   Compiling downcast-rs v1.2.0
   Compiling typed-arena v2.0.2
   Compiling endian-type v0.1.2
   Compiling port_scanner v0.1.5
   Compiling prost v0.12.3
   Compiling radix_trie v0.2.1
   Compiling turborepo-lib v0.1.0 (/build/source/crates/turborepo-lib)
   Compiling struct_iterable_derive v0.1.0
   Compiling hostname v0.3.1
   Compiling tokio-util v0.7.10
   Compiling tokio-stream v0.1.15
   Compiling turborepo-unescape v0.1.0 (/build/source/crates/turborepo-unescape)
   Compiling tokio-rustls v0.26.0
   Compiling tokio-tungstenite v0.21.0
   Compiling biome_formatter v0.5.7
   Compiling turborepo-errors v0.1.0 (/build/source/crates/turborepo-errors)
   Compiling turborepo-graph-utils v0.1.0 (/build/source/crates/turborepo-graph-utils)
   Compiling turbopath v0.1.0 (/build/source/crates/turborepo-paths)
   Compiling tokio-tungstenite v0.26.2
   Compiling tower v0.5.2
   Compiling swc_ecma_ast v0.118.2
   Compiling tokio-io-timeout v1.2.0
   Compiling tar v0.4.40
   Compiling toml v0.8.14
   Compiling globwalk v0.1.0 (/build/source/crates/turborepo-globwalk)
   Compiling turborepo-dirs v0.1.0 (/build/source/crates/turborepo-dirs)
   Compiling oxc_resolver v4.2.0
   Compiling tower v0.4.13
   Compiling h2 v0.4.5
   Compiling h2 v0.3.24
   Compiling notify v6.1.1
   Compiling os_info v3.8.2
   Compiling webbrowser v0.8.8
   Compiling merge_derive v0.1.0
   Compiling biome_json_formatter v0.5.7
   Compiling hmac v0.12.1
   Compiling num_cpus v1.16.0
   Compiling os_str_bytes v6.5.0
   Compiling portable-pty v0.8.1
   Compiling turborepo-lockfiles v0.1.0 (/build/source/crates/turborepo-lockfiles)
   Compiling build-target v0.4.0
   Compiling base-encode v0.3.1
   Compiling struct_iterable v0.1.1
   Compiling turbo v0.1.0 (/build/source/crates/turborepo)
   Compiling turborepo-process v0.1.0 (/build/source/crates/turborepo-process)
   Compiling svix-ksuid v0.7.0
   Compiling merge v0.1.0
   Compiling tiny-gradient v0.1.0
   Compiling ctrlc v3.4.4
   Compiling human-panic v1.2.3
   Compiling turborepo-microfrontends v0.1.0 (/build/source/crates/turborepo-microfrontends)
   Compiling turborepo-fs v0.1.0 (/build/source/crates/turborepo-fs)
   Compiling command-group v2.1.0
warning: struct `ShutdownFailed` is never constructed
  --> crates/turborepo-process/src/child.rs:64:12
   |
64 | pub struct ShutdownFailed;
   |            ^^^^^^^^^^^^^^
   |
   = note: `#[warn(dead_code)]` on by default

   Compiling turborepo-signals v0.1.0 (/build/source/crates/turborepo-signals)
   Compiling clap_complete v4.5.24
   Compiling tower-http v0.5.2
   Compiling tracing-chrome v0.7.1
   Compiling tracing-appender v0.2.2
   Compiling sysinfo v0.27.8
   Compiling async-graphql v7.0.17
   Compiling pidlock v0.1.4 (/build/source/crates/turborepo-pidlock)
   Compiling derive_setters v0.1.6
   Compiling crossterm v0.26.1
   Compiling twox-hash v1.6.3
   Compiling shared_child v1.0.0
   Compiling tabwriter v1.3.0
   Compiling uds_windows v1.0.2
   Compiling owo-colors v3.5.0
   Compiling human_format v1.1.0
   Compiling jsonc-parser v0.21.0
   Compiling capnp v0.17.2
   Compiling humantime v2.1.0
   Compiling go-parse-duration v0.1.1
   Compiling turborepo-fixed-map v0.1.0 (/build/source/crates/turborepo-fixed-map)
   Compiling turborepo-repository v0.1.0 (/build/source/crates/turborepo-repository)
   Compiling hyper v1.4.1
warning: `turborepo-process` (lib) generated 1 warning
   Compiling hyper v0.14.28
   Compiling hyper-util v0.1.7
   Compiling turborepo-task-id v0.1.0 (/build/source/crates/turborepo-task-id)
   Compiling turborepo-frameworks v0.1.0 (/build/source/crates/turborepo-frameworks)
   Compiling swc_ecma_visit v0.104.8
   Compiling hyper-rustls v0.27.3
   Compiling axum v0.8.4
   Compiling reqwest v0.12.9
   Compiling axum-server v0.7.1
   Compiling swc_ecma_parser v0.149.1
   Compiling hyper-timeout v0.4.1
   Compiling turborepo-api-client v0.1.0 (/build/source/crates/turborepo-api-client)
   Compiling update-informer v1.1.0 (https://github.com/nicholaslyang/update-informer.git#7a78e90e)
   Compiling turborepo-ui v0.1.0 (/build/source/crates/turborepo-ui)
   Compiling turborepo-vercel-api-mock v0.1.0 (/build/source/crates/turborepo-vercel-api-mock)
   Compiling tonic v0.11.0
   Compiling turborepo-analytics v0.1.0 (/build/source/crates/turborepo-analytics)
   Compiling turbo-updater v0.1.0 (/build/source/crates/turborepo-updater)
   Compiling async-graphql-axum v7.0.16
   Compiling turborepo-telemetry v0.1.0 (/build/source/crates/turborepo-telemetry)
   Compiling turborepo-env v0.1.0 (/build/source/crates/turborepo-env)
   Compiling turborepo-auth v0.1.0 (/build/source/crates/turborepo-auth)
   Compiling turbo-trace v0.1.0 (/build/source/crates/turbo-trace)
   Compiling zstd v0.12.3+zstd.1.5.2
   Compiling turborepo-cache v0.1.0 (/build/source/crates/turborepo-cache)
   Compiling git2 v0.20.0
   Compiling turborepo-scm v0.1.0 (/build/source/crates/turborepo-scm)
error: let chains are only allowed in Rust 2024 or later
   --> crates/turborepo-lib/src/engine/builder.rs:735:24
    |
735 |                     if let Some((span, text)) = read_req.required()
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

error: let chains are only allowed in Rust 2024 or later
   --> crates/turborepo-lib/src/turbo_json/validator.rs:101:8
    |
101 |     if let Some(package_name) = turbo_json.extends.first()
    |        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

warning: the feature `let_chains` has been stable since 1.88.0 and no longer requires an attribute to enable
 --> crates/turborepo-lib/src/lib.rs:7:12
  |
7 | #![feature(let_chains)]
  |            ^^^^^^^^^^
  |
  = note: `#[warn(stable_features)]` on by default

warning: `turborepo-lib` (lib) generated 1 warning
error: could not compile `turborepo-lib` (lib) due to 2 previous errors; 1 warning emitted
error: Cannot build '/nix/store/fvr80qksfy2k45hsji74q50a6qg8h2hm-turbo-unwrapped-2.5.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/7l6x2h6s8k876s4s69s6rfdks3a07fdj-turbo-unwrapped-2.5.8
       Last 25 log lines:
       >    Compiling turborepo-cache v0.1.0 (/build/source/crates/turborepo-cache)
       >    Compiling git2 v0.20.0
       >    Compiling turborepo-scm v0.1.0 (/build/source/crates/turborepo-scm)
       > error: let chains are only allowed in Rust 2024 or later
       >    --> crates/turborepo-lib/src/engine/builder.rs:735:24
       >     |
       > 735 |                     if let Some((span, text)) = read_req.required()
       >     |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > error: let chains are only allowed in Rust 2024 or later
       >    --> crates/turborepo-lib/src/turbo_json/validator.rs:101:8
       >     |
       > 101 |     if let Some(package_name) = turbo_json.extends.first()
       >     |        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > warning: the feature `let_chains` has been stable since 1.88.0 and no longer requires an attribute to enable
       >  --> crates/turborepo-lib/src/lib.rs:7:12
       >   |
       > 7 | #![feature(let_chains)]
       >   |            ^^^^^^^^^^
       >   |
       >   = note: `#[warn(stable_features)]` on by default
       >
       > warning: `turborepo-lib` (lib) generated 1 warning
       > error: could not compile `turborepo-lib` (lib) due to 2 previous errors; 1 warning emitted
       For full logs, run:
         nix log /nix/store/fvr80qksfy2k45hsji74q50a6qg8h2hm-turbo-unwrapped-2.5.8.drv
```

### Additional context

I have previously e-mailed the package maintainers about this, but received no response.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`

### Notify maintainers

@dlip @getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464302
