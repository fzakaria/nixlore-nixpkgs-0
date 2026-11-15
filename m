From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: `__structuredAttrs` and split outputs
Date: Sun, 15 Nov 2026 02:01:34 +0000
Message-ID: <588426.c6887660278@nixpkgs.nixlore.dev>
In-Reply-To: <588426@nixpkgs.nixlore.dev>
References: <588426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588426#issuecomment-6887660278
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588426 --skip-package podman-desktop`
Commit: `41b21f5a2029829202d6f61fb0dcf224f26cc3f8`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- sh4d0wup
- snouty

  ✅ 16 packages built:

- ansible-builder
- apx
- apx-gui
- buildah
- cri-o
- crun
- ansible-navigator
- glances
- hci
- hercules-ci-agent
- krunvm
- podman
- out-of-tree
- python314Packages.ansible-builder
- ramalama
- python313Packages.ansible-builder

---

sh4d0wup
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (3115) panicked at /build/sh4d0wup-0.11.1-vendor/source-registry-0/aws-lc-sys-0.43.0/builder/main.rs:695:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

snouty
<pre>   Compiling json-patch v4.2.0
   Compiling askama v0.16.1
   Compiling open v5.4.5
   Compiling clap_complete v4.6.11
   Compiling textwrap v0.16.4
   Compiling ptree v0.5.2
   Compiling snouty-macros v0.9.1 (/build/source/snouty-macros)
   Compiling which v8.0.6
   Compiling keyring-core v1.0.1
   Compiling indoc v2.0.8
   Compiling bytesize v2.7.0
error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc&quot; &quot;-m64&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcmXaan1/symbols.o&quot; &quot;&lt;17 object files omitted&gt;&quot; &quot;-Wl,--as-needed&quot; &quot;-Wl,-Bstatic&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/{libenv_logger-ad3b21adf6e69754,libenv_filter-b02f780e2f4e8c08,libsnouty-7590bd5a04a359a8,libbytesize-9c8e4c512716c6d9,libshlex-933d15f372489f67,libserde_yaml-2acaa7605c669e7b,libunsafe_libyaml-b2faddafde2d1f99,libwhich-fd18ad915d837750,libopen-7bf30c7134a05ea8,libis_wsl-2e53b9d89d995037,libis_docker-ec34206756dfcddd,libcacache-4a1c42a2e5982aec,libreflink_copy-3ee9601226997e43,libtokio_stream-a1bdcc8f61dc8c05,libeither-dbe9fc35ca2b7326,libssri-635c303f7f49654d,libxxhash_rust-62f74fdb4658f242,libsha1-218bd128240e921d,libhex-ba9fdb7224d15e86,libbase64-cf3088231ea59d4c,libmiette-eddea300bda5d8b5,libunicode_width-e267f6e552fa6c51,libthiserror-9587aea343bcd493,libjson_patch-db4e5af1acf9e76c,libjsonptr-e9d37b5c2e710fae,libtoml-f5eeb772fe6761e4,libtoml_writer-741ba035ae1e3138,libtoml_parser-8fe8e2aabaec03dd,libwinnow-932361dcb959ac2b,libserde_spanned-f87b33752f75f716,libtoml_datetime-b43bb6d3a6cde055,libindicatif-7edc7c036199bfa4,libportable_atomic-7d62ee2b5ef21c56,libunit_prefix-fd673f2a3522e8fc,libgix-ee8ecbe09e6ee056,libgix_config-68d16e7fc2c84a8f,libunicode_bom-fcea211052a5f120,libgix_config_value-b9ecd2c761dc212c,libgix_diff-7f362ab703292215,libgix_discover-5db8e3143cc0a41e,libgix_url-36953b979d81562b,libgix_traverse-638cc13d8271ee79,libgix_revwalk-f9107e3d464b70e6,libgix_refspec-b958d53284ba1b60,libgix_protocol-9b2ebdbbeb2e8621,libgix_ref-c3d8edd1761ce3bf,libgix_shallow-745c846948452a1a,libgix_transport-624cc9d97c50189e,libgix_sec-41e9305ef0093859,libgix_packetline-06601b2fb3a23bc4,libgix_odb-f490f0cfa26aa1a4,libgix_quote-76c9edacf212e5c5,libgix_pack-749d3ab4a6a36926,libcrc32fast-9c6d5570c4cf9c80,libgix_zlib-215531515306be25,libzlib_rs-91be03eb63c5b0d0,libclru-f95bdd7abec78c40,libhashbrown-061005cf63c453bc,libarc_swap-f15a9b2975235476,libgix_object-02baeb89f6b5a352,libgix_lock-72376c7ea2dc5ef7,libgix_tempfile-8a55418808090769,libgix_hashtable-d11ce4561e9dc8e0,libgix_glob-43950c931407f125,libgix_fs-7f6b698d2763a0ad,libgix_path-b80def7605d0e421,libgix_validate-fd12e2b75c2a13c3,libwalkdir-baacbfd31920fe5e,libsame_file-006b6d15065e46c6,libgix_parallel-904ae785c2dbe0b0,libgix_trace-fdada3852f404468,libgix_commitgraph-225ff1792379c416,libgix_chunk-1121e4d30ccb4396,libnonempty-eebd97912281da10,libgix_hash-4d25ba6b1b8e273d,libgix_utils-e7ca267a129d7194,libunicode_normalization-e06078c86b72e131,libtinyvec-295d3c251ca03bbc,libprodash-e6da73c323a34a02,libsha1dc-38d9279e1a52e17e,libfaster_hex-423b0e9f9924696a,libmemmap2-d1ddfd1c33cc1ea8,libgix_actor-cc3d61f161f00a2e,libgix_date-1acd0c32f53a3641,libjiff-4d1ed1554071dcc4,libjiff_core-7da9112d09010640,libgix_error-05899052fec4d583,libbstr-4ee1b2bdae66cfc5,libtextwrap-d850547aea7e52c3,libjsonschema-d8a5109c0a2cc351,libfancy_regex-679b40476903621d,libbit_set-36b75fbea9558ad1,libbit_vec-14ae76ac39197391,libjsonschema_regex-b4ce187908fc456e,libuuid_simd-6d057d5d44a6b502,liboutref-a8397e68df0247b7,libvsimd-a29cee32f132686a,libunicode_general_category-38148ff6c8fada08,libemail_address-4587503ac377e97a,libdata_encoding-67e9f1ba0ff21713,libstrum-89ec89adb07c8768,libreferencing-73a774169d0f0597,libmicromap-dc6f3bf58fe11cc6,libfluent_uri-41f5b32990f47b4e,libborrow_or_share-c086a1094141617e,libjsonschema_value-767063f1a3f6f36d,libbytecount-3dcebbc49983974b,libfraction-d498c9bb81aaa616,libnum-ae5f589d49f1b74a,libnum_iter-e32c7263aaac353e,libnum_rational-6439299fb8548a94,libnum_complex-79dea4201a4761cc,libnum_bigint-a37c6078d1b86e23,libnum_integer-be56bf3edaec7604,libnum_cmp-c230fd1d7cdb87f5,libahash-b7b1d899349a4529,libgetrandom-4cbab412bff6126d,libzerocopy-1ef1b06025410a12,librmcp-00c48aab5a59af05,libuuid-ebfc592fc8bba15b,libthiserror-f337cf260c597116,libfutures-4ae79d43a796c25f,libfutures_executor-4e12e604ad02739a,libschemars-8a5c572f4db15d36,libref_cast-07dc5d87e13fc38c,libinquire-c2e735cb166695ed,libcrossterm-07506b138cab3e8d,libparking_lot-a83a309b327b192f,libparking_lot_core-2adb34fb88478eeb,liblock_api-acb604e73e040779,libscopeguard-b29aaab8488ef4cd,libderive_more-0c26e514463a5dbe,libsignal_hook_mio-f461389e2ae09799,libsignal_hook-156365d8ad3ff0a8,libunicode_segmentation-53a29ac8d0b779ac,libdyn_clone-ccfc37adf55e1514,libaxum-1d1bca460612421c,libmatchit-e9e2a6b1dcfdbda5,libaxum_core-b5e8dff19bce64e7,libaskama-25cb2c9c1e6912c7,libconsole-c73b589245287e99,libunicode_width-48ea6b67d4000a90,libregex-d2cb6ff5d605c061,libregex_automata-8868e9206bf4a649,libaho_corasick-1fa6ff43e2dab622,libregex_syntax-684a60f5ad7abc4c,libpulldown_cmark-815d16854c825794,libunicase-67fef73f50221bc4,libpulldown_cmark_escape-f9639ec2c9283a24,librusqlite-6cf10dcfb95438be,liblibsqlite3_sys-4a6e2691a425d6ee,libfallible_streaming_iterator-43923934161e9ad2,libfallible_iterator-5d82621251f0f83d,libptree-d6ce6cdada758f6c,libtempfile-cfca427e2eb9b9c9,libgetrandom-b796ef086eb938a0,libfastrand-9a34cf4335f18980,libkeyring_core-85495337c7c2696c,libchrono-89cef6c47473e7d5,libiana_time_zone-29d5ccab9278bca8,libnum_traits-4ed2ccad2a8ac86e,libprogenitor_client-60852a7cf56564be,libreqwest-4e9347fcdd2b7de1,libserde_urlencoded-de7be21fe56295ae,libryu-6ff4e4ef9fe705a3,librustls_platform_verifier-e31f0804e0c30d65,librustls_native_certs-b80a680578a10b8f,libopenssl_probe-c4cb955c1f37a6db,libhyper_rustls-6f1e6b0b195fbe68,libtokio_rustls-c952aaa7a221e8c2,librustls-f71dfbd946d82a0b,libsubtle-681515c22dcb34e5,libwebpki-66431d300bd4a154,libring-cf77743d004ae2fc,libgetrandom-624d47406e3e0b48,libuntrusted-a25e040f2eba6e14,librustls_pki_types-6fa91e1f13502855,libzeroize-26a9efd450e4e69e,libtower_http-b59eff42be6e4028,libtower-f1cb27dc6b32cf03,libtower_layer-cb87156541e3114a,libhyper_util-46ee7ee705e1986f,libipnet-c760abc5b6a69e59,libtower_service-52ac4fa8a416855f,libhyper-83079796176e189e,libwant-d79d8836b9e82893,libtry_lock-23999d4b4c91d68b,libhttparse-e0dd3f9854db6d66,libh2-91f96290b09aa110,libtracing-f09d8d8870062d73,libtracing_core-e44f1cac0b3cf031,libfnv-2c115c03703bd937,libatomic_waker-5da9a2f9688d684d,libtokio_util-9fa830aa15aa4d78,libhttp_body_util-6e4133bb25328d3d,libhttp_body-daba7dcf2c759da8,liburl-40fd080b62a57cd5,libidna-d1134c34ffafa6f5,libidna_adapter-319df992464111ff,libicu_properties-b3c8995fa8474bb2,libicu_properties_data-5f8f450074903d6e,libicu_normalizer-19d9f3722352bcc9,libsmallvec-2e1d734396234651,libicu_normalizer_data-29493cdd639631c3,libicu_collections-17f974f4fadc788c,libutf8_iter-7d91c7b567791ad3,libpotential_utf-3c8e28b994d44247,libicu_provider-4bdbe4fe8029bac1,libicu_locale_core-1d4458e765694c0a,libtinystr-625edbfffb3129f7,liblitemap-59c8457489cef238,libwriteable-64a7b6749a15f542,libzerovec-fe35e1061f2d4b72,libzerotrie-123f9feb66f5f9c6,libyoke-7454087da4430cb0,libstable_deref_trait-da49d8ae0fc5db92,libzerofrom-3c20e60b7d4e17af,libform_urlencoded-6620c2927311f7f7,libpercent_encoding-ba51b0cbee331219,libsync_wrapper-cfa7e90c816968e3,libheaders-59c76d24b975c78e,libhttpdate-8d2cad1ab19bd223,libsha1-ec5c5dcbfa792dde,libbase64-b80eaa7518ea4f76,libmime-c27fd6c3d90f8cb3,libheaders_core-ea6d5055349ff1cd,libhttp-880a3d86bda6d1af,libtokio-5609910ffa157288,libsignal_hook_registry-d714c72beab8046e,liberrno-e71e2ee0fec48f08,libsocket2-4d2aa1536be1d298,libbytes-ac07b9d11beac5c0,libmio-62e0c3d69f5153f8,libsha2-dd44b74e8b29f62d,libcpufeatures-4e0d9e2094ee372a,libdigest-82d8ed9418bb3ed5,libblock_buffer-0228e209f8536638,libcrypto_common-f9d142026aecabd7,libgeneric_array-72783622a88a00e2,libtypenum-13600fb5286b2305,libserde_json-a9d2524bc3807b9c,libzmij-d8dd2947428e3dc2,libitoa-92a4441067f8cbed,libindexmap-dede04c362c52a98,libhashbrown-dafe7233ba36df66,libequivalent-9b0e5e9277a7b065,libfoldhash-d808eb591b0102e9,liballocator_api2-70eb9bcddc663295,libserde-ed81db60494d7c51,libserde_core-95efcb6d85e175ea,libfutures_util-9339c3fefc3f914f,libfutures_io-2387e849efe41c66,libslab-544872e89ca8f4cc,libfutures_channel-6b2c555a13a5f9e6,libpin_project_lite-ab215f71af5352fc,libfutures_sink-5f8b817d536ea00e,libfutures_task-c2f291b856898b6d,libfutures_core-59f0b7ee6544cebf,libbase64-3f6aa6d4dc7227df,libsemver-9021c9bc8d15f12f,libcolor_eyre-749e543ca789f58f,libowo_colors-f323a967df2bb708,libeyre-5d5c00b7bb14fa98,libindenter-fbc004873e04384c,libonce_cell-481764d6eba05842,libbacktrace-543e2dae490d1d8e,libminiz_oxide-953819b74527ce93,libadler2-eb5741797bd4b14e,libobject-3b4436d40c8c6c21,libmemchr-582c13297104dae6,liblibc-6ddba28f1598db7a,libaddr2line-947127aaa33a0f36,libgimli-fa5baf46515d9484,libcfg_if-0a208d1a7fce4975,librustc_demangle-ec2e816b0eb3eb6a,liblog-fa054b0104ec9a0d,libclap_complete-0adadba6b8a054c2,libclap-ed2487c6a6e3542e,libclap_builder-5d4a2a56181799e8,libterminal_size-7371a8e16f0d5028,librustix-8930061c32de9a1d,libbitflags-82f8169f27006df7,liblinux_raw_sys-ba1f07682687d560,libstrsim-5b870f9958a2f6e4,libanstream-49ced85e5210c9bb,libanstyle_query-c9ad595b5b5e8af9,libis_terminal_polyfill-273dd4131bce0e6b,libcolorchoice-b11b51493059455b,libanstyle_parse-6dfd093499676423,libutf8parse-0166f908961af647,libclap_lex-a7f3f75aeac7899a,libanstyle-26e89375bee1602a}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-Wl,-Bdynamic&quot; &quot;-lsqlite3&quot; &quot;-lgcc_s&quot; &quot;-lutil&quot; &quot;-lrt&quot; &quot;-lpthread&quot; &quot;-lm&quot; &quot;-ldl&quot; &quot;-lc&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/rustcmXaan1/raw-dylibs&quot; &quot;-Wl,--eh-frame-hdr&quot; &quot;-Wl,-z,noexecstack&quot; &quot;-L&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/ring-5b0155cc82f61acc/out&quot; &quot;-L&quot; &quot;&lt;sysroot&gt;/lib/rustlib/x86_64-unknown-linux-gnu/lib&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/snouty-89d16debb4347c01&quot; &quot;-Wl,--gc-sections&quot; &quot;-pie&quot; &quot;-Wl,-z,relro,-z,now&quot; &quot;-Wl,-O1&quot; &quot;-nodefaultlibs&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/deps/snouty_audit_data.o&quot; &quot;-Wl,-u,AUDITABLE_VERSION_INFO&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status

error: could not compile `snouty` (bin &quot;snouty&quot;) due to 1 previous error</pre>
