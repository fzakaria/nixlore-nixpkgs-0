From: "arut-plus" <arut-plus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clipcat
Date: Fri, 29 Aug 2025 18:17:03 +0000
Message-ID: <438342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438342
X-GitHub-Login: arut-plus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Just updating packages:
```bash
nix flake update --flake ${HOME}/nixos
sudo nixos-rebuild switch --flake ${HOME}/nixos --show-trace --print-build-logs --verbose
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305741046

### Relevant log output
```console
copying path '/nix/store/gls2nh0k0n5lf2vm2hmsrjd5vrv8l14z-clipcat-0.21.0-vendor' from 'https://cache.nixos.org'...
building '/nix/store/hvph5z0q3fx862rgkj8jsm35z56iacfq-clipcat-0.21.0.drv'...
clipcat> Running phase: unpackPhase
clipcat> unpacking source archive /nix/store/3qff1ix01yzvr28h7y8h75xiybwlib5a-source
clipcat> source root is source
clipcat> Executing cargoSetupPostUnpackHook
clipcat> Finished cargoSetupPostUnpackHook
clipcat> Running phase: patchPhase
clipcat> Executing cargoSetupPostPatchHook
clipcat> Validating consistency between /build/source/Cargo.lock and /build/clipcat-0.21.0-vendor/Cargo.lock
clipcat> Finished cargoSetupPostPatchHook
clipcat> Running phase: updateAutotoolsGnuConfigScriptsPhase
clipcat> Running phase: configurePhase
clipcat> Running phase: buildPhase
clipcat> Executing cargoBuildHook
clipcat> cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
clipcat>    Compiling proc-macro2 v1.0.92
clipcat>    Compiling unicode-ident v1.0.14
clipcat>    Compiling libc v0.2.170
clipcat>    Compiling cfg-if v1.0.0
clipcat>    Compiling autocfg v1.4.0
clipcat>    Compiling log v0.4.22
clipcat>    Compiling pin-project-lite v0.2.15
clipcat>    Compiling once_cell v1.20.3
clipcat>    Compiling memchr v2.7.4
clipcat>    Compiling crossbeam-utils v0.8.21
clipcat>    Compiling shlex v1.3.0
clipcat>    Compiling futures-core v0.3.31
clipcat>    Compiling pkg-config v0.3.31
clipcat>    Compiling smallvec v1.13.2
clipcat>    Compiling serde v1.0.218
clipcat>    Compiling bytes v1.10.0
clipcat>    Compiling bitflags v2.6.0
clipcat>    Compiling futures-io v0.3.31
clipcat>    Compiling anyhow v1.0.95
clipcat>    Compiling itoa v1.0.14
clipcat>    Compiling tracing-core v0.1.33
clipcat>    Compiling fnv v1.0.7
clipcat>    Compiling stable_deref_trait v1.2.0
clipcat>    Compiling time-core v0.1.2
clipcat>    Compiling vcpkg v0.2.15
clipcat>    Compiling futures-sink v0.3.31
clipcat>    Compiling num-conv v0.1.0
clipcat>    Compiling equivalent v1.0.1
clipcat>    Compiling thiserror v1.0.69
clipcat>    Compiling hashbrown v0.15.2
clipcat>    Compiling slab v0.4.9
clipcat>    Compiling num-traits v0.2.19
clipcat>    Compiling pin-utils v0.1.0
clipcat>    Compiling rustix v0.38.42
clipcat>    Compiling minimal-lexical v0.2.1
clipcat>    Compiling futures-channel v0.3.31
clipcat>    Compiling futures-task v0.3.31
clipcat>    Compiling http v1.2.0
clipcat>    Compiling nom v7.1.3
clipcat>    Compiling linux-raw-sys v0.4.14
clipcat>    Compiling crossbeam-epoch v0.9.18
clipcat>    Compiling const_fn v0.4.10
clipcat>    Compiling quote v1.0.38
clipcat>    Compiling indexmap v2.7.0
clipcat>    Compiling jobserver v0.1.32
clipcat>    Compiling litemap v0.7.4
clipcat>    Compiling syn v2.0.95
clipcat>    Compiling writeable v0.5.5
clipcat>    Compiling crossbeam-deque v0.8.6
clipcat>    Compiling rayon-core v1.12.1
clipcat>    Compiling heck v0.5.0
clipcat>    Compiling cc v1.2.7
clipcat>    Compiling bitflags v1.3.2
clipcat>    Compiling simd-adler32 v0.3.7
clipcat>    Compiling icu_locid_transform_data v1.5.0
clipcat>    Compiling either v1.13.0
clipcat>    Compiling arrayvec v0.7.6
clipcat>    Compiling atomic-waker v1.1.2
clipcat>    Compiling icu_properties_data v1.5.0
clipcat>    Compiling adler2 v2.0.0
clipcat>    Compiling num-integer v0.1.46
clipcat>    Compiling miniz_oxide v0.8.2
clipcat>    Compiling typenum v1.17.0
clipcat>    Compiling write16 v1.0.0
clipcat>    Compiling fastrand v2.3.0
clipcat>    Compiling utf16_iter v1.0.5
clipcat>    Compiling version_check v0.9.5
clipcat>    Compiling utf8_iter v1.0.4
clipcat>    Compiling byteorder v1.5.0
clipcat>    Compiling icu_normalizer_data v1.5.0
clipcat>    Compiling rayon v1.10.0
clipcat>    Compiling signal-hook-registry v1.4.2
clipcat>    Compiling mio v1.0.3
clipcat>    Compiling socket2 v0.5.8
clipcat>    Compiling getrandom v0.2.15
clipcat>    Compiling generic-array v0.14.7
clipcat>    Compiling num-bigint v0.4.6
clipcat>    Compiling itertools v0.12.1
clipcat>    Compiling crc32fast v1.4.2
clipcat>    Compiling paste v1.0.15
clipcat>    Compiling unicode-xid v0.2.6
clipcat>    Compiling aligned-vec v0.5.0
clipcat>    Compiling built v0.7.5
clipcat>    Compiling parking v2.2.1
clipcat>    Compiling const_format_proc_macros v0.2.34
clipcat>    Compiling v_frame v0.3.8
clipcat>    Compiling flate2 v1.0.35
clipcat>    Compiling rand_core v0.6.4
clipcat>    Compiling rav1e v0.7.1
clipcat>    Compiling http-body v1.0.1
clipcat>    Compiling libz-sys v1.1.20
clipcat>    Compiling libgit2-sys v0.17.0+1.8.1
clipcat>    Compiling concurrent-queue v2.5.0
clipcat>    Compiling percent-encoding v2.3.1
clipcat>    Compiling tower-service v0.3.3
clipcat>    Compiling ident_case v1.0.1
clipcat>    Compiling syn v1.0.109
clipcat>    Compiling form_urlencoded v1.2.1
clipcat>    Compiling tz-rs v0.6.14
clipcat>    Compiling simd_helpers v0.1.0
clipcat>    Compiling aho-corasick v1.1.3
clipcat>    Compiling wayland-sys v0.31.5
clipcat>    Compiling libloading v0.8.6
clipcat>    Compiling httparse v1.9.5
clipcat>    Compiling num-rational v0.4.2
clipcat>    Compiling winnow v0.6.22
clipcat>    Compiling powerfmt v0.2.0
clipcat>    Compiling new_debug_unreachable v1.0.6
clipcat>    Compiling bitstream-io v2.6.0
clipcat>    Compiling mime v0.3.17
clipcat>    Compiling regex-syntax v0.8.5
clipcat>    Compiling weezl v0.1.8
clipcat>    Compiling av1-grain v0.2.3
clipcat>    Compiling quick-error v2.0.1
clipcat>    Compiling imgref v1.11.0
clipcat>    Compiling noop_proc_macro v0.3.0
clipcat>    Compiling loop9 v0.1.5
clipcat>    Compiling tzdb_data v0.1.3
clipcat>    Compiling deranged v0.3.11
clipcat>    Compiling dlib v0.5.2
clipcat>    Compiling event-listener v5.3.1
clipcat>    Compiling maybe-rayon v0.1.1
clipcat>    Compiling wayland-backend v0.3.7
clipcat>    Compiling avif-serialize v0.8.2
clipcat>    Compiling zune-inflate v0.2.54
clipcat>    Compiling fdeflate v0.3.7
clipcat>    Compiling synstructure v0.13.1
clipcat>    Compiling time-macros v0.2.19
clipcat>    Compiling half v2.4.1
clipcat>    Compiling num_threads v0.1.7
clipcat>    Compiling libm v0.2.11
clipcat>    Compiling try-lock v0.2.5
clipcat>    Compiling byteorder-lite v0.1.0
clipcat>    Compiling toml_datetime v0.6.8
clipcat>    Compiling jpeg-decoder v0.3.1
clipcat>    Compiling regex-automata v0.4.9
clipcat>    Compiling bytemuck v1.21.0
clipcat>    Compiling color_quant v1.1.0
clipcat>    Compiling bit_field v0.10.2
clipcat>    Compiling zune-core v0.4.12
clipcat>    Compiling iana-time-zone v0.1.61
clipcat>    Compiling tower-layer v0.3.3
clipcat>    Compiling lebe v0.5.2
clipcat>    Compiling rgb v0.8.50
clipcat>    Compiling zune-jpeg v0.4.14
clipcat>    Compiling tzdb v0.6.1
clipcat>    Compiling exr v1.73.0
clipcat>    Compiling tiff v0.9.1
clipcat>    Compiling quick-xml v0.36.2
clipcat>    Compiling qoi v0.4.1
clipcat>    Compiling image-webp v0.2.0
clipcat>    Compiling serde_derive v1.0.218
clipcat>    Compiling zerofrom-derive v0.1.5
clipcat>    Compiling yoke-derive v0.7.5
clipcat>    Compiling zerovec-derive v0.10.3
clipcat>    Compiling displaydoc v0.2.5
clipcat>    Compiling icu_provider_macros v1.5.0
clipcat>    Compiling tracing-attributes v0.1.28
clipcat>    Compiling tokio-macros v2.5.0
clipcat>    Compiling thiserror-impl v1.0.69
clipcat>    Compiling futures-macro v0.3.31
clipcat>    Compiling zerocopy-derive v0.7.35
clipcat>    Compiling zerofrom v0.1.5
clipcat>    Compiling yoke v0.7.5
clipcat>    Compiling zerovec v0.10.4
clipcat>    Compiling tokio v1.43.0
clipcat>    Compiling futures-util v0.3.31
clipcat>    Compiling zerocopy v0.7.35
clipcat>    Compiling profiling-procmacros v1.0.16
clipcat>    Compiling prost-derive v0.13.5
clipcat>    Compiling num-derive v0.4.2
clipcat>    Compiling arg_enum_proc_macro v0.3.4
clipcat>    Compiling tracing v0.1.41
clipcat>    Compiling tinystr v0.7.6
clipcat>    Compiling icu_collections v1.5.0
clipcat>    Compiling icu_locid v1.5.0
clipcat>    Compiling ppv-lite86 v0.2.20
clipcat>    Compiling profiling v1.0.16
clipcat>    Compiling regex v1.11.1
clipcat>    Compiling async-trait v0.1.86
clipcat>    Compiling enumflags2_derive v0.7.10
clipcat>    Compiling rand_chacha v0.3.1
clipcat>    Compiling icu_provider v1.5.0
clipcat>    Compiling rand v0.8.5
clipcat>    Compiling icu_locid_transform v1.5.0
clipcat>    Compiling snafu-derive v0.8.5
clipcat>    Compiling gif v0.13.1
clipcat>    Compiling toml_edit v0.22.22
clipcat>    Compiling icu_properties v1.5.1
clipcat>    Compiling want v0.3.1
clipcat>    Compiling time v0.3.37
clipcat>    Compiling png v0.17.16
clipcat>    Compiling event-listener-strategy v0.5.3
clipcat>    Compiling crypto-common v0.1.6
clipcat>    Compiling block-buffer v0.10.4
clipcat>    Compiling const_format v0.2.34
clipcat>    Compiling indexmap v1.9.3
clipcat>    Compiling scoped-tls v1.0.1
clipcat>    Compiling prettyplease v0.2.27
clipcat>    Compiling icu_normalizer v1.5.0
clipcat>    Compiling static_assertions v1.1.0
clipcat>    Compiling semver v1.0.25
clipcat>    Compiling downcast-rs v1.2.1
clipcat>    Compiling rustversion v1.0.19
clipcat>    Compiling httpdate v1.0.3
clipcat>    Compiling idna_adapter v1.2.0
clipcat>    Compiling idna v1.0.3
clipcat>    Compiling wayland-client v0.31.7
clipcat>    Compiling tokio-util v0.7.13
clipcat>    Compiling lazy_static v1.5.0
clipcat>    Compiling is_debug v1.0.2
clipcat>    Compiling option-ext v0.2.0
clipcat>    Compiling url v2.5.4
clipcat>    Compiling dirs-sys v0.4.1
clipcat>    Compiling prost v0.13.5
clipcat>    Compiling zvariant_utils v3.1.0
clipcat>    Compiling h2 v0.4.7
clipcat>    Compiling snafu v0.8.5
clipcat>    Compiling digest v0.10.7
clipcat>    Compiling proc-macro-crate v3.2.0
clipcat>    Compiling http-body-util v0.1.2
clipcat>    Compiling wayland-scanner v0.31.5
clipcat>    Compiling pin-project-internal v1.1.7
clipcat>    Compiling ravif v0.11.11
clipcat>    Compiling sync_wrapper v1.0.2
clipcat>    Compiling hashbrown v0.12.3
clipcat>    Compiling serde_json v1.0.139
clipcat>    Compiling cpufeatures v0.2.16
clipcat>    Compiling fixedbitset v0.4.2
clipcat>    Compiling ryu v1.0.18
clipcat>    Compiling image v0.25.5
clipcat>    Compiling pin-project v1.1.7
clipcat>    Compiling petgraph v0.6.5
clipcat>    Compiling sha2 v0.10.8
clipcat>    Compiling tempfile v3.15.0
clipcat>    Compiling humansize v2.1.3
clipcat>    Compiling zvariant_derive v5.4.0
clipcat>    Compiling prost-types v0.13.5
clipcat>    Compiling directories v5.0.1
clipcat>    Compiling futures-lite v2.6.0
clipcat>    Compiling multimap v0.10.0
clipcat>    Compiling utf8parse v0.2.2
clipcat>    Compiling axum-core v0.4.5
clipcat>    Compiling prost-build v0.13.5
clipcat>    Compiling hyper v1.5.2
clipcat>    Compiling serde_urlencoded v0.7.1
clipcat>    Compiling tower v0.5.2
clipcat>    Compiling serde_path_to_error v0.1.16
clipcat>    Compiling lock_api v0.4.12
clipcat>    Compiling memoffset v0.9.1
clipcat>    Compiling parking_lot_core v0.9.10
clipcat>    Compiling cfg_aliases v0.2.1
clipcat>    Compiling matchit v0.7.3
clipcat>    Compiling nix v0.29.0
clipcat>    Compiling tonic-build v0.12.3
clipcat>    Compiling async-lock v3.4.0
clipcat>    Compiling async-stream-impl v0.3.6
clipcat>    Compiling hyper-util v0.1.10
clipcat>    Compiling clipcat-base v0.21.0 (/build/source/crates/base)
clipcat> warning: lint `undefined_naked_function_abi` has been removed: converted into hard error, see PR #139001 <https://github.com/rust-lang/rust/issues/139001> for more information
clipcat>   |
clipcat>   = note: requested on the command line with `-D undefined_naked_function_abi`
clipcat>   = note: `#[warn(renamed_and_removed_lints)]` on by default
clipcat>
clipcat>    Compiling cfg_aliases v0.1.1
clipcat>    Compiling scopeguard v1.2.0
clipcat>    Compiling strsim v0.11.1
clipcat>    Compiling async-task v4.7.1
clipcat>    Compiling darling_core v0.20.10
clipcat>    Compiling nix v0.28.0
clipcat>    Compiling axum v0.7.9
clipcat>    Compiling hyper-timeout v0.5.2
clipcat>    Compiling clipcat-proto v0.21.0 (/build/source/crates/proto)
clipcat>    Compiling async-stream v0.3.6
clipcat>    Compiling anstyle-parse v0.2.6
clipcat>    Compiling tower v0.4.13
clipcat> warning: `clipcat-base` (lib) generated 1 warning
clipcat>    Compiling tokio-stream v0.1.17
clipcat>    Compiling enumflags2 v0.7.10
clipcat>    Compiling async-channel v2.3.1
clipcat>    Compiling polling v3.7.4
clipcat>    Compiling crossbeam-channel v0.5.14
clipcat>    Compiling thread_local v1.1.8
clipcat> warning: `clipcat-proto` (build script) generated 1 warning (1 duplicate)
clipcat>    Compiling endi v1.1.0
clipcat>    Compiling colorchoice v1.0.3
clipcat>    Compiling is_terminal_polyfill v1.70.1
clipcat>    Compiling base64 v0.22.1
clipcat>    Compiling anstyle v1.0.10
clipcat>    Compiling winnow v0.7.1
clipcat>    Compiling strsim v0.10.0
clipcat>    Compiling anstyle-query v1.1.2
clipcat>    Compiling darling_macro v0.20.10
clipcat>    Compiling darling_core v0.14.4
clipcat>    Compiling anstream v0.6.18
clipcat>    Compiling async-io v2.4.0
clipcat>    Compiling tree_magic_mini v3.1.6
clipcat>    Compiling parking_lot v0.12.3
clipcat>    Compiling zvariant v5.4.0
clipcat>    Compiling wayland-protocols v0.31.2
clipcat>    Compiling tonic v0.12.3
clipcat>    Compiling os_pipe v1.2.1
clipcat>    Compiling piper v0.2.4
clipcat>    Compiling overload v0.1.1
clipcat>    Compiling doc-comment v0.3.3
clipcat>    Compiling protobuf v2.28.0
clipcat>    Compiling clap_lex v0.7.4
clipcat>    Compiling zbus_names v4.1.1
clipcat>    Compiling nu-ansi-term v0.46.0
clipcat>    Compiling clap_builder v4.5.31
clipcat>    Compiling blocking v1.6.1
clipcat>    Compiling darling_macro v0.14.4
clipcat>    Compiling wayland-protocols-wlr v0.2.0
clipcat>    Compiling async-signal v0.2.10
clipcat>    Compiling darling v0.20.10
clipcat>    Compiling wayland-protocols v0.32.5
clipcat>    Compiling sharded-slab v0.1.7
clipcat>    Compiling derive-new v0.6.0
clipcat>    Compiling clap_derive v4.5.28
clipcat>    Compiling tracing-log v0.2.0
clipcat>    Compiling prometheus v0.13.4
clipcat>    Compiling ahash v0.4.8
clipcat>    Compiling heck v0.4.1
clipcat>    Compiling x11rb-protocol v0.13.1
clipcat>    Compiling snafu-derive v0.7.5
clipcat>    Compiling hashbrown v0.9.1
clipcat>    Compiling wayland-protocols-wlr v0.3.5
clipcat>    Compiling clap v4.5.31
clipcat>    Compiling wl-clipboard-rs v0.8.1
clipcat>    Compiling tracing-subscriber v0.3.19
clipcat>    Compiling serde_with_macros v3.12.0
clipcat>    Compiling darling v0.14.4
clipcat>    Compiling async-process v2.3.0
clipcat>    Compiling async-fs v2.1.2
clipcat>    Compiling zbus_macros v5.5.0
clipcat>    Compiling async-executor v1.13.1
clipcat>    Compiling serde_spanned v0.6.8
clipcat>    Compiling async-broadcast v0.7.2
clipcat>    Compiling futures-executor v0.3.31
clipcat>    Compiling git2 v0.19.0
clipcat>    Compiling dlv-list v0.2.3
clipcat>    Compiling serde_repr v0.1.19
clipcat>    Compiling dirs-sys v0.3.7
clipcat>    Compiling dirs-sys-next v0.1.2
clipcat>    Compiling x11rb v0.13.1
clipcat>    Compiling inotify-sys v0.1.5
clipcat>    Compiling xdg-home v1.3.0
clipcat>    Compiling memoffset v0.6.5
clipcat>    Compiling ordered-stream v0.2.0
clipcat>    Compiling hex v0.4.3
clipcat>    Compiling same-file v1.0.6
clipcat>    Compiling walkdir v2.5.0
clipcat>    Compiling zbus v5.5.0
clipcat>    Compiling inotify v0.9.6
clipcat>    Compiling dirs-next v2.0.0
clipcat>    Compiling dirs v4.0.0
clipcat>    Compiling ordered-multimap v0.3.1
clipcat>    Compiling futures v0.3.31
clipcat>    Compiling snafu v0.7.5
clipcat>    Compiling serde_with v3.12.0
clipcat>    Compiling arboard v3.4.1
clipcat>    Compiling shadow-rs v0.29.0
clipcat>    Compiling tracing-journald v0.3.1
clipcat>    Compiling derive_builder_core v0.11.2
clipcat>    Compiling wl-clipboard-rs v0.9.1
clipcat>    Compiling clap_complete v4.5.46
clipcat>    Compiling tower-http v0.5.2
clipcat>    Compiling atty v0.2.14
clipcat>    Compiling filetime v0.2.25
clipcat>    Compiling mio v0.8.11
clipcat>    Compiling os_str_bytes v6.6.1
clipcat>    Compiling simdutf8 v0.1.5
clipcat>    Compiling termcolor v1.4.1
clipcat>    Compiling clap_lex v0.2.4
clipcat>    Compiling notify v6.1.1
clipcat>    Compiling derive_builder_macro v0.11.2
clipcat>    Compiling clipcat-metrics v0.21.0 (/build/source/crates/metrics)
clipcat> warning: `clipcat-metrics` (lib) generated 1 warning (1 duplicate)
clipcat>    Compiling clipcat-clipboard v0.21.0 (/build/source/crates/clipboard)
clipcat>    Compiling clipcat-cli v0.21.0 (/build/source/crates/cli)
clipcat>    Compiling notify-rust v4.11.5
clipcat> warning: `clipcat-proto` (lib) generated 1 warning (1 duplicate)
clipcat>    Compiling toml v0.8.19
clipcat>    Compiling sigfinn v0.2.0
clipcat>    Compiling rust-ini v0.17.0
clipcat>    Compiling resolve-path v0.1.0
clipcat> warning: `clipcat-cli` (lib) generated 1 warning (1 duplicate)
clipcat>    Compiling term v0.7.0
clipcat>    Compiling clipcat-dbus-variant v0.21.0 (/build/source/crates/dbus-variant)
clipcat>    Compiling chrono v0.4.39
clipcat> warning: `clipcat-clipboard` (lib) generated 1 warning (1 duplicate)
clipcat>    Compiling bincode v1.3.3
clipcat>    Compiling freedesktop_entry_parser v1.3.0
clipcat>    Compiling nix v0.24.3
clipcat>    Compiling vte_generate_state_changes v0.1.2
clipcat>    Compiling crossbeam-queue v0.3.12
clipcat>    Compiling unicode-width v0.1.14
clipcat>    Compiling humantime v2.1.0
clipcat>    Compiling textwrap v0.16.1
clipcat>    Compiling env_logger v0.9.3
clipcat>    Compiling vte v0.11.1
clipcat>    Compiling clap v3.2.25
clipcat>    Compiling timer v0.2.0
clipcat>    Compiling crossbeam v0.8.4
clipcat>    Compiling tuikit v0.5.0
clipcat>    Compiling clipcat-server v0.21.0 (/build/source/crates/server)
clipcat>    Compiling linicon-theme v1.2.0
clipcat>    Compiling nix v0.25.1
clipcat>    Compiling derive_builder v0.11.2
clipcat>    Compiling clipcatd v0.21.0 (/build/source/clipcatd)
clipcat>    Compiling clipcatctl v0.21.0 (/build/source/clipcatctl)
clipcat>    Compiling clipcat-notify v0.21.0 (/build/source/clipcat-notify)
clipcat>    Compiling clipcat-menu v0.21.0 (/build/source/clipcat-menu)
clipcat>    Compiling clipcat-client v0.21.0 (/build/source/crates/client)
clipcat> warning: `clipcatctl` (build script) generated 1 warning (1 duplicate)
clipcat>    Compiling file-locker v1.1.3
clipcat> warning: `clipcatd` (build script) generated 1 warning (1 duplicate)
clipcat>    Compiling defer-drop v1.3.0
clipcat> warning: `clipcat-notify` (build script) generated 1 warning (1 duplicate)
clipcat>    Compiling fuzzy-matcher v0.3.7
clipcat> warning: `clipcat-menu` (build script) generated 1 warning (1 duplicate)
clipcat>    Compiling clipcat-external-editor v0.21.0 (/build/source/crates/external-editor)
clipcat>    Compiling http-serde v2.1.1
clipcat> warning: `clipcat-external-editor` (lib) generated 1 warning (1 duplicate)
clipcat>    Compiling memmap2 v0.5.10
clipcat> error: struct `Notification` is never constructed
clipcat>  --> crates/server/src/notification/dummy.rs:4:12
clipcat>   |
clipcat> 4 | pub struct Notification {}
clipcat>   |            ^^^^^^^^^^^^
clipcat>   |
clipcat>   = note: requested on the command line with `-D dead-code`
clipcat>
clipcat> warning: `clipcat-server` (lib) generated 1 warning (1 duplicate)
clipcat> error: could not compile `clipcat-server` (lib) due to 1 previous error; 1 warning emitted
clipcat> warning: build failed, waiting for other jobs to finish...
clipcat> warning: `clipcat-client` (lib) generated 1 warning (1 duplicate)
clipcat> warning: `clipcat-dbus-variant` (lib) generated 1 warning (1 duplicate)
error: builder for '/nix/store/hvph5z0q3fx862rgkj8jsm35z56iacfq-clipcat-0.21.0.drv' failed with exit code 101
error: 1 dependencies of derivation '/nix/store/kvcbsgb13b9ln0avxliqswisjfbi6m5w-unit-clipcat.service.drv' failed to build
```
### Additional context

Please point out my mistakes if I did something wrong when opening the issue. I have just decided to open issues on the multiple build failures that I have and I want to learn how to do it correctly.
Thank you.

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.42, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438342
