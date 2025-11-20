From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ccextractor: Build failure on unstable
Date: Thu, 20 Nov 2025 10:19:41 +0000
Message-ID: <463432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463432
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I want to build it and see errors, see relevant log output.
I'm unsure if this is related to ccextractor itself or nix.

### Steps to reproduce

Build ccextractor

### Expected behaviour

No build errors

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8ykid1w4vvrb9wy9z2f08scm1lz1l7db-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/y70r97jxbilyixnb9jb137s6hphj99g8-remove-default-commit-hash.patch
patching file src/CMakeLists.txt
applying patch /nix/store/v9gyw2n26wd8jrrkbbq7c4yh5byaw582-remove-vendored-libraries.patch
patching file src/CMakeLists.txt
patching file src/lib_ccx/CMakeLists.txt
patching file src/lib_ccx/params.c
applying patch /nix/store/n4q6xcldqy6xmyfvm872i8d9z3y3w2di-use-rsmpeg-0.15.patch
patching file src/rust/Cargo.lock
Hunk #1 succeeded at 898 (offset 233 lines).
Hunk #2 succeeded at 943 with fuzz 2 (offset 233 lines).
patching file src/rust/Cargo.toml
Hunk #1 succeeded at 15 with fuzz 1.
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/src/rust/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/share/doc/CCExtractor -DCMAKE_INSTALL_INFODIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/include -DCMAKE_INSTALL_SBINDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20/lib -DCMAKE_STRIP=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/334blshmisr1nhdjn15x86ibszaal4l4-ccextractor-0.94-unstable-2025-05-20 -DCMAKE_CTEST_ARGUMENTS:STRING=--verbose -DGIT_COMMIT_HASH:STRING=407d0f4e93611c5b0ceb14b7fc01d4a4c2e90433 -DWITH_OCR:BOOL=TRUE -DWITH_HARDSUBX:BOOL=TRUE
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Commit : 407d0f4e93611c5b0ceb14b7fc01d4a4c2e90433
-- Compilation Date: 1980-01-01
-- Found PkgConfig: /nix/store/jdphp8w273n02mxi9gdpdyy0qqsha70r-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'gpac'
--   Found gpac, version 2.4
-- Checking for module 'libprotobuf-c'
--   Found libprotobuf-c, version 1.5.2
-- Checking for module 'libpng'
--   Found libpng, version 1.6.50
-- Checking for module 'zlib'
--   Found zlib, version 1.3.1
-- Checking for module 'libutf8proc'
--   Found libutf8proc, version 2.11.0
-- Checking for module 'freetype2'
--   Found freetype2, version 26.2.20
-- Checking for module 'tesseract'
--   Found tesseract, version 5.5.1
-- Checking for module 'lept'
--   Found lept, version 1.85.0
-- Checking for module 'libavformat'
--   Found libavformat, version 62.3.100
-- Checking for module 'libavutil'
--   Found libavutil, version 60.8.100
-- Checking for module 'libavcodec'
--   Found libavcodec, version 62.11.100
-- Checking for module 'libavfilter'
--   Found libavfilter, version 11.4.100
-- Checking for module 'libswscale'
--   Found libswscale, version 9.1.100
-- Rust Target: x86_64-unknown-linux-gnu
-- Determining required link libraries for target x86_64-unknown-linux-gnu
-- Required static libs for target x86_64-unknown-linux-gnu: gcc_s;util;rt;pthread;m;dl;c
-- Required link flags for target x86_64-unknown-linux-gnu: 
-- Found Rust: /nix/store/pw6j8mfpz3j9jf5vmxcn5q2b55s6ifri-rustc-wrapper-1.90.0/bin/rustc (found version "1.90.0")
-- Using Corrosion as a subdirectory
-- rustc >= MSRV(1.54.0)
-- Configuring done (3.3s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j3
[0/84] cd /build/source/src/rust && /nix/store/44rvi6xdaaj9ii92n1crrdvj73nw9pbg-cmake-4.1.2/bin/cmake -E env CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc CC_x86_64_unknown_linux_gnu=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc CXX_x86_64_unknown_linux_gnu=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/g++ AR_x86_64_unknown_linux_gnu=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar CORROSION_BUILD_DIR=/build/source/build/rust CARGO_BUILD_RUSTC=/nix/store/pw6j8mfpz3j9jf5vmxcn5q2b55s6ifri-rustc-wrapper-1.90.0/bin/rustc /nix/store/7p3nmbil903hjk0b66a0073s8kynaygg-cargo-1.90.0/bin/cargo rustc --lib --target=x86_64-unknown-linux-gnu --features=hardsubx_ocr --package ccx_rust --manifest-path /build/source/src/rust/Cargo.toml --target-dir /build/source/build/./cargo/build --profile=release -- -Cdefault-linker-libraries=yes
   Compiling proc-macro2 v1.0.94
   Compiling unicode-ident v1.0.18
   Compiling libc v0.2.170
   Compiling glob v0.3.2
   Compiling memchr v2.7.4
   Compiling clang-sys v1.8.1
   Compiling rustix v0.38.44
   Compiling quote v1.0.39
   Compiling aho-corasick v1.1.3
   Compiling minimal-lexical v0.2.1
   Compiling syn v2.0.99
   Compiling either v1.15.0
   Compiling cfg-if v1.0.0
   Compiling regex-syntax v0.8.5
   Compiling linux-raw-sys v0.4.15
   Compiling bitflags v2.9.0
   Compiling regex-automata v0.4.9
   Compiling synstructure v0.13.1
   Compiling libloading v0.8.6
   Compiling nom v7.1.3
   Compiling home v0.5.11
   Compiling which v4.4.2
   Compiling zerofrom-derive v0.1.6
   Compiling cexpr v0.6.0
   Compiling regex v1.11.1
   Compiling shlex v1.3.0
   Compiling log v0.4.26
   Compiling lazy_static v1.5.0
   Compiling rustc-hash v1.1.0
   Compiling lazycell v1.3.0
   Compiling zerofrom v0.1.6
   Compiling yoke-derive v0.7.5
   Compiling syn v1.0.109
   Compiling stable_deref_trait v1.2.0
   Compiling zerovec-derive v0.10.3
   Compiling yoke v0.7.5
   Compiling pkg-config v0.3.32
   Compiling zerovec v0.10.4
   Compiling displaydoc v0.2.5
   Compiling bindgen v0.64.0
   Compiling tinystr v0.7.6
   Compiling peeking_take_while v0.1.2
   Compiling litemap v0.7.5
   Compiling writeable v0.5.5
   Compiling bitflags v1.3.2
   Compiling icu_locid v1.5.0
   Compiling icu_provider_macros v1.5.0
   Compiling once_cell v1.20.3
   Compiling prettyplease v0.2.30
   Compiling icu_provider v1.5.0
   Compiling icu_locid_transform_data v1.5.0
   Compiling icu_locid_transform v1.5.0
   Compiling icu_collections v1.5.0
   Compiling autocfg v1.4.0
   Compiling camino v1.1.9
   Compiling bindgen v0.69.5
   Compiling equivalent v1.0.2
   Compiling serde v1.0.218
   Compiling hashbrown v0.15.2
   Compiling icu_properties_data v1.5.0
   Compiling icu_properties v1.5.1
   Compiling leptonica-sys v0.4.6
   Compiling indexmap v2.7.1
   Compiling num-traits v0.2.19
   Compiling itertools v0.12.1
   Compiling write16 v1.0.0
   Compiling smallvec v1.14.0
   Compiling rustversion v1.0.20
   Compiling toml_datetime v0.6.8
   Compiling winnow v0.5.40
   Compiling rand_core v0.6.4
   Compiling siphasher v1.0.1
   Compiling utf16_iter v1.0.5
   Compiling utf8_iter v1.0.4
   Compiling icu_normalizer_data v1.5.0
   Compiling icu_normalizer v1.5.0
   Compiling phf_shared v0.11.3
   Compiling rand v0.8.5
   Compiling toml_edit v0.19.15
   Compiling thiserror v1.0.69
   Compiling utf8parse v0.2.2
   Compiling heck v0.5.0
   Compiling anstyle-parse v0.2.6
   Compiling rusty_ffmpeg v0.14.1+ffmpeg.7.0
   Compiling toml v0.5.11
   Compiling proc-macro-crate v1.3.1
   Compiling phf_generator v0.11.3
   Compiling idna_adapter v1.2.0
   Compiling tesseract-sys v0.5.15
   Compiling thiserror-impl v1.0.69
   Compiling powerfmt v0.2.0
   Compiling time-core v0.1.3
   Compiling is_terminal_polyfill v1.70.1
   Compiling anstyle-query v1.1.2
   Compiling num-conv v0.1.0
   Compiling colorchoice v1.0.3
   Compiling paste v1.0.15
   Compiling anstyle v1.0.10
   Compiling percent-encoding v2.3.1
   Compiling form_urlencoded v1.2.1
   Compiling anstream v0.6.18
   Compiling time-macros v0.2.20
   Compiling deranged v0.3.11
   Compiling idna v1.0.3
   Compiling phf_macros v0.11.3
   Compiling num_enum_derive v0.6.1
   Compiling find-crate v0.6.3
   Compiling strsim v0.11.1
   Compiling convert_case v0.4.0
   Compiling palette v0.6.1
   Compiling itoa v1.0.15
   Compiling clap_lex v0.7.4
   Compiling clap_builder v4.5.31
   Compiling time v0.3.39
   Compiling derive_more v0.99.19
   Compiling num_enum v0.6.1
   Compiling palette_derive v0.6.1
   Compiling phf v0.11.3
   Compiling url v2.5.4
   Compiling crc32fast v1.4.2
   Compiling strum_macros v0.26.4
   Compiling approx v0.5.1
   Compiling clap_derive v4.5.28
   Compiling atty v0.2.14
   Compiling ccx_rust v0.1.0 (/build/source/src/rust)
   Compiling strum v0.26.3
   Compiling termcolor v1.4.1
   Compiling heck v0.4.1
   Compiling humantime v2.1.0
   Compiling env_logger v0.8.4
   Compiling strum_macros v0.25.3
   Compiling lib_ccxr v0.1.0 (/build/source/src/rust/lib_ccxr)
   Compiling clap v4.5.31
   Compiling rsmpeg v0.15.1+ffmpeg.7.0
   Compiling encoding_rs v0.8.35
   Compiling num-integer v0.1.46
   Compiling strum v0.25.0
    Finished `release` profile [optimized] target(s) in 2m 18s
[1/84] Building C object lib_ccx/CMakeFiles/ccx.dir/__/thirdparty/lib_hash/sha2.c.o
/build/source/src/thirdparty/lib_hash/sha2.c:567:32: warning: argument 1 of type 'sha2_byte[]' {aka 'unsigned char[]'} with mismatched bound [-Warray-parameter=]
  567 | void CC_SHA256_Final(sha2_byte digest[], SHA256_CTX* context) {
      |                      ~~~~~~~~~~^~~~~~~~
In file included from /build/source/src/thirdparty/lib_hash/sha2.c:36:
/build/source/src/thirdparty/lib_hash/sha2.h:153:22: note: previously declared as 'u_int8_t[32]' {aka 'unsigned char[32]'}
  153 | void CC_SHA256_Final(u_int8_t[SHA256_DIGEST_LENGTH], SHA256_CTX*);
      |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.c:630:44: warning: argument 2 of type 'char[]' with mismatched bound [-Warray-parameter=]
  630 | char *SHA256_End(SHA256_CTX* context, char buffer[]) {
      |                                       ~~~~~^~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.h:154:31: note: previously declared as 'char[65]'
  154 | char* SHA256_End(SHA256_CTX*, char[SHA256_DIGEST_STRING_LENGTH]);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.c:930:32: warning: argument 1 of type 'sha2_byte[]' {aka 'unsigned char[]'} with mismatched bound [-Warray-parameter=]
  930 | void CC_SHA512_Final(sha2_byte digest[], SHA512_CTX* context) {
      |                      ~~~~~~~~~~^~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.h:165:22: note: previously declared as 'u_int8_t[64]' {aka 'unsigned char[64]'}
  165 | void CC_SHA512_Final(u_int8_t[SHA512_DIGEST_LENGTH], SHA512_CTX*);
      |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.c:959:47: warning: argument 2 of type 'char[]' with mismatched bound [-Warray-parameter=]
  959 | char *CC_SHA512_End(SHA512_CTX* context, char buffer[]) {
      |                                          ~~~~~^~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.h:166:34: note: previously declared as 'char[129]'
  166 | char* CC_SHA512_End(SHA512_CTX*, char[SHA512_DIGEST_STRING_LENGTH]);
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.c:1005:32: warning: argument 1 of type 'sha2_byte[]' {aka 'unsigned char[]'} with mismatched bound [-Warray-parameter=]
 1005 | void CC_SHA384_Final(sha2_byte digest[], SHA384_CTX* context) {
      |                      ~~~~~~~~~~^~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.h:159:22: note: previously declared as 'u_int8_t[48]' {aka 'unsigned char[48]'}
  159 | void CC_SHA384_Final(u_int8_t[SHA384_DIGEST_LENGTH], SHA384_CTX*);
      |                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.c:1034:44: warning: argument 2 of type 'char[]' with mismatched bound [-Warray-parameter=]
 1034 | char *SHA384_End(SHA384_CTX* context, char buffer[]) {
      |                                       ~~~~~^~~~~~~~
/build/source/src/thirdparty/lib_hash/sha2.h:160:31: note: previously declared as 'char[97]'
  160 | char* SHA384_End(SHA384_CTX*, char[SHA384_DIGEST_STRING_LENGTH]);
      |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[3/84] Building C object lib_ccx/CMakeFiles/ccx.dir/zvbi/decoder.c.o
/build/source/src/lib_ccx/zvbi/decoder.c: In function 'vbi_raw_decoder_resize':
/build/source/src/lib_ccx/zvbi/decoder.c:531:25: warning: variable 'service_set' set but not used [-Wunused-but-set-variable]
  531 |         vbi_service_set service_set;
      |                         ^~~~~~~~~~~
[4/84] Building C object lib_ccx/CMakeFiles/ccx.dir/zvbi/raw_decoder.c.o
/build/source/src/lib_ccx/zvbi/raw_decoder.c: In function 'add_job_to_pattern':
/build/source/src/lib_ccx/zvbi/raw_decoder.c:746:17: warning: variable 'pattern_end' set but not used [-Wunused-but-set-variable]
  746 |         int8_t *pattern_end;
      |                 ^~~~~~~~~~~
/build/source/src/lib_ccx/zvbi/raw_decoder.c: In function 'vbi3_raw_decoder_debug':
/build/source/src/lib_ccx/zvbi/raw_decoder.c:1092:36: warning: variable 'sp_lines' set but not used [-Wunused-but-set-variable]
 1092 |         _vbi3_raw_decoder_sp_line *sp_lines;
      |                                    ^~~~~~~~
[5/84] Building C object lib_ccx/CMakeFiles/ccx.dir/zvbi/sampling_par.c.o
/build/source/src/lib_ccx/zvbi/sampling_par.c: In function '_vbi_sampling_par_from_services_log':
/build/source/src/lib_ccx/zvbi/sampling_par.c:432:24: warning: variable 'margin' set but not used [-Wunused-but-set-variable]
  432 |                 double margin;
      |                        ^~~~~~
[12/84] Building C object lib_ccx/CMakeFiles/ccx.dir/ccx_common_common.c.o
/build/source/src/lib_ccx/ccx_common_common.c: In function 'add_cc_sub_text':
/build/source/src/lib_ccx/ccx_common_common.c:77:17: warning: '__builtin_strncpy' specified bound 4 equals destination size [-Wstringop-truncation]
   77 |                 strncpy(sub->info, info, 4);
      |                 ^
[21/84] Building C object lib_ccx/CMakeFiles/ccx.dir/ccx_decoders_isdb.c.o
In function 'parse_statement',
    inlined from 'parse_data_unit' at /build/source/src/lib_ccx/ccx_decoders_isdb.c:1285:4,
    inlined from 'parse_caption_statement_data.isra' at /build/source/src/lib_ccx/ccx_decoders_isdb.c:1305:8:
/build/source/src/lib_ccx/ccx_decoders_isdb.c:1266:21: warning: 'ret' may be used uninitialized [-Wmaybe-uninitialized]
 1266 |                 buf += ret;
      |                     ^~
/build/source/src/lib_ccx/ccx_decoders_isdb.c: In function 'parse_caption_statement_data.isra':
/build/source/src/lib_ccx/ccx_decoders_isdb.c:1237:13: note: 'ret' was declared here
 1237 |         int ret;
      |             ^~~
[39/84] Building C object lib_ccx/CMakeFiles/ccx.dir/ccx_encoders_webvtt.c.o
/build/source/src/lib_ccx/ccx_encoders_webvtt.c: In function 'write_cc_buffer_as_webvtt':
/build/source/src/lib_ccx/ccx_encoders_webvtt.c:484:70: warning: 'color_events' may be used uninitialized [-Wmaybe-uninitialized]
  484 |                                         int open_color = color_events[j] & 0xFF; // Last 16 bytes
      |                                                          ~~~~~~~~~~~~^~~
/build/source/src/lib_ccx/ccx_encoders_webvtt.c:457:30: note: 'color_events' was declared here
  457 |                         int *color_events;
      |                              ^~~~~~~~~~~~
/build/source/src/lib_ccx/ccx_encoders_webvtt.c:474:68: warning: 'font_events' may be used uninitialized [-Wmaybe-uninitialized]
  474 |                                         int open_font = font_events[j] & 0xFF; // Last 16 bytes
      |                                                         ~~~~~~~~~~~^~~
/build/source/src/lib_ccx/ccx_encoders_webvtt.c:458:30: note: 'font_events' was declared here
  458 |                         int *font_events;
      |                              ^~~~~~~~~~~
[44/84] Building C object lib_ccx/CMakeFiles/ccx.dir/ccx_gxf.c.o
In function 'read_packet',
    inlined from 'ccx_gxf_get_more_data' at /build/source/src/lib_ccx/ccx_gxf.c:1688:8:
/build/source/src/lib_ccx/ccx_gxf.c:1613:9: warning: 'type' may be used uninitialized [-Wmaybe-uninitialized]
 1613 |         switch (type)
      |         ^~~~~~
/build/source/src/lib_ccx/ccx_gxf.c: In function 'ccx_gxf_get_more_data':
/build/source/src/lib_ccx/ccx_gxf.c:1609:20: note: 'type' was declared here
 1609 |         GXFPktType type;
      |                    ^~~~
In function 'parse_mpeg_packet',
    inlined from 'parse_media' at /build/source/src/lib_ccx/ccx_gxf.c:1504:3,
    inlined from 'read_packet' at /build/source/src/lib_ccx/ccx_gxf.c:1620:10,
    inlined from 'ccx_gxf_get_more_data' at /build/source/src/lib_ccx/ccx_gxf.c:1688:8:
/build/source/src/lib_ccx/ccx_gxf.c:1228:18: warning: 'mpeg_pic_size' may be used uninitialized [-Wmaybe-uninitialized]
 1228 |         result = buffered_read(demux, data->buffer + data->len, len);
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/lib_ccx/ccx_gxf.c: In function 'ccx_gxf_get_more_data':
/build/source/src/lib_ccx/ccx_gxf.c:1398:22: note: 'mpeg_pic_size' was declared here
 1398 |         unsigned int mpeg_pic_size;
      |                      ^~~~~~~~~~~~~
In function 'parse_media',
    inlined from 'read_packet' at /build/source/src/lib_ccx/ccx_gxf.c:1620:10,
    inlined from 'ccx_gxf_get_more_data' at /build/source/src/lib_ccx/ccx_gxf.c:1688:8:
/build/source/src/lib_ccx/ccx_gxf.c:1503:17: warning: 'mpeg_frame_desc_flag' may be used uninitialized [-Wmaybe-uninitialized]
 1503 |                 set_mpeg_frame_desc(ctx->vid_track, mpeg_frame_desc_flag);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/lib_ccx/ccx_gxf.c: In function 'ccx_gxf_get_more_data':
/build/source/src/lib_ccx/ccx_gxf.c:1399:22: note: 'mpeg_frame_desc_flag' was declared here
 1399 |         unsigned int mpeg_frame_desc_flag;
      |                      ^~~~~~~~~~~~~~~~~~~~
[47/84] Building C object lib_ccx/CMakeFiles/ccx.dir/dvb_subtitle_decoder.c.o
In function 'write_dvb_sub',
    inlined from 'dvbsub_handle_display_segment' at /build/source/src/lib_ccx/dvb_subtitle_decoder.c:1742:2:
/build/source/src/lib_ccx/dvb_subtitle_decoder.c:1666:27: warning: 'region' may be used uninitialized [-Wmaybe-uninitialized]
 1666 |                 int ret = ocr_rect(ctx->ocr_ctx, rect, &ocr_str, region->bgcolor, dec_ctx->ocr_quantmode);
      |                           ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/src/lib_ccx/dvb_subtitle_decoder.c: In function 'dvbsub_handle_display_segment':
/build/source/src/lib_ccx/dvb_subtitle_decoder.c:1492:23: note: 'region' was declared here
 1492 |         DVBSubRegion *region;
      |                       ^~~~~~
[51/84] Building C object lib_ccx/CMakeFiles/ccx.dir/general_loop.c.o
/build/source/src/lib_ccx/general_loop.c: In function 'general_loop':
/build/source/src/lib_ccx/general_loop.c:1062:35: warning: 'ret' may be used uninitialized [-Wmaybe-uninitialized]
 1062 |                         int ret = process_non_multiprogram_general_loop(ctx,
      |                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 1063 |                                                                         &datalist,
      |                                                                         ~~~~~~~~~~
 1064 |                                                                         &data_node,
      |                                                                         ~~~~~~~~~~~
 1065 |                                                                         &dec_ctx,
      |                                                                         ~~~~~~~~~
 1066 |                                                                         &enc_ctx,
      |                                                                         ~~~~~~~~~
 1067 |                                                                         &min_pts,
      |                                                                         ~~~~~~~~~
 1068 |                                                                         ret,
      |                                                                         ~~~~
 1069 |                                                                         &caps);
      |                                                                         ~~~~~~
/build/source/src/lib_ccx/general_loop.c:1062:29: note: 'ret' was declared here
 1062 |                         int ret = process_non_multiprogram_general_loop(ctx,
      |                             ^~~
[52/84] Building C object lib_ccx/CMakeFiles/ccx.dir/hardsubx.c.o
FAILED: [code=1] lib_ccx/CMakeFiles/ccx.dir/hardsubx.c.o 
/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc -DFT2_BUILD_LIBRARY -DGPAC_64_BITS -DGPAC_DISABLE_OD_DUMP -DGPAC_DISABLE_REMOTERY -DGPAC_DISABLE_VTT -DNO_GZIP -DVERSION_FILE_PRESENT -I/build/source/src -I/build/source/src/lib_ccx -I/build/source/src/lib_ccx/zvbi -I/build/source/src/thirdparty/lib_hash -I/nix/store/lb5d9aymy5p2fz73llg8p6wxcsm7gypg-protobuf-c-1.5.2-dev/include/protobuf-c -I/nix/store/cfmsl7di20lqdzkklm3a2d3ybmahmw11-libpng-apng-1.6.50-dev/include/libpng16 -I/nix/store/wj1qf53xjys7kyb5fr8v370dlfmpg31q-freetype-2.13.3-dev/include/freetype2 -I/nix/store/jdqnc1m9qpm2srl4w54ng3xn0z6ml9lx-leptonica-1.85.0/include/leptonica -Wall -Wno-pointer-sign -g -std=gnu99 -DENABLE_OCR -DENABLE_HARDSUBX -O3 -DNDEBUG -MD -MT lib_ccx/CMakeFiles/ccx.dir/hardsubx.c.o -MF lib_ccx/CMakeFiles/ccx.dir/hardsubx.c.o.d -o lib_ccx/CMakeFiles/ccx.dir/hardsubx.c.o -c /build/source/src/lib_ccx/hardsubx.c
/build/source/src/lib_ccx/hardsubx.c: In function 'hardsubx_process_data':
/build/source/src/lib_ccx/hardsubx.c:128:9: error: implicit declaration of function 'avcodec_close'; did you mean 'avio_close'? [-Wimplicit-function-declaration]
  128 |         avcodec_close(ctx->codec_ctx);
      |         ^~~~~~~~~~~~~
      |         avio_close
/build/source/src/lib_ccx/hardsubx.c:130:1: warning: control reaches end of non-void function [-Wreturn-type]
  130 | }
      | ^
[53/84] Building C object lib_ccx/CMakeFiles/ccx.dir/hardsubx_classifier.c.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11-4-pve, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source`

### Notify maintainers

@emilazy 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463432
