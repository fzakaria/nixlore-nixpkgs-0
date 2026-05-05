From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmer: 5.0.4 -> 7.1.0, add v8 support
Date: Tue, 05 May 2026 03:25:23 +0000
Message-ID: <516705.c4376331028@nixpkgs.nixlore.dev>
In-Reply-To: <516705@nixpkgs.nixlore.dev>
References: <516705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516705#issuecomment-4376331028
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516705`
Commit: [`5c45577e3289062b27dbe69a6551d9adf3baae90`](https://github.com/NixOS/nixpkgs/commit/5c45577e3289062b27dbe69a6551d9adf3baae90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c45577e3289062b27dbe69a6551d9adf3baae90..pull/516705/head))
Merge: [`d4ab72fc07440b09cc1f7a868fa5ad2521ab59af`](https://github.com/NixOS/nixpkgs/commit/d4ab72fc07440b09cc1f7a868fa5ad2521ab59af)

Logs: https://github.com/kilyanni/nixpkgs-review-gha/actions/runs/25354917754

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasmer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wasmer

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wasmer

---

Error logs: `x86_64-darwin`

wasmer
<pre>LLVM version: .

--------------
RULE EXECUTION
--------------

install -Dm755 target/release/wasmer /nix/store/3z902zc06hhavxrdw8hh1lkydq9l7i0m-wasmer-7.1.0/bin/wasmer
for header in lib/c-api/*.h; do install -Dm644 &quot;$header&quot; /nix/store/3z902zc06hhavxrdw8hh1lkydq9l7i0m-wasmer-7.1.0/include/$(basename $header); done
install -Dm644 lib/c-api/README.md /nix/store/3z902zc06hhavxrdw8hh1lkydq9l7i0m-wasmer-7.1.0/include/wasmer-README.md
# Make sure WASMER_INSTALL_PREFIX is set during build
unset WASMER_DIR; \
if pc=&quot;$(target/release/wasmer config --pkg-config 2&gt;/dev/null)&quot;; then \
	echo &quot;$pc&quot; | install -Dm644 /dev/stdin &quot;/nix/store/3z902zc06hhavxrdw8hh1lkydq9l7i0m-wasmer-7.1.0&quot;/lib/pkgconfig/wasmer.pc; \
else \
	echo 1&gt;&amp;2 &quot;WASMER_INSTALL_PREFIX was not set during build, not installing wasmer.pc&quot;; \
fi
install: skipping file &#x27;/dev/stdin&#x27;, as it was replaced while being copied
make: *** [Makefile:979: install-pkgconfig] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wasmer

---

Error logs: `aarch64-darwin`

wasmer
<pre>   Compiling colored v3.1.1
   Compiling humantime v2.3.0
   Compiling normpath v1.5.0
error: linking with `/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  &quot;/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/cc&quot; &quot;/nix/build/nix-21840-2351647068/source/target/release/deps/rustcaK709M/symbols.o&quot; &quot;&lt;2 object files omitted&gt;&quot; &quot;/nix/build/nix-21840-2351647068/source/target/release/deps/{libwasmer_cli-e7af36f287a5e805,liblzma_rs-017aeedfc7aff5fc,libcrc-3c62964d3e28364c,libcrc_catalog-2ea1ec2bb0995adb,libwasmer_napi-81ec7e29ce37ff0e,libdirs-da767274dd4613b7,libdirs_sys-6a9b22958f439c5b,liboption_ext-d8e06754d19261a9,libregex-0e33a0fc7d0aac0b,libpathdiff-f0e8f7277173b90d,libopener-093d4cd0e68b008d,libdotenvy-030c7d62d000318f,libhumantime-22d12e783557385d,libtracing_subscriber-ec2709636dcc9970,libtracing_serde-85faf207036189d4,libsharded_slab-c869176f261c019e,liblazy_static-513f20ebf97c906d,libmatchers-0f353c33ab8b3c16,libnu_ansi_term-afeb3989b8867606,libthread_local-02841ae94a3f22ef,libgit_version-52181296e63cd0f5,libwasmer_wast-addb95c3bfc5fb02,libindicatif-396b576f8267278b,libportable_atomic-8a9faa5c4c1f75d7,libunit_prefix-692b61fc38a1b474,libwasmer_wasix-3b6766e267b1cfc3,libwaker_fn-df60ae33e9b2b7fb,librusty_pool-c507d7640adb26d5,libnum_cpus-c88edd358c14ce39,libweezl-c5abdd5099261e22,libblake3-96939398d18a9d5a,libconstant_time_eq-dc294e8dbad7f028,libarrayvec-d0c9720946ac33a1,libarrayref-b990608c126a2a9e,libxxhash_rust-844dd8678705c082,libheapless-5fef8f2959ad6c74,libhash32-5c4f9c539622fe8c,libtermios-5cc79d92b3c977eb,libterminal_size-11476f0414f89a0e,libcooked_waker-deecdfec34a0a73e,libbus-0f32bb1987147444,librand-82dbabe4aef15306,libchacha20-ae8117aaed4f065b,libpetgraph-6b4cee5d22616366,libfixedbitset-d0b8c892a6ffd07e,libtokio_stream-713ed12585b15e51,libwcgi_host-79a9a98304aa74ce,libwcgi-5cf4a8b11e8af3fc,libhttp_serde-6880618fc23fc366,libwasmer_journal-22a6f0b15a856134,liblz4_flex-6699f82141b50bce,libvirtual_net-28cdc697837b43ac,libhyper_tungstenite-210049bfec6a676b,libtokio_tungstenite-937e2e3ffaac8168,libsmoltcp-52b6944ed313c78d,libmanaged-609bb399cf406661,libbincode-2380f64947aebaa7,libunty-212b59616405b74f,libiprange-c09a6ac2394f3bfd,libtokio_serde-31af0ae28bf83a71,librmp_serde-812fa4ba0db889b4,librmp-e34bac5099ec41b6,libserde_cbor-87ae987ae7eb53da,libhalf-1819dc7481de0e20,libbincode-212a5af8edc3c9ed,liblinked_hash_set-fb0cd5155e52cab9,liblinked_hash_map-88bb3bd920a86d3d,libwasmer_wasix_types-350eaf02f4ce95e1,libwai_bindgen_rust-2c30b0bd8515cf90,libnum_enum-4152dc4b7f1a4f9e,libvirtual_fs-2d9d34d5d8560567,libfs_extra-b827fe03014a5292,libdunce-edd7292b26eef666,libvirtual_mio-876c9f55b25da889,libreplace_with-d4d973c52eae1d30,libcargo_metadata-7499b39102127e6c,libcargo_platform-c09e37d7f605a5c7,libcamino-4505d3b00734b08d,libclap_mangen-3de742619a8f2ff9,libroff-48d1bb44ef0e2048,libclap_complete-1ca56cd86db3af90,libwasmer-f86cfff8c3f6162f,libwasmer_compiler_singlepass-0d2c6a75056525be,libdynasmrt-1d56240d5ac5317e,libbyteorder-5239892b72e943f9,libmemmap2-b35f2182bbd833a0,libwasmer_compiler_cranelift-1a29d7fc14f57d5e,libcranelift_frontend-2648d298cc746a02,libcranelift_codegen-162e1cdbaaa82814,libcranelift_assembler_x64-fafcc44017e45807,libcranelift_codegen_shared-a4b6b3de9ff505e0,libregalloc2-99cf6dd149bcff69,libhashbrown-70e912d423de5aca,libfoldhash-a023e881fd74d1ff,librustc_hash-9da61efcfe9719ed,libcranelift_control-d3780863fccfe2e0,libarbitrary-e855e98d096b7c3c,libcranelift_bforest-f8656d27f89bb8be,libcranelift_entity-72b07370ffe44b95,libcranelift_bitset-506f32565c69e96c,libwasmtime_internal_core-ce396002afc4251a,liblibm-2de8d9e354db147a,libderive_more-5a82f171c78bfcb7,libwat-57f53e6da14d7d3e,libwast-1ac662c550cac976,libwasm_encoder-f46538c5297fa1f2,libleb128fmt-3645f36f86fe410c,libwasmer_compiler-aeb7945f5a17812e,librayon-90c69ea63f6b0ef3,librayon_core-a39307be5dd3e414,librangemap-905bd2056a0c5139,libself_cell-64c3d430ceb2ba22,libobject-80d424bd55e12540,libruzstd-37b89a3e35deb33c,libtwox_hash-cd0804df1923d752,libwhich-9f0ec36aaa2705f5,libwasmer_vm-36e204f02c984ac3,libcrossbeam_queue-c8c2aca30668ff8c,libregion-9f62e86b2a2d4776,libmach2-b33e1b527601b817,libbitflags-ccea338c15ef9dd4,liblibunwind-3ad88f4ae296d70a,libmach2-0e0b76175f5358bb,libgimli-aa80d447fe2d9c4d,libcorosensei-68ba4e6016562a89,libfnv-32ea7575e663d85b,libdashmap-e71260d80daee5a7,libhashbrown-8a66fa213778f037,libmemoffset-0fbda32dcbb35367,libbacktrace-4f4a06f43c8f6228,libobject-2556ba240429865f,libaddr2line-b0db7e7a92a9de32,libgimli-9c063838bd73c0aa,librustc_demangle-8c241cc52406df0e,libitertools-1ca3c30b201df7ec,libeither-1ad28504c1dc1d59,libcrossbeam_channel-38e16323f2917055,libwasmer_sdk-0a66708a542d0922,libzip-08459b9a5b8e8492,libzopfli-51032c9ce83d60d2,libsimd_adler32-a7f54402c71456f9,libbumpalo-807c3d5605f7add9,liballocator_api2-cb122aecea8aea0c,libtyped_path-84937023fcb7ecb5,libcrc32fast-04bbe42ee23cb1d3,libcomfy_table-d22a511fb61e543a,libunicode_segmentation-66cb5fd0515a77b3,libcrossterm-260442a2e496b85b,libparking_lot-08c53e6c35f7c520,libparking_lot_core-909899890217e541,liblock_api-a76c0a1245788702,libscopeguard-5264e0894e7ff217,libdialoguer-a22f0094e42dcb9f,libshell_words-1870af4fd8cbd589,libconsole-ef46d88dc87fd439,libunicode_width-b24a09ef29608673,libcolored-14282b70ae206e40,libwasmer_backend_api-68041957a3891b45,libharsh-9d348570bce8d298,libserde_path_to_error-c5e1326695d2a931,libgraphql_ws_client-7df7022f918f1416,libfutures_timer-5fcf4e472a3b1145,libasync_channel-ac45e0d6a97bfd73,libevent_listener_strategy-224fc020ae439c5c,libevent_listener-4508d647629d7954,libconcurrent_queue-b94f910adb3fbcca,libfutures_lite-e3d99b0b2d45bd29,libparking-1e2d8ec2066369ee,libasync_tungstenite-7fae1e3f1e147509,librustls_native_certs-4e4107dda2b1e1eb,libtungstenite-65710f664103cb45,libdata_encoding-4b6022f32b1370f6,librand-575db7309047c025,librand_chacha-bf3b5bc6fada2e42,libppv_lite86-1288bae068d696f9,librand_core-79286918bb67770d,libgetrandom-84f5dece863aa2b8,libutf8-2ccaf6871562bc93,libsha1-d1a51b2148e64a6a,libwasmer_package-7cd69bfbbe6c0fe1,libwasmer_types-92c1b3a14b98bd08,libmore_asserts-fc3655737d742d1b,libtarget_lexicon-5355f8f4b6eff4aa,libenumset-7b7f82acd70d33bc,libenum_iterator-382c8ff9ede59b03,libwasmparser-6c990bc7fd2605d4,librkyv-af8eb1e5679c80fa,librend-4d02a430341dbdc0,libmunge-d4617696cbf4a044,libbytecheck-31cd3d7e4f2ed9df,libsimdutf8-3743dd1d9959565c,librancor-d6570f8d99647fef,libptr_meta-a79d1c0bbdb318cd,libtempfile-126e836c0a454b94,libgetrandom-3e1ad221454233a2,librand_core-048fe16626beebae,libfastrand-8aac2d3c2bc3016f,libtar-99581c5b0f193d9d,libxattr-fe4d8f0908baab36,librustix-2a0bbfd12c1f0b2a,libfiletime-f68124ab9ea0464a,libsha2-9374834635b9956a,libcpufeatures-605ca58d76851683,libdigest-bcddc8d53a353066,libconst_oid-00d4fe1ad1b3c125,libcrypto_common-0b4a1a57a3ad2616,libblock_buffer-86d1874372309bfd,libhybrid_array-3803d74ac40c8701,libwebc-ce9a9acf136f3d1b,libleb128-64f1dc243212798d,libpath_clean-29c1f974431e76e1,libignore-3ecb893c9900db0c,libwalkdir-fe011e28dffe0f63,libsame_file-c8a78e645e047c2f,libcrossbeam_deque-816bf983282882a2,libcrossbeam_epoch-c454cd6eef8d5b4d,libcrossbeam_utils-973bc452719ab5cc,libglobset-e26437a3cb4a40a1,libregex_automata-6082c4561c1efa57,libregex_syntax-65e744202b39f09a,libbstr-2b308b0b2dff055c,libaho_corasick-bb6941ed4d076a16,liblexical_sort-a0a59959ad6f9afc,libany_ascii-b4058470c5f530ae,libshared_buffer-a1d8d28eb65c7653,libmemmap2-7bb6867038389cfd,libsha2-03adf502a1c7ed6e,libdigest-2cb81014c4919663,libblock_buffer-40cbd84ed14d70b6,libcrypto_common-318dfc7d439af46f,libgeneric_array-266d6cc4d536796c,libtypenum-811f1383610ce087,libwasmer_config-47a4240fdd1e0779,libtoml-d3d6043a5c28d7b8,libtoml_writer-e81d8a36ea05f373,libtoml_parser-8398c92173cc1ce7,libwinnow-b701f233ba284897,libserde_spanned-62a8bda6b0f1de52,libtoml_datetime-8aad2c4388021a52,libciborium-cf4a09ad768b48e5,libciborium_ll-35cbfeaeec4f9382,libhalf-c0358975f06848de,libcfg_if-4f539f9ab008be46,libzerocopy-ceaab84b50f1c8cf,libciborium_io-27046d267dd2b76a,libhex-1183469e78ff9357,libserde_yaml-0063cc9b00eab6a0,libryu-8c07f0f10a1b100b,libunsafe_libyaml-8d068cc47fb511f1,libsaffron-c261ad39e35b2ec6,libnom-782480bfcf3c0397,libchrono-a9b2d2cfc00d8081,libnum_traits-558124d9cfda0e9d,libderive_builder-a5860e14c604cfad,libthiserror-cc5293771cdc63e2,libsemver-5e2a83fb15d95716,libbytesize-83e7eb3541093dde,libschemars-5b51e73af2c54854,libdyn_clone-ecd5be2c404104cd,libindexmap-4258b9db381afa47,libequivalent-fac8ef2dac0e57a9,libhashbrown-273a4667a4493f0b,libfoldhash-a6e44f0ae2da27a2,libtime-a80344ffdcbd6988,libtime_core-bb6aba1798dd021a,libnum_conv-d826d08eab837f51,libderanged-9ed95288796b0df4,libpowerfmt-59c40248765e5867,libmerge_streams-06c807052ecca59a,libpin_project-55ef2e26efae7311,libfutures-092d7fc660fec64b,libfutures_executor-c10bfc274de7c4f5,libcynic-86fcf302f6f95055,libreqwest-302d75eb3afcad8e,librustls_platform_verifier-2913a7b31c9b2249,libsecurity_framework-08578601c4ab7226,libsecurity_framework_sys-6d063fa00516649f,libcore_foundation-6b8247f585621fa2,libcore_foundation_sys-c0da1cb902090047,libhyper_rustls-a2b4b621a651d6eb,libtokio_rustls-b171e05720af8b29,librustls-4ce6b0b3bafb15db,libsubtle-bb85f166a28e5e47,libwebpki-970add9925994615,libuntrusted-427cc292e516ace8,libaws_lc_rs-2bcc60f5838c3ecd,libaws_lc_sys-1215de4558d0f300,librustls_pki_types-e9f02148af77d915,libzeroize-4917717a8f32aab2,libserde_json-43e8033a820594f5,libzmij-d825e5b653725d14,libmime_guess-d49918279276de1b,libunicase-66d84e7375bb7e47,libmime-13fac496b326d569,libtower_http-ec9934fec3507536,libbitflags-9b504bb28f015299,libiri_string-9728275e36860353,libasync_compression-5d2e0b84b33252c4,libcompression_codecs-1ce2731ea904ab94,libzstd-0316b466e81c8395,libzstd_safe-7fd5515cde45fb4e,libzstd_sys-8ffeb0e4b18da858,libflate2-c248ff830fd04542,libzlib_rs-45d3ec0009dd1c06,libcompression_core-cd5ef3f12ae82ea0,libtower-7967ddae704bab2f,libtower_layer-aa861d20e2d44f93,libhyper_util-5d41ec80b5cbcfab,libbase64-4361db0ae4b9c983,libipnet-b646f64734333254,libtower_service-0fe122fc693d4a42,libtracing-9d99a8ffd42a889c,libtracing_core-2fd64c8ab99c019f,libonce_cell-32f3ef7d28e9074f,libhyper-57067f0ee1eaea8e,libwant-c83eafa32e11f0ea,libtry_lock-3b49131489c5753a,libhttparse-e3c13cb37d1e9204,libpin_utils-117c7b59405da879,libatomic_waker-72b894b010746cc2,libhttpdate-47e343d42f7b9baf,libtokio_util-04299de70476bc54,libtokio-ae7ab70af5154a30,libsignal_hook_registry-af343b761205885f,liberrno-5d3795a075e55e7e,libsocket2-2795c535f98b5e38,libmio-6c7c9be8a3f1b2cb,liblibc-b29ec5d874599f35,libhttp_body_util-bd21faf757fc22be,libhttp_body-1f9500b446ee7158,liblog-e93445a19b69f351,libfutures_util-e26d4103603e6918,libmemchr-f4fc90d762d93982,libfutures_io-6d523df3512a3af0,libslab-c928041c4e6d633b,libfutures_channel-c6e376684c1e20c1,libpin_project_lite-d16810d0850e9f20,libfutures_sink-55d3285bac2946fc,libfutures_task-a5f556c804b2b0a4,liburl-6d096087a079f6e4,libidna-2b27709cadbb0893,libutf8_iter-bf3eb773fb518cfd,libidna_adapter-4099baaf83d76cbd,libicu_properties-cd058091f499d749,libicu_properties_data-bdc2dec9c030c167,libicu_normalizer-2821defc5b7c6bfe,libsmallvec-420a8e61dbb811a6,libicu_normalizer_data-56dae6b5fa802fa2,libicu_collections-416cf05d1108f2e4,libpotential_utf-572b77303e2929c2,libicu_provider-facd04a750a7bda4,libicu_locale_core-1910c9e1891116d6,libtinystr-d857020a2c393b3b,liblitemap-7266eebbb84c1093,libwriteable-f7a54185f096c17a,libzerovec-9d33fd16798887ff,libzerotrie-05ba0788ab81e63c,libyoke-6d7217ff5821c786,libstable_deref_trait-faacd524ba89998a,libzerofrom-2eca5e373a09de47,libform_urlencoded-ff030de40dfee1bc,libpercent_encoding-2e99775674f6eba3,libhttp-dac29aaa9d43988a,libitoa-aef801fb627eafd6,libbytes-3ef78c1cc592d695,libsync_wrapper-0ac8a0132eed02ef,libfutures_core-20cc22831b2fe00a,libthiserror-29863e14912845c5,libref_cast-008cc60a8fa89aef,libstatic_assertions-2969e75e81019e33,libserde-3930e7e96b7dbce2,libserde_core-74173fe498016314,libclap-411f0fa8ba25cd66,libclap_builder-c0bb782087a0e067,libstrsim-f7da7917557cbbf0,libanstream-faded018143e1692,libanstyle_query-ee8f2a491d3e8d1e,libis_terminal_polyfill-c9dd576040acbce4,libcolorchoice-f23c4cda06c23b59,libanstyle_parse-61a037256de94bab,libutf8parse-9ae4ba95b4a9367f,libclap_lex-f2aaa32ff721d4d0,libanstyle-33dec7a1f6f78b5c,libanyhow-564462a27b196fa2}.rlib&quot; &quot;&lt;sysroot&gt;/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib&quot; &quot;-lc++&quot; &quot;-lc&quot; &quot;-framework&quot; &quot;Security&quot; &quot;-framework&quot; &quot;CoreFoundation&quot; &quot;-liconv&quot; &quot;-lSystem&quot; &quot;-lc&quot; &quot;-lm&quot; &quot;-arch&quot; &quot;arm64&quot; &quot;-mmacosx-version-min=14.0.0&quot; &quot;-L&quot; &quot;/nix/build/nix-21840-2351647068/source/target/release/build/aws-lc-sys-0b7100ebea3e2ef0/out&quot; &quot;-L&quot; &quot;/nix/build/nix-21840-2351647068/source/target/release/build/zstd-sys-378521351c927f0a/out&quot; &quot;-L&quot; &quot;/nix/build/nix-21840-2351647068/source/target/release/build/wasmer-napi-bc2fb54f216afd52/out&quot; &quot;-L&quot; &quot;/nix/build/nix-21840-2351647068/source/target/release/build/blake3-d69f8d35500a4714/out&quot; &quot;-L&quot; &quot;/nix/store/z7zz4h58ymzz8y28szyfsjzyhyby6nih-wasmer-v8-prebuilt-11.9.2/lib&quot; &quot;-o&quot; &quot;/nix/build/nix-21840-2351647068/source/target/release/deps/wasmer-bd40e47ffaaa808a&quot; &quot;-Wl,-dead_strip&quot; &quot;-nodefaultlibs&quot;
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Undefined symbols for architecture arm64:
            &quot;typeinfo for v8::ValueSerializer::Delegate&quot;, referenced from:
                typeinfo for (anonymous namespace)::StructuredCloneSerializerDelegate in libwasmer_napi-81ec7e29ce37ff0e.rlib(a61a0efb84edfa4c-unofficial_napi.o)
                typeinfo for (anonymous namespace)::SerializerContext in libwasmer_napi-81ec7e29ce37ff0e.rlib(a61a0efb84edfa4c-unofficial_napi.o)
            &quot;typeinfo for v8::ValueDeserializer::Delegate&quot;, referenced from:
                typeinfo for (anonymous namespace)::StructuredCloneDeserializerDelegate in libwasmer_napi-81ec7e29ce37ff0e.rlib(a61a0efb84edfa4c-unofficial_napi.o)
                typeinfo for (anonymous namespace)::DeserializerContext in libwasmer_napi-81ec7e29ce37ff0e.rlib(a61a0efb84edfa4c-unofficial_napi.o)
          ld: symbol(s) not found for architecture arm64
          clang: error: linker command failed with exit code 1 (use -v to see invocation)

error: could not compile `wasmer-cli` (bin &quot;wasmer&quot;) due to 1 previous error
make: *** [Makefile:463: build-wasmer] Error 101</pre>
