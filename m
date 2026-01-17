From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lsp-ai
Date: Sat, 17 Jan 2026 09:38:22 +0000
Message-ID: <480969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480969
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```console
$ nix build .#lsp-ai
error: Cannot build '/nix/store/fd9ldv97a1dqgqgkaqhhkx4daj0kqv4g-lsp-ai-0.7.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/bp4vfv980g4pk38n8p4gsypa9v326k8a-lsp-ai-0.7.1
       Last 25 log lines:
       >   cargo:warning= 1866 | i_callout_callout_list_set(UChar* key, CalloutTagVal e, void* arg)
       >   cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~~~
       >   cargo:warning=oniguruma/src/regparse.c: In function 'callout_tag_table_clear':
       >   cargo:warning=oniguruma/src/regparse.c:1932:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
       >   cargo:warning= 1932 |     onig_st_foreach(t, i_free_callout_tag_entry, 0);
       >   cargo:warning=      |                        ^~~~~~~~~~~~~~~~~~~~~~~~
       >   cargo:warning=      |                        |
       >   cargo:warning=      |                        int (*)(OnigUChar *, CalloutTagVal,  void *) {aka int (*)(unsigned char *, long int,  void *)}
       >   cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, CalloutTagVal,  void *)' {aka 'int (*)(unsigned char *, long int,  void *)'}
       >   cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
       >   cargo:warning=      |                               ^~~~~~~~~~~~~~~~
       >   cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
       >   cargo:warning=   35 | # define _(args) args
       >   cargo:warning=      |                  ^~~~
       >   cargo:warning=oniguruma/src/regparse.c:1922:1: note: 'i_free_callout_tag_entry' declared here
       >   cargo:warning= 1922 | i_free_callout_tag_entry(UChar* key, CalloutTagVal e, void* arg ARG_UNUSED)
       >   cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~
       >
       >   --- stderr
       >
       >
       >   error occurred: Command "/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-62e90cfd2ee368e7/out" "-I" "oniguruma/src" "-DHAVE_UNISTD_H=1" "-DHAVE_SYS_TYPES_H=1" "-DHAVE_SYS_TIME_H=1" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-62e90cfd2ee368e7/out/c77b18e714869709-regparse.o" "-c" "oniguruma/src/regparse.c" with args cc did not execute successfully (status code exit status: 1).
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/fd9ldv97a1dqgqgkaqhhkx4daj0kqv4g-lsp-ai-0.7.1.drv
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317872975

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/z2wm837wm9w2sl1ns9xp4bxq3hvndf7c-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/lsp-ai-0.7.1-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 32 --target x86_64-unknown-linux-gnu --offline --profile release -p lsp-ai
[1m[92m   Compiling[0m cc v1.0.98
[1m[92m   Compiling[0m proc-macro2 v1.0.79
[1m[92m   Compiling[0m unicode-ident v1.0.12
[1m[92m   Compiling[0m libc v0.2.153
[1m[92m   Compiling[0m cfg-if v1.0.0
[1m[92m   Compiling[0m memchr v2.7.4
[1m[92m   Compiling[0m version_check v0.9.4
[1m[92m   Compiling[0m autocfg v1.1.0
[1m[92m   Compiling[0m serde v1.0.197
[1m[92m   Compiling[0m log v0.4.21
[1m[92m   Compiling[0m typenum v1.17.0
[1m[92m   Compiling[0m regex-syntax v0.8.2
[1m[92m   Compiling[0m once_cell v1.19.0
[1m[92m   Compiling[0m itoa v1.0.10
[1m[92m   Compiling[0m crossbeam-utils v0.8.19
[1m[92m   Compiling[0m serde_json v1.0.114
[1m[92m   Compiling[0m thiserror v1.0.61
[1m[92m   Compiling[0m pin-project-lite v0.2.13
[1m[92m   Compiling[0m parking_lot_core v0.9.9
[1m[92m   Compiling[0m pkg-config v0.3.30
[1m[92m   Compiling[0m bytes v1.5.0
[1m[92m   Compiling[0m futures-core v0.3.30
[1m[92m   Compiling[0m rayon-core v1.12.1
[1m[92m   Compiling[0m ident_case v1.0.1
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m syn v1.0.109
[1m[92m   Compiling[0m ryu v1.0.17
[1m[92m   Compiling[0m futures-sink v0.3.30
[1m[92m   Compiling[0m smallvec v1.13.1
[1m[92m   Compiling[0m zerocopy v0.7.32
[1m[92m   Compiling[0m tinyvec_macros v0.1.1
[1m[92m   Compiling[0m rustls v0.21.10
[1m[92m   Compiling[0m paste v1.0.14
[1m[92m   Compiling[0m vcpkg v0.2.15
[1m[92m   Compiling[0m bitflags v2.4.2
[1m[92m   Compiling[0m tinyvec v1.6.0
[1m[92m   Compiling[0m untrusted v0.9.0
[1m[92m   Compiling[0m num-conv v0.1.0
[1m[92m   Compiling[0m time-core v0.1.2
[1m[92m   Compiling[0m tracing-core v0.1.32
[1m[92m   Compiling[0m subtle v2.5.0
[1m[92m   Compiling[0m spin v0.9.8
[1m[92m   Compiling[0m futures-channel v0.3.30
[1m[92m   Compiling[0m futures-io v0.3.30
[1m[92m   Compiling[0m time-macros v0.2.18
[1m[92m   Compiling[0m unicode-bidi v0.3.15
[1m[92m   Compiling[0m allocator-api2 v0.2.16
[1m[92m   Compiling[0m futures-task v0.3.30
[1m[92m   Compiling[0m slab v0.4.9
[1m[92m   Compiling[0m lock_api v0.4.11
[1m[92m   Compiling[0m num-traits v0.2.18
[1m[92m   Compiling[0m generic-array v0.14.7
[1m[92m   Compiling[0m ahash v0.8.11
[1m[92m   Compiling[0m percent-encoding v2.3.1
[1m[92m   Compiling[0m pin-utils v0.1.0
[1m[92m   Compiling[0m strsim v0.10.0
[1m[92m   Compiling[0m form_urlencoded v1.2.1
[1m[92m   Compiling[0m equivalent v1.0.1
[1m[92m   Compiling[0m minimal-lexical v0.2.1
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m aho-corasick v1.1.2
[1m[92m   Compiling[0m foreign-types-shared v0.1.1
[1m[92m   Compiling[0m quote v1.0.35
[1m[92m   Compiling[0m openssl-src v300.2.3+3.2.1
[1m[92m   Compiling[0m nom v7.1.3
[1m[92m   Compiling[0m byteorder v1.5.0
[1m[92m   Compiling[0m powerfmt v0.2.0
[1m[92m   Compiling[0m crossbeam-epoch v0.9.18
[1m[92m   Compiling[0m unicode-segmentation v1.11.0
[1m[92m   Compiling[0m openssl v0.10.64
[1m[92m   Compiling[0m lazy_static v1.4.0
[1m[92m   Compiling[0m base64 v0.21.7
[1m[92m   Compiling[0m deranged v0.3.11
[1m[92m   Compiling[0m syn v2.0.52
[1m[92m   Compiling[0m getrandom v0.2.12
[1m[92m   Compiling[0m socket2 v0.5.6
[1m[92m   Compiling[0m mio v0.8.11
[1m[92m   Compiling[0m foreign-types v0.3.2
[1m[92m   Compiling[0m unicode-normalization v0.1.23
[1m[92m   Compiling[0m crossbeam-deque v0.8.5
[1m[92m   Compiling[0m rand_core v0.6.4
[1m[92m   Compiling[0m heck v0.4.1
[1m[92m   Compiling[0m parking_lot v0.12.1
[1m[92m   Compiling[0m unicode_categories v0.1.1
[1m[92m   Compiling[0m native-tls v0.2.11
[1m[92m   Compiling[0m tree-sitter v0.22.6
[1m[92m   Compiling[0m ring v0.17.8
[1m[92m   Compiling[0m openssl-sys v0.9.101
[1m[92m   Compiling[0m hashbrown v0.14.3
[1m[92m   Compiling[0m ppv-lite86 v0.2.17
[1m[92m   Compiling[0m tokio v1.36.0
[1m[92m   Compiling[0m crc-catalog v2.4.0
[1m[92m   Compiling[0m rustix v0.38.31
[1m[92m   Compiling[0m num_cpus v1.16.0
[1m[92m   Compiling[0m idna v0.5.0
[1m[92m   Compiling[0m cpufeatures v0.2.12
[1m[92m   Compiling[0m rustls-pemfile v1.0.4
[1m[92m   Compiling[0m time v0.3.36
[1m[92m   Compiling[0m futures-util v0.3.30
[1m[92m   Compiling[0m rand_chacha v0.3.1
[1m[92m   Compiling[0m crc v3.0.1
[1m[92m   Compiling[0m atoi v2.0.0
[1m[92m   Compiling[0m block-buffer v0.10.4
[1m[92m   Compiling[0m crypto-common v0.1.6
[1m[92m   Compiling[0m futures-intrusive v0.5.0
[1m[92m   Compiling[0m crossbeam-queue v0.3.11
[1m[92m   Compiling[0m event-listener v2.5.3
[1m[92m   Compiling[0m digest v0.10.7
[1m[92m   Compiling[0m linux-raw-sys v0.4.13
[1m[92m   Compiling[0m hashlink v0.8.4
[1m[92m   Compiling[0m indexmap v2.2.5
[1m[92m   Compiling[0m hmac v0.12.1
[1m[92m   Compiling[0m sha2 v0.10.8
[1m[92m   Compiling[0m crc32fast v1.4.0
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m regex-automata v0.4.6
[1m[92m   Compiling[0m url v2.5.0
[1m[92m   Compiling[0m openssl-probe v0.1.5
[1m[92m   Compiling[0m uuid v1.7.0
[1m[92m   Compiling[0m webpki-roots v0.25.4
[1m[92m   Compiling[0m finl_unicode v1.2.0
[1m[92m   Compiling[0m hex v0.4.3
[1m[92m   Compiling[0m hkdf v0.12.4
[1m[92m   Compiling[0m md-5 v0.10.6
[1m[92m   Compiling[0m rand v0.8.5
[1m[92m   Compiling[0m http v0.2.12
[1m[92m   Compiling[0m fastrand v2.0.1
[1m[92m   Compiling[0m adler v1.0.2
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m signal-hook v0.3.17
[1m[92m   Compiling[0m dotenvy v0.15.7
[1m[92m   Compiling[0m home v0.5.9
[1m[92m   Compiling[0m portable-atomic v1.6.0
[1m[92m   Compiling[0m unicode-width v0.1.11
[1m[92m   Compiling[0m stringprep v0.1.4
[1m[92m   Compiling[0m httparse v1.8.0
[1m[92m   Compiling[0m whoami v1.5.1
[1m[92m   Compiling[0m utf8parse v0.2.1
[1m[92m   Compiling[0m miniz_oxide v0.7.2
[1m[92m   Compiling[0m anstyle-parse v0.2.3
[1m[92m   Compiling[0m signal-hook-registry v1.4.1
[1m[92m   Compiling[0m rustls-pki-types v1.3.1
[1m[92m   Compiling[0m cfg_aliases v0.1.1
[1m[92m   Compiling[0m anstyle v1.0.8
[1m[92m   Compiling[0m colorchoice v1.0.0
[1m[92m   Compiling[0m rustversion v1.0.17
[1m[92m   Compiling[0m try-lock v0.2.5
[1m[92m   Compiling[0m anstyle-query v1.0.2
[1m[92m   Compiling[0m nix v0.28.0
[1m[92m   Compiling[0m want v0.3.1
[1m[92m   Compiling[0m anstream v0.6.13
[1m[92m   Compiling[0m console v0.15.8
[1m[92m   Compiling[0m flate2 v1.0.28
[1m[92m   Compiling[0m onig_sys v69.8.1
[1m[92m   Compiling[0m httpdate v1.0.3
[1m[92m   Compiling[0m option-ext v0.2.0
[1m[92m   Compiling[0m http-body v0.4.6
[1m[92m   Compiling[0m number_prefix v0.4.0
[1m[92m   Compiling[0m clap_lex v0.7.0
[1m[92m   Compiling[0m rustls v0.22.2
[1m[92m   Compiling[0m tower-service v0.3.2
[1m[92m   Compiling[0m regex-syntax v0.6.29
[1m[92m   Compiling[0m dirs-sys v0.4.1
[1m[92m   Compiling[0m signal-hook-mio v0.2.3
[1m[92m   Compiling[0m tree-sitter-javascript v0.21.3
[1m[92m   Compiling[0m indicatif v0.17.8
[1m[92m   Compiling[0m clap_builder v4.5.14
[1m[92m   Compiling[0m tree-sitter-rust v0.21.2
[1m[92m   Compiling[0m tree-sitter-haskell v0.21.0
[1m[92m   Compiling[0m tree-sitter-c v0.21.4
[1m[92m   Compiling[0m tree-sitter-elixir v0.2.0
[1m[92m   Compiling[0m tree-sitter-ocaml v0.22.0
[1m[92m   Compiling[0m tree-sitter-erlang v0.6.0
[1m[92m   Compiling[0m tree-sitter-json v0.21.0
[1m[92m   Compiling[0m tree-sitter-bash v0.21.0
[1m[92m   Compiling[0m tree-sitter-c-sharp v0.21.2
[1m[92m   Compiling[0m tree-sitter-cpp v0.22.2
[1m[92m   Compiling[0m tempfile v3.10.1
[1m[92m   Compiling[0m tree-sitter-css v0.21.0
[1m[92m   Compiling[0m esaxx-rs v0.1.10
[1m[92m   Compiling[0m darling_core v0.14.4
[1m[92m   Compiling[0m darling_core v0.20.9
[1m[92m   Compiling[0m tree-sitter-java v0.21.0
[1m[92m   Compiling[0m tree-sitter-html v0.20.3
[1m[92m   Compiling[0m tree-sitter-python v0.21.0
[1m[92m   Compiling[0m tree-sitter-lua v0.1.0
[1m[92m   Compiling[0m tree-sitter-go v0.21.0
[1m[92m   Compiling[0m encoding_rs v0.8.33
[1m[92m   Compiling[0m iana-time-zone v0.1.60
[1m[92m   Compiling[0m overload v0.1.1
[1m[92m   Compiling[0m anyhow v1.0.81
[1m[92m   Compiling[0m zeroize v1.7.0
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m async-trait v0.1.78
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m chrono v0.4.35
[1m[92m   Compiling[0m nu-ansi-term v0.46.0
[1m[92m   Compiling[0m derive_utils v0.14.1
[1m[92m   Compiling[0m crossterm v0.25.0
[1m[92m   Compiling[0m webpki-roots v0.26.1
[1m[92m   Compiling[0m newline-converter v0.2.2
[1m[92m   Compiling[0m socks v0.3.4
[1m[92m   Compiling[0m simsimd v4.4.0
[1m[92m   Compiling[0m rustls-webpki v0.101.7
[1m[92m   Compiling[0m sct v0.7.1
[1m[92m   Compiling[0m sharded-slab v0.1.7
[1m[92m   Compiling[0m bstr v1.9.1
[1m[92m   Compiling[0m tracing-log v0.2.0
[1m[92m   Compiling[0m thread_local v1.1.8
[1m[92m   Compiling[0m base64 v0.13.1
[1m[92m   Compiling[0m regex v1.10.6
[1m[92m   Compiling[0m md5 v0.7.0
[1m[92m   Compiling[0m sync_wrapper v0.1.2
[1m[92m   Compiling[0m pgml v1.0.4
[1m[92m   Compiling[0m weezl v0.1.8
[1m[92m   Compiling[0m mime v0.3.17
[1m[92m   Compiling[0m ipnet v2.9.0
[1m[92m   Compiling[0m dyn-clone v1.0.17
[1m[92m   Compiling[0m macro_rules_attribute-proc_macro v0.2.0
[1m[92m   Compiling[0m linked-hash-map v0.5.6
[1m[92m   Compiling[0m tokio-stream v0.1.14
[1m[92m   Compiling[0m regex-automata v0.1.10
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'onig_st_init_strend_table_with_size':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:588:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_str_end_key *, st_str_end_key *)' [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:   588 |     str_end_cmp,
[1m[33mwarning[0m: onig_sys@69.8.1:       |     ^~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:588:5: note: (near initialization for 'hashType.compare')
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:550:1: note: 'str_end_cmp' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:   550 | str_end_cmp(st_str_end_key* x, st_str_end_key* y)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:589:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_str_end_key *)' [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:   589 |     str_end_hash,
[1m[33mwarning[0m: onig_sys@69.8.1:       |     ^~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:589:5: note: (near initialization for 'hashType.hash')
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:571:1: note: 'str_end_hash' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:   571 | str_end_hash(st_str_end_key* x)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'onig_st_init_callout_name_table_with_size':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:678:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_callout_name_key *, st_callout_name_key *)' [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:   678 |     callout_name_table_cmp,
[1m[33mwarning[0m: onig_sys@69.8.1:       |     ^~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:678:5: note: (near initialization for 'hashType.compare')
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:637:1: note: 'callout_name_table_cmp' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:   637 | callout_name_table_cmp(st_callout_name_key* x, st_callout_name_key* y)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:679:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_callout_name_key *)' [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:   679 |     callout_name_table_hash,
[1m[33mwarning[0m: onig_sys@69.8.1:       |     ^~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:679:5: note: (near initialization for 'hashType.hash')
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:660:1: note: 'callout_name_table_hash' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:   660 | callout_name_table_hash(st_callout_name_key* x)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'names_clear':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:804:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:   804 |     onig_st_foreach(t, i_free_name_entry, 0);
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        ^~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        |
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        int (*)(OnigUChar *, NameEntry *, void *) {aka int (*)(unsigned char *, NameEntry *, void *)}
[1m[33mwarning[0m: onig_sys@69.8.1: In file included from oniguruma/src/regparse.c:37:
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, NameEntry *, void *)' {aka 'int (*)(unsigned char *, NameEntry *, void *)'}
[1m[33mwarning[0m: onig_sys@69.8.1:    55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
[1m[33mwarning[0m: onig_sys@69.8.1:       |                               ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:35:18: note: in definition of macro '_'
[1m[33mwarning[0m: onig_sys@69.8.1:    35 | # define _(args) args
[1m[33mwarning[0m: onig_sys@69.8.1:       |                  ^~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:789:1: note: 'i_free_name_entry' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:   789 | i_free_name_entry(UChar* key, NameEntry* e, void* arg ARG_UNUSED)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'onig_foreach_name':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:873:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:   873 |     onig_st_foreach(t, i_names, (HashDataType )&narg);
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        ^~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        |
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        int (*)(OnigUChar *, NameEntry *, INamesArg *) {aka int (*)(unsigned char *, NameEntry *, INamesArg *)}
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, NameEntry *, INamesArg *)' {aka 'int (*)(unsigned char *, NameEntry *, INamesArg *)'}
[1m[33mwarning[0m: onig_sys@69.8.1:    55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
[1m[33mwarning[0m: onig_sys@69.8.1:       |                               ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:35:18: note: in definition of macro '_'
[1m[33mwarning[0m: onig_sys@69.8.1:    35 | # define _(args) args
[1m[33mwarning[0m: onig_sys@69.8.1:       |                  ^~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:846:1: note: 'i_names' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:   846 | i_names(UChar* key ARG_UNUSED, NameEntry* e, INamesArg* arg)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'onig_renumber_name_table':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:901:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:   901 |     onig_st_foreach(t, i_renumber_name, (HashDataType )map);
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        ^~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        |
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        int (*)(OnigUChar *, NameEntry *, GroupNumMap *) {aka int (*)(unsigned char *, NameEntry *, GroupNumMap *)}
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, NameEntry *, GroupNumMap *)' {aka 'int (*)(unsigned char *, NameEntry *, GroupNumMap *)'}
[1m[33mwarning[0m: onig_sys@69.8.1:    55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
[1m[33mwarning[0m: onig_sys@69.8.1:       |                               ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:35:18: note: in definition of macro '_'
[1m[33mwarning[0m: onig_sys@69.8.1:    35 | # define _(args) args
[1m[33mwarning[0m: onig_sys@69.8.1:       |                  ^~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:879:1: note: 'i_renumber_name' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:   879 | i_renumber_name(UChar* key ARG_UNUSED, NameEntry* e, GroupNumMap* map)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'callout_name_table_clear':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:1386:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:  1386 |     onig_st_foreach(t, i_free_callout_name_entry, 0);
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        |
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        int (*)(st_callout_name_key *, CalloutNameEntry *, void *)
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(st_callout_name_key *, CalloutNameEntry *, void *)'
[1m[33mwarning[0m: onig_sys@69.8.1:    55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
[1m[33mwarning[0m: onig_sys@69.8.1:       |                               ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:35:18: note: in definition of macro '_'
[1m[33mwarning[0m: onig_sys@69.8.1:    35 | # define _(args) args
[1m[33mwarning[0m: onig_sys@69.8.1:       |                  ^~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:1370:1: note: 'i_free_callout_name_entry' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:  1370 | i_free_callout_name_entry(st_callout_name_key* key, CalloutNameEntry* e,
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'setup_ext_callout_list_values':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:1884:56: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:  1884 |     onig_st_foreach((CalloutTagTable *)ext->tag_table, i_callout_callout_list_set,
[1m[33mwarning[0m: onig_sys@69.8.1:       |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1:       |                                                        |
[1m[33mwarning[0m: onig_sys@69.8.1:       |                                                        int (*)(OnigUChar *, CalloutTagVal,  void *) {aka int (*)(unsigned char *, long int,  void *)}
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, CalloutTagVal,  void *)' {aka 'int (*)(unsigned char *, long int,  void *)'}
[1m[33mwarning[0m: onig_sys@69.8.1:    55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
[1m[33mwarning[0m: onig_sys@69.8.1:       |                               ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:35:18: note: in definition of macro '_'
[1m[33mwarning[0m: onig_sys@69.8.1:    35 | # define _(args) args
[1m[33mwarning[0m: onig_sys@69.8.1:       |                  ^~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:1866:1: note: 'i_callout_callout_list_set' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:  1866 | i_callout_callout_list_set(UChar* key, CalloutTagVal e, void* arg)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c: In function 'callout_tag_table_clear':
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:1932:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
[1m[33mwarning[0m: onig_sys@69.8.1:  1932 |     onig_st_foreach(t, i_free_callout_tag_entry, 0);
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        ^~~~~~~~~~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        |
[1m[33mwarning[0m: onig_sys@69.8.1:       |                        int (*)(OnigUChar *, CalloutTagVal,  void *) {aka int (*)(unsigned char *, long int,  void *)}
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, CalloutTagVal,  void *)' {aka 'int (*)(unsigned char *, long int,  void *)'}
[1m[33mwarning[0m: onig_sys@69.8.1:    55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
[1m[33mwarning[0m: onig_sys@69.8.1:       |                               ^~~~~~~~~~~~~~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/st.h:35:18: note: in definition of macro '_'
[1m[33mwarning[0m: onig_sys@69.8.1:    35 | # define _(args) args
[1m[33mwarning[0m: onig_sys@69.8.1:       |                  ^~~~
[1m[33mwarning[0m: onig_sys@69.8.1: oniguruma/src/regparse.c:1922:1: note: 'i_free_callout_tag_entry' declared here
[1m[33mwarning[0m: onig_sys@69.8.1:  1922 | i_free_callout_tag_entry(UChar* key, CalloutTagVal e, void* arg ARG_UNUSED)
[1m[33mwarning[0m: onig_sys@69.8.1:       | ^~~~~~~~~~~~~~~~~~~~~~~~
[1m[91merror[0m: failed to run custom build command for `onig_sys v69.8.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/onig_sys-95ab51082d2c9dcf/build-script-build` (exit status: 1)
  --- stdout
  cargo:rerun-if-env-changed=RUSTONIG_DYNAMIC_LIBONIG
  cargo:rerun-if-env-changed=RUSTONIG_STATIC_LIBONIG
  cargo:rerun-if-env-changed=RUSTONIG_SYSTEM_LIBONIG
  TARGET = Some("x86_64-unknown-linux-gnu")
  OPT_LEVEL = Some("3")
  HOST = Some("x86_64-unknown-linux-gnu")
  cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
  CC_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
  CC_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CC
  HOST_CC = Some("/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc")
  cargo:rerun-if-env-changed=CC_ENABLE_DEBUG_OUTPUT
  cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
  CRATE_CC_NO_DEFAULTS = None
  DEBUG = Some("false")
  CARGO_CFG_TARGET_FEATURE = Some("fxsr,sse,sse2")
  cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
  CFLAGS_x86_64-unknown-linux-gnu = None
  cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
  CFLAGS_x86_64_unknown_linux_gnu = None
  cargo:rerun-if-env-changed=HOST_CFLAGS
  HOST_CFLAGS = None
  cargo:rerun-if-env-changed=CFLAGS
  CFLAGS = None
  cargo:warning=oniguruma/src/regparse.c: In function 'onig_st_init_strend_table_with_size':
  cargo:warning=oniguruma/src/regparse.c:588:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_str_end_key *, st_str_end_key *)' [-Wincompatible-pointer-types]
  cargo:warning=  588 |     str_end_cmp,
  cargo:warning=      |     ^~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c:588:5: note: (near initialization for 'hashType.compare')
  cargo:warning=oniguruma/src/regparse.c:550:1: note: 'str_end_cmp' declared here
  cargo:warning=  550 | str_end_cmp(st_str_end_key* x, st_str_end_key* y)
  cargo:warning=      | ^~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c:589:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_str_end_key *)' [-Wincompatible-pointer-types]
  cargo:warning=  589 |     str_end_hash,
  cargo:warning=      |     ^~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c:589:5: note: (near initialization for 'hashType.hash')
  cargo:warning=oniguruma/src/regparse.c:571:1: note: 'str_end_hash' declared here
  cargo:warning=  571 | str_end_hash(st_str_end_key* x)
  cargo:warning=      | ^~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c: In function 'onig_st_init_callout_name_table_with_size':
  cargo:warning=oniguruma/src/regparse.c:678:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_callout_name_key *, st_callout_name_key *)' [-Wincompatible-pointer-types]
  cargo:warning=  678 |     callout_name_table_cmp,
  cargo:warning=      |     ^~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c:678:5: note: (near initialization for 'hashType.compare')
  cargo:warning=oniguruma/src/regparse.c:637:1: note: 'callout_name_table_cmp' declared here
  cargo:warning=  637 | callout_name_table_cmp(st_callout_name_key* x, st_callout_name_key* y)
  cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c:679:5: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(st_callout_name_key *)' [-Wincompatible-pointer-types]
  cargo:warning=  679 |     callout_name_table_hash,
  cargo:warning=      |     ^~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c:679:5: note: (near initialization for 'hashType.hash')
  cargo:warning=oniguruma/src/regparse.c:660:1: note: 'callout_name_table_hash' declared here
  cargo:warning=  660 | callout_name_table_hash(st_callout_name_key* x)
  cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c: In function 'names_clear':
  cargo:warning=oniguruma/src/regparse.c:804:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  cargo:warning=  804 |     onig_st_foreach(t, i_free_name_entry, 0);
  cargo:warning=      |                        ^~~~~~~~~~~~~~~~~
  cargo:warning=      |                        |
  cargo:warning=      |                        int (*)(OnigUChar *, NameEntry *, void *) {aka int (*)(unsigned char *, NameEntry *, void *)}
  cargo:warning=In file included from oniguruma/src/regparse.c:37:
  cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, NameEntry *, void *)' {aka 'int (*)(unsigned char *, NameEntry *, void *)'}
  cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
  cargo:warning=      |                               ^~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
  cargo:warning=   35 | # define _(args) args
  cargo:warning=      |                  ^~~~
  cargo:warning=oniguruma/src/regparse.c:789:1: note: 'i_free_name_entry' declared here
  cargo:warning=  789 | i_free_name_entry(UChar* key, NameEntry* e, void* arg ARG_UNUSED)
  cargo:warning=      | ^~~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c: In function 'onig_foreach_name':
  cargo:warning=oniguruma/src/regparse.c:873:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  cargo:warning=  873 |     onig_st_foreach(t, i_names, (HashDataType )&narg);
  cargo:warning=      |                        ^~~~~~~
  cargo:warning=      |                        |
  cargo:warning=      |                        int (*)(OnigUChar *, NameEntry *, INamesArg *) {aka int (*)(unsigned char *, NameEntry *, INamesArg *)}
  cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, NameEntry *, INamesArg *)' {aka 'int (*)(unsigned char *, NameEntry *, INamesArg *)'}
  cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
  cargo:warning=      |                               ^~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
  cargo:warning=   35 | # define _(args) args
  cargo:warning=      |                  ^~~~
  cargo:warning=oniguruma/src/regparse.c:846:1: note: 'i_names' declared here
  cargo:warning=  846 | i_names(UChar* key ARG_UNUSED, NameEntry* e, INamesArg* arg)
  cargo:warning=      | ^~~~~~~
  cargo:warning=oniguruma/src/regparse.c: In function 'onig_renumber_name_table':
  cargo:warning=oniguruma/src/regparse.c:901:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  cargo:warning=  901 |     onig_st_foreach(t, i_renumber_name, (HashDataType )map);
  cargo:warning=      |                        ^~~~~~~~~~~~~~~
  cargo:warning=      |                        |
  cargo:warning=      |                        int (*)(OnigUChar *, NameEntry *, GroupNumMap *) {aka int (*)(unsigned char *, NameEntry *, GroupNumMap *)}
  cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, NameEntry *, GroupNumMap *)' {aka 'int (*)(unsigned char *, NameEntry *, GroupNumMap *)'}
  cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
  cargo:warning=      |                               ^~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
  cargo:warning=   35 | # define _(args) args
  cargo:warning=      |                  ^~~~
  cargo:warning=oniguruma/src/regparse.c:879:1: note: 'i_renumber_name' declared here
  cargo:warning=  879 | i_renumber_name(UChar* key ARG_UNUSED, NameEntry* e, GroupNumMap* map)
  cargo:warning=      | ^~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c: In function 'callout_name_table_clear':
  cargo:warning=oniguruma/src/regparse.c:1386:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  cargo:warning= 1386 |     onig_st_foreach(t, i_free_callout_name_entry, 0);
  cargo:warning=      |                        ^~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=      |                        |
  cargo:warning=      |                        int (*)(st_callout_name_key *, CalloutNameEntry *, void *)
  cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(st_callout_name_key *, CalloutNameEntry *, void *)'
  cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
  cargo:warning=      |                               ^~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
  cargo:warning=   35 | # define _(args) args
  cargo:warning=      |                  ^~~~
  cargo:warning=oniguruma/src/regparse.c:1370:1: note: 'i_free_callout_name_entry' declared here
  cargo:warning= 1370 | i_free_callout_name_entry(st_callout_name_key* key, CalloutNameEntry* e,
  cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c: In function 'setup_ext_callout_list_values':
  cargo:warning=oniguruma/src/regparse.c:1884:56: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  cargo:warning= 1884 |     onig_st_foreach((CalloutTagTable *)ext->tag_table, i_callout_callout_list_set,
  cargo:warning=      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=      |                                                        |
  cargo:warning=      |                                                        int (*)(OnigUChar *, CalloutTagVal,  void *) {aka int (*)(unsigned char *, long int,  void *)}
  cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, CalloutTagVal,  void *)' {aka 'int (*)(unsigned char *, long int,  void *)'}
  cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
  cargo:warning=      |                               ^~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
  cargo:warning=   35 | # define _(args) args
  cargo:warning=      |                  ^~~~
  cargo:warning=oniguruma/src/regparse.c:1866:1: note: 'i_callout_callout_list_set' declared here
  cargo:warning= 1866 | i_callout_callout_list_set(UChar* key, CalloutTagVal e, void* arg)
  cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/regparse.c: In function 'callout_tag_table_clear':
  cargo:warning=oniguruma/src/regparse.c:1932:24: error: passing argument 2 of 'onig_st_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
  cargo:warning= 1932 |     onig_st_foreach(t, i_free_callout_tag_entry, 0);
  cargo:warning=      |                        ^~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=      |                        |
  cargo:warning=      |                        int (*)(OnigUChar *, CalloutTagVal,  void *) {aka int (*)(unsigned char *, long int,  void *)}
  cargo:warning=oniguruma/src/st.h:55:31: note: expected 'int (*)(void)' but argument is of type 'int (*)(OnigUChar *, CalloutTagVal,  void *)' {aka 'int (*)(unsigned char *, long int,  void *)'}
  cargo:warning=   55 | int st_foreach _((st_table *, int (*)(ANYARGS), st_data_t));
  cargo:warning=      |                               ^~~~~~~~~~~~~~~~
  cargo:warning=oniguruma/src/st.h:35:18: note: in definition of macro '_'
  cargo:warning=   35 | # define _(args) args
  cargo:warning=      |                  ^~~~
  cargo:warning=oniguruma/src/regparse.c:1922:1: note: 'i_free_callout_tag_entry' declared here
  cargo:warning= 1922 | i_free_callout_tag_entry(UChar* key, CalloutTagVal e, void* arg ARG_UNUSED)
  cargo:warning=      | ^~~~~~~~~~~~~~~~~~~~~~~~

  --- stderr


  error occurred: Command "/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-I" "/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-62e90cfd2ee368e7/out" "-I" "oniguruma/src" "-DHAVE_UNISTD_H=1" "-DHAVE_SYS_TYPES_H=1" "-DHAVE_SYS_TIME_H=1" "-o" "/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-62e90cfd2ee368e7/out/c77b18e714869709-regparse.o" "-c" "oniguruma/src/regparse.c" with args cc did not execute successfully (status code exit status: 1).


[1m[33mwarning[0m: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480969
