From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rainfrog: add sqlite to build inputs
Date: Sun, 08 Nov 2026 23:34:00 +0000
Message-ID: <585180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585180
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes this build error:
```
 nix build .#rainfrog
error: Cannot build '/nix/store/218lgmlqxwr3k3jg30z8g2nzzni20skd-rainfrog-0.4.6.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/x7f6sx6g894zjvlpiq7m5hv4ih9fsfdr-rainfrog-0.4.6
       Last 25 log lines:
       > warning: rainfrog@0.4.6: VERGEN_GIT_COMMIT_AUTHOR_EMAIL set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_COMMIT_AUTHOR_NAME set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_COMMIT_COUNT set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_COMMIT_DATE set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_COMMIT_MESSAGE set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_COMMIT_TIMESTAMP set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_DESCRIBE set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_SHA set to default
       > warning: rainfrog@0.4.6: VERGEN_GIT_DIRTY set to default
       > warning: rainfrog@0.4.6: VERGEN_SYSINFO_NAME set to default
       >    Compiling wayland-protocols-wlr v0.3.9
       >    Compiling wl-clipboard-rs v0.9.2
       >    Compiling sqlx-macros-core v0.8.6
       >    Compiling arboard v3.6.1
       >    Compiling sqlx-macros v0.8.6
       > error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
       >   |
       >   = note:  "/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc" "-Wl,--version-script=/build/source/target/release/deps/rustcaarc5v/list" "-Wl,--no-undefined-version" "-m64" "/build/source/target/release/deps/rustcaarc5v/symbols.o" "<16 object files omitted>" "/build/source/target/release/deps/rustcaarc5v/rmeta.o" "<1 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/target/release/deps/{libsqlx_macros_core-25bd689034bf4040,libheck-19bc51a4520462f3,libsyn-7e56b6508c360ac2,libsqlx_sqlite-ff846c40b800ecf8,libfutures_executor-8a296606a0db2385,libflume-0b8c1e0842096ba9,libserde_urlencoded-df877b65ff40b2dc,libfutures_intrusive-4c73c7a8b7b34d21,libparking_lot-a05a6935fdec4765,libparking_lot_core-ee5fe4dcbb6770e7,liblibsqlite3_sys-f389eb0fc53b525e,libsqlx_postgres-7ae31331478e41ac,libhex-8c77817914bb3e91,libwhoami-03d643356c7a39b2,libhome-36985f0758418b3e,libmd5-ea28100d0ae4cd81,libatoi-633b95f91ba0d337,libfutures_channel-80d8a91888271b04,libstringprep-8497dca23714f1a2,libunicode_properties-fff9fa48bd7cdd72,libunicode_normalization-daf6fbbbce1540a4,libtinyvec-b66b5206c635fbe8,libtinyvec_macros-39bb06650037e8ff,libunicode_bidi-1a4bb7234d85ce79,libhkdf-3ac0d51f5e84f1f0,libhmac-d87777618d83d99d,libsqlx_mysql-94f0233d04016ae5,libdotenvy-823bc2cc72703063,libcrc-6e5b937c8496d630,libcrc_catalog-2670545d2e7903bf,libbyteorder-e7aefd4160682569,libbitflags-32e760f56aa13f0e,libsha1-bc6695f621f49035,librsa-d5027223d7831e09,libpkcs1-92d24887b3aa6c50,libpkcs8-dc4802c92ad921bd,libspki-4ade288136bd814b,libder-7525046ab51e3f25,libpem_rfc7468-13bb387163d19176,libbase64ct-a7a37e318229aeeb,libsignature-4ab59a45da24f19f,libnum_bigint_dig-8e2f57476f43ae9c,liblibm-d09bbed48f0e9ee3,libnum_iter-b023993d8921d492,libnum_integer-79310c368ec59276,liblazy_static-17f9998941ad8539,libspin-cee3b25659793b38,liblock_api-c74be1eef8e06c2a,libscopeguard-73c1954108b9dc92,librand-afd55eebefb2a6b7,librand_chacha-7b52a3fb603754ad,libppv_lite86-0d8734ac0425dd0d,libzerocopy-c4fdc9b92a6637b1,librand_core-60b5b8d36542d3f6,libsqlx_core-e14f4a4ec2c04210,libwebpki_roots-1029536adf0bab49,libwebpki_roots-1b80c3ca3247b1fd,libthiserror-4d37073e6e47b0fa,libindexmap-52b91ddf7f5bc2d4,libbase64-841df5fc036e8a5c,libsha2-1383bdf2dfc66475,libcpufeatures-263c5eff00b770e6,libdigest-efdc55257aed3ca2,libconst_oid-264675a64aa5ce0a,libblock_buffer-e5b748bbd328e61a,libcrypto_common-3cdbb9aae5fb62a7,libgeneric_array-a0bdfd6f8826779c,libtypenum-5552f74f024797fb,librustls-bb1d0b8b7a0c291e,libsubtle-9ff5d448f0108c4f,libwebpki-ee427c83fe278f37,libring-032b12c878f6078a,libgetrandom-d380793a776d128c,libuntrusted-e0c5785aea689ea1,libcfg_if-2b2b56a8b7fe4acc,librustls_pki_types-b0d6f1555127e440,libzeroize-6d976233570396ee,libtokio-c884212071b92c6b,libsocket2-e3be8e64860e7098,libmio-cf84dc4d503870d8,liblibc-6ecd0d81bd2c34c0,libbytes-e612c6889eb486ed,libhashlink-1ea7e9139becc224,libhashbrown-81cb43042c254354,libfoldhash-4df856419cd2b04c,libequivalent-b6282300a3b5d468,liballocator_api2-0b42914a09ecf9e4,libipnetwork-3739319ce50a1683,libchrono-f365edf4f4b4a1c8,libiana_time_zone-8996cb9f131820a1,libnum_traits-53f47410a49b2f4b,libuuid-5eb7d56bbf4cd912,libserde_json-a549e172b8cc92fe,libitoa-1c2858712baaf19d,libryu-6680d8e94f3ae95e,liburl-7fef034f884ed52d,libidna-b5f64a27911d19de,libutf8_iter-91341e10785bd61a,libidna_adapter-1514841ad3613478,libicu_properties-287e75f0638ff627,libicu_properties_data-4fe4d2ce974729d5,libicu_normalizer-693fb91410a2ae2c,libsmallvec-0d4e015d79a22bd5,libicu_normalizer_data-29dcd4eb0de0b651,libicu_collections-9b5b9d00595ab636,libpotential_utf-12a4116e31ee45e2,libicu_provider-04f3f0213292fa14,libicu_locale_core-533747776d470caf,libtinystr-05f8c40fafa2c935,liblitemap-2b36fc513eec75d2,libwriteable-f370cd44b2a168f0,libzerovec-f4db587323966a12,libzerotrie-41027ccc37796db6,libyoke-80ad2d4e1c38545b,libstable_deref_trait-b26b268629d7e1a1,libzerofrom-8f73332aaf1f9a47,libform_urlencoded-314105444056be61,libpercent_encoding-94a6b2e2b5bd85fe,libtracing-4ad215ec8b11d051,liblog-c9d6683fe755f333,libtracing_core-d95e9e257c5da152,libcrossbeam_queue-85ad1b92576ef5c5,libcrossbeam_utils-5a637db3893281f0,libeither-b73d593ba931963e,libserde-2ee2ae18a22862ce,libserde_core-3e2366849a6f9bb9,libevent_listener-ac53e16582d7963e,libparking-3a93f0f7b4d9aca7,libfutures_util-61b4967bb525710c,libmemchr-602be51cdf609fa8,libfutures_io-c7be9b39ff0a1c0b,libslab-b0e39883cb43fb39,libpin_project_lite-3e1f9af25f53b584,libfutures_sink-918ada275f9d55d0,libfutures_task-6ceabc3329485276,libpin_utils-80550176d1185337,libfutures_core-1495161bc3558ef7,libonce_cell-8012136b6db799b8,libquote-3cc0768a006a8d17,libproc_macro2-71412219508fc3ca,libunicode_ident-829e366e7d3decb6}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libproc_macro-*,librustc_literal_escaper-*,libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lsqlite3" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/target/release/deps/rustcaarc5v/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/release/build/ring-5eeafb95e4c9e6ae/out" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/target/release/deps/libsqlx_macros-ceedd2fd2a95e26e.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-nodefaultlibs"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
       >           collect2: error: ld returned 1 exit status
       >
       >
       > error: could not compile `sqlx-macros` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/218lgmlqxwr3k3jg30z8g2nzzni20skd-rainfrog-0.4.6.drv
```
cc @patka-123

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585180
base-commit: 8def8598e982258fc61afe647f98344830e3df12
