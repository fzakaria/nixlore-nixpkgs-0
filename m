From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium,chromedriver: 153.0.8010.52 -> 154.0.8037.57
Date: Thu, 24 Sep 2026 16:21:31 +0000
Message-ID: <566567.patch.9655ec998dc8@nixpkgs.nixlore.dev>
In-Reply-To: <566567@nixpkgs.nixlore.dev>
References: <566567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566567/commits/9655ec998dc8012fcb3a8a11aa071138bf4d1ed3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to LN Liberda from Alpine Linux for figuring out how to
incorporate crubit in [aports!108634].

Let's hope I will find some time to rework the hardcoded crubit, gnrt
and esbuild pins (and hashes) before electron-source starts to rely on
this next month as part of electron 45 (M156).

https://chromereleases.googleblog.com/2026/09/stable-channel-update-for-desktop_0856730748.html

This update includes 108 security fixes.

CVEs:
CVE-2026-95350 CVE-2026-95357 CVE-2026-95339 CVE-2026-95281
CVE-2026-95313 CVE-2026-95349 CVE-2026-95284 CVE-2026-95322
CVE-2026-95329 CVE-2026-95356 CVE-2026-95310 CVE-2026-95301
CVE-2026-95291 CVE-2026-95355 CVE-2026-95315 CVE-2026-95298
CVE-2026-95372 CVE-2026-95324 CVE-2026-95283 CVE-2026-95293
CVE-2026-95274 CVE-2026-95282 CVE-2026-95373 CVE-2026-95277
CVE-2026-95348 CVE-2026-95335 CVE-2026-95338 CVE-2026-95318
CVE-2026-95286 CVE-2026-95365 CVE-2026-95343 CVE-2026-95280
CVE-2026-95304 CVE-2026-95306 CVE-2026-95299 CVE-2026-95351
CVE-2026-95287 CVE-2026-95366 CVE-2026-95382 CVE-2026-95381
CVE-2026-95331 CVE-2026-95297 CVE-2026-95375 CVE-2026-95302
CVE-2026-95362 CVE-2026-95369 CVE-2026-95376 CVE-2026-95359
CVE-2026-95294 CVE-2026-95337 CVE-2026-95346 CVE-2026-95320
CVE-2026-95317 CVE-2026-95345 CVE-2026-95330 CVE-2026-95370
CVE-2026-95303 CVE-2026-95360 CVE-2026-95295 CVE-2026-95276
CVE-2026-95314 CVE-2026-95371 CVE-2026-95353 CVE-2026-95363
CVE-2026-95341 CVE-2026-95354 CVE-2026-95384 CVE-2026-95336
CVE-2026-95290 CVE-2026-95325 CVE-2026-95275 CVE-2026-95374
CVE-2026-95300 CVE-2026-95321 CVE-2026-95323 CVE-2026-95332
CVE-2026-95312 CVE-2026-95344 CVE-2026-95289 CVE-2026-95347
CVE-2026-95311 CVE-2026-95358 CVE-2026-95333 CVE-2026-95307
CVE-2026-95285 CVE-2026-95278 CVE-2026-95327 CVE-2026-95334
CVE-2026-95308 CVE-2026-95292 CVE-2026-95352 CVE-2026-95279
CVE-2026-95367 CVE-2026-95385 CVE-2026-95368 CVE-2026-95319
CVE-2026-95326 CVE-2026-95309 CVE-2026-95361 CVE-2026-95288
CVE-2026-95380 CVE-2026-95342 CVE-2026-95296 CVE-2026-95316
CVE-2026-95328 CVE-2026-95340 CVE-2026-95364 CVE-2026-95305

[aports!108634]: https://gitlab.alpinelinux.org/alpine/aports/-/merge_requests/108634

(cherry picked from commit 0dc6dbe48f113fbb47a9cbcb64e5f1be1ca37954)
---
 .../networking/browsers/chromium/browser.nix  |   8 +-
 .../networking/browsers/chromium/common.nix   | 133 +++++++-
 .../networking/browsers/chromium/info.json    | 295 +++++++++---------
 3 files changed, 287 insertions(+), 149 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 256dcaf624c1..269f858ef235 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -63,8 +63,12 @@ mkChromiumDerivation (base: rec {
 
     substituteInPlace $out/share/applications/chromium-browser.desktop \
       --replace-fail "@@MENUNAME" "Chromium" \
-      --replace-fail "@@PACKAGE" "chromium" \
-      --replace-fail "/usr/bin/@@usr_bin_symlink_name" "chromium" \
+      --replace-fail "${
+        if chromiumVersionAtLeast "154" then "@@desktop_icon" else "@@PACKAGE"
+      }" "chromium" \
+      --replace-fail "${
+        if chromiumVersionAtLeast "154" then "@@desktop_exec" else "/usr/bin/@@usr_bin_symlink_name"
+      }" "chromium" \
       --replace-fail "@@uri_scheme" "x-scheme-handler/chromium;" \
       --replace-fail "@@startup_wm_class" "chromium-browser" \
       --replace-fail "@@extra_desktop_entries" ""
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index c2fe768b2bf6..6ddde6f22628 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -4,8 +4,11 @@
   fetchpatch,
   fetchurl,
   zstd,
+  fetchFromGitHub,
   fetchFromGitiles,
   fetchNpmDeps,
+  rustPlatform,
+  buildGoModule,
   buildPackages,
   pkgsBuildBuild,
   # Channel data:
@@ -18,6 +21,7 @@
   ninja,
   bashInteractive,
   go,
+  cargo,
   pkg-config,
   python3,
   perl,
@@ -33,6 +37,7 @@
   symlinkJoin,
 
   # Build inputs:
+  openssl,
   libpng,
   bzip2,
   flac,
@@ -201,6 +206,83 @@ let
     ];
   };
 
+  crubit = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "crubit";
+    version = "0-unstable-2026-09-11";
+
+    src = fetchFromGitiles {
+      url = "https://chromium.googlesource.com/external/github.com/google/crubit.git";
+      # https://chromium.googlesource.com/chromium/src/+/154.0.8037.57/tools/rust/update_rust.py#48
+      rev = "69b85cba43f85a6439dc0be86a6fe424bb07a100";
+      hash = "sha256-hSN4ZW3LsN3cerv3h3whAYLDZuoE6YaLuR9WY48P3E0=";
+    };
+
+    cargoHash = "sha256-xJWYE0gfEkf0WvrkaDkXiOYwvrlQGqa7QxkosXKH6UQ=";
+
+    buildInputs = [
+      buildPackages.rustc.llvmPackages.llvm
+    ];
+
+    cargoBuildFlags = [
+      # https://chromium.googlesource.com/chromium/src/+/154.0.8037.57/tools/rust/build_crubit.py#130
+      "--bin"
+      "cc_bindings_from_rs"
+    ];
+
+    cargoTestFlags = finalAttrs.cargoBuildFlags;
+
+    # https://doc.rust-lang.org/error_codes/E0554.html
+    env.RUSTC_BOOTSTRAP = 1;
+  });
+
+  gnrt = rustPlatform.buildRustPackage (finalAttrs: {
+    pname = "gnrt";
+    version = "0-unstable";
+
+    src = chromiumDeps."src";
+    sourceRoot = "tools/crates/gnrt";
+
+    # -vendor-staging does not inherit zstd from top-level, so we need
+    # to use rustPlatform.fetchCargoVendor despite rustPlatform.buildRustPackage
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs)
+        pname
+        version
+        src
+        sourceRoot
+        ;
+      nativeBuildInputs = [ zstd ];
+      hash = "sha256-RO1fJ4Qgt5CxcEwtZT+7SZx7XqiaAmURK3DdEnzIP2k=";
+    };
+
+    nativeBuildInputs = [
+      zstd
+      pkg-config
+    ];
+
+    buildInputs = [
+      openssl
+    ];
+
+    meta.mainProgram = "gnrt";
+  });
+
+  # esbuild binary needs to match the version in the vendored node_modules:
+  # https://chromium.googlesource.com/devtools/devtools-frontend/+/66df492aaa0129d090937e933dd44c5389ab24d2/package.json#57
+  esbuild = buildGoModule (finalAttrs: {
+    pname = "esbuild";
+    version = "0.25.1";
+
+    src = fetchFromGitHub {
+      owner = "evanw";
+      repo = "esbuild";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-vrhtdrvrcC3dQoJM6hWq6wrGJLSiVww/CNPlL1N5kQ8=";
+    };
+
+    vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+  });
+
   chromiumRosettaStone = {
     cpu =
       platform:
@@ -319,6 +401,9 @@ let
     ]
     ++ lib.optionals (chromiumVersionAtLeast "151") [
       go # third_party/dawn/tools/generate-sources-gn.py
+    ]
+    ++ lib.optionals (chromiumVersionAtLeast "154") [
+      cargo
     ];
 
     depsBuildBuild = [
@@ -515,7 +600,7 @@ let
         hash = "sha256-xf1Jq5v3InXkiVH0uT7+h1HPwZse5MDcHKuJNjSLR6k=";
       })
     ]
-    ++ lib.optionals (!ungoogled) [
+    ++ lib.optionals (!chromiumVersionAtLeast "154" && !ungoogled) [
       # Same as the patch above, but from ungoogled-chromium and much
       # cleaner (and smaller) than reverting an endless chain of CLs.
       (fetchpatch {
@@ -525,6 +610,18 @@ let
         hash = "sha256-Ho5I33FOgtYHvKSZlWXWuBaqnSHqy4+f6EZdiL+/rRQ=";
       })
     ]
+    ++ lib.optionals (chromiumVersionAtLeast "154" && !ungoogled) [
+      # Error: Cannot find module @rollup/rollup-linux-x64-gnu.
+      # Essentially build-with-wasm-rollup.patch from the not yet merged PR for M154:
+      # https://github.com/ungoogled-software/ungoogled-chromium/pull/3966
+      (fetchpatch {
+        name = "ungoogled-chromium-154-build-with-wasm-rollup.patch";
+        # https://github.com/ungoogled-software/ungoogled-chromium/blob/150.0.7871.46-1/patches/core/ungoogled-chromium/build-with-wasm-rollup.patch
+        url = "https://github.com/ungoogled-software/ungoogled-chromium/raw/refs/tags/150.0.7871.46-1/patches/core/ungoogled-chromium/build-with-wasm-rollup.patch";
+        excludes = [ "third_party/devtools-frontend/src/scripts/build/ninja/bundle.gni" ];
+        hash = "sha256-o+jpDMfelVSTGcT9Ehl6zg92GOXg0cOP25MHYzOH4RQ=";
+      })
+    ]
     ++ lib.optionals (!ungoogled) [
       # Revert CL 7457194 to fix the following error:
       #  ERROR at //chrome/test/BUILD.gn:6355:9: Unable to load "/build/src/components/variations/test_data/cipd/BUILD.gn".
@@ -708,7 +805,7 @@ let
         hash = "sha256-xrtu5YhxJtBFlKpQCqRR1BBkJyiN/DW+aUCVB1zZVHI=";
       })
     ]
-    ++ lib.optionals (chromiumVersionAtLeast "153") [
+    ++ lib.optionals (versionRange "153" "154") [
       (fetchpatch {
         name = "chromium-153-revert-Migrate-OpenType-format-check-bindings-to-Crubit.patch";
         # https://chromium-review.googlesource.com/c/chromium/src/+/8244248
@@ -867,6 +964,30 @@ let
         mkdir -p third_party/rust-toolchain/bin
         ln -s "${buildPackages.rustc}/bin/rustc" third_party/rust-toolchain/bin/rustc
       ''
+      + lib.optionalString (chromiumVersionAtLeast "154") ''
+        mkdir -p third_party/typescript/linux-amd64/src
+        ln -sv ${buildPackages.typescript}/lib/typescript third_party/typescript/linux-amd64/src/lib
+
+        mkdir -p third_party/devtools-frontend/src/third_party/esbuild
+        ln -sv ${esbuild}/bin/esbuild third_party/devtools-frontend/src/third_party/esbuild/esbuild
+
+        mkdir -p buildtools/linux64-format
+        ln -sv ${buildPackages.rustc.llvmPackages.clang-tools}/bin/clang-format buildtools/linux64-format/clang-format
+
+        ln -sv ${buildPackages.cargo}/bin/cargo third_party/rust-toolchain/bin/cargo
+        ln -sv ${buildPackages.rustfmt}/bin/rustfmt third_party/rust-toolchain/bin/rustfmt
+        ln -sv ${crubit}/bin/* third_party/rust-toolchain/bin/
+
+        mkdir -p third_party/rust-toolchain/lib/third_party
+        ln -sv ${crubit.src} third_party/rust-toolchain/lib/third_party/crubit
+
+        mkdir -p third_party/rust-toolchain/lib/rustlib/src/rust
+        cp -r ${rustPlatform.rustcSrc}/. third_party/rust-toolchain/lib/rustlib/src/rust/
+        chmod u+w -R third_party/rust-toolchain/lib/rustlib
+        ln -sv ${rustPlatform.rustVendorSrc} third_party/rust-toolchain/lib/rustlib/src/rust/library/vendor
+
+        ${lib.getExe buildPackages.rustc} -V > third_party/rust-toolchain/VERSION
+      ''
       +
         lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform && stdenv.hostPlatform.isAarch64)
           ''
@@ -979,8 +1100,13 @@ let
         # To fix the build as we don't provide libffi_pic.a
         # (ld.lld: error: unable to find library -l:libffi_pic.a):
         use_system_libffi = true;
+      }
+      // lib.optionalAttrs (!chromiumVersionAtLeast "154") {
         # Use nixpkgs Rust compiler instead of the one shipped by Chromium.
+        # Since M154 we instead copy our Rust into third_party/rust-toolchain for crubit.
         rust_sysroot_absolute = "${buildPackages.rustc}";
+      }
+      // {
         rust_bindgen_root = "${rustTools}";
         enable_rust = true;
         # While we technically don't need the cache-invalidation rustc_version provides, rustc_version
@@ -1032,6 +1158,9 @@ let
       # error TS2352: Conversion of type 'Node[]' to type 'TSPropertySignature[]' [...]
       + lib.optionalString (chromiumVersionAtLeast "148") ''
         rm -r third_party/node/node_modules/@types/estree
+      ''
+      + lib.optionalString (chromiumVersionAtLeast "154") ''
+        ${lib.getExe gnrt} gen --for-std "third_party/rust-toolchain/lib/rustlib/src/rust"
       '';
 
     configurePhase = ''
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index f6f23c822bc1..dcd7efc68c67 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,28 +1,28 @@
 {
   "chromium": {
-    "version": "153.0.8010.52",
+    "version": "154.0.8037.57",
     "chromedriver": {
-      "version": "153.0.8010.53",
-      "hash_darwin": "sha256-+g0M1BmVkU71+f+uciKOK/tD93aLiFqlEHAP7quudbY=",
-      "hash_darwin_aarch64": "sha256-CuInj6fujnr93Vx95zC/pngr+Vg830DgrifOaO6MOgw="
+      "version": "154.0.8037.58",
+      "hash_darwin": "sha256-oMomlVZiLv+QQGHNq0Ao5tq++wCt1wAQmmddj0ARUKU=",
+      "hash_darwin_aarch64": "sha256-9Yy5BKjSdTr44fZp15lHPgXV9nMynXjF6Srw6CoAlAY="
     },
     "deps": {
       "depot_tools": {
-        "rev": "6411ed52842756261c66b6b8ece6b53ade2570f1",
-        "hash": "sha256-x08CgrvsdaP0+MY8ea0H8jWjgc7/B+ipRhpCLm41lBQ="
+        "rev": "c101dcbe0489c455fce7c2247bfee19680b116c3",
+        "hash": "sha256-E4ckCcnZlKfov8BnUFb0geFyWnSLisEh5RfoEuRbJf0="
       },
       "gn": {
-        "version": "0-unstable-2026-08-14",
-        "rev": "e8a8e0932a5e42a99e5896aa58e3b8290f4e5b8c",
-        "hash": "sha256-qvQ13Ws2tb4i2Hdu34kBHivYPAn8w06zjLdQgK4BIJg="
+        "version": "0-unstable-2026-08-31",
+        "rev": "150a9d6ba0aa7f407aa4feeabc5f03ce9aa7e04b",
+        "hash": "sha256-2PZkXvE7GSxFhZinIwMMzz+8ObAH97vCvX4JlG11h/A="
       },
       "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "78e5e45d4bb41035e17ea4da2cc257f496416ac9",
-        "hash": "sha256-xZ8/QM/ySPfTyxFQvKtget866Pj0xbA4u46RBK4MVbQ=",
+        "rev": "73c14f6228d7cd537c855007e8f88678969cc0eb",
+        "hash": "sha256-LqS0Up2B1g7YWGx9N85hwMDQ2SktPjvxlJDfo8gxFOg=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -32,8 +32,8 @@
       },
       "src/third_party/compiler-rt/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt.git",
-        "rev": "0ccff08262472b88b5d5d193342d84ba4f6fa3fa",
-        "hash": "sha256-+HdvQVqX5F0ylUccsk3H4nx6TEwMr53HCyAlKC4IQPk="
+        "rev": "949185fe89d2c78514ddaa6b8874de9415036491",
+        "hash": "sha256-k0nhDt7r7V6ORKcbABSJnRjR9SVgagiMc75dhaSPCB8="
       },
       "src/third_party/libc++/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git",
@@ -47,13 +47,13 @@
       },
       "src/third_party/libunwind/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git",
-        "rev": "0790de42df7835816d95ce62c598f9fef5ef4e6c",
-        "hash": "sha256-XbJ5wvqLsRqkZzcvtE0XZjs0XLREaed1N8/nQF4esyw="
+        "rev": "45120ee2331193c3650acc9c427ed267fab31d62",
+        "hash": "sha256-aKMX1yyADt2JiRuqDYcAI5/sEWhV5Q/GDaKQHcNCKgY="
       },
       "src/third_party/llvm-libc/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git",
-        "rev": "20fd93c3ba54634c545ae2045fb207e7e58bb648",
-        "hash": "sha256-KlYMGfOIIIFwsZPxXKPCA06PJW2+hO84ql5uow2ONRY="
+        "rev": "43a9a99ce4b5a04954090f8a0e74bf2786f59379",
+        "hash": "sha256-jIgvM6s0B8wCwvYukYYAjf7wCgu3hJnxcWC3pmPiO+w="
       },
       "src/chrome/test/data/perf/canvas_bench": {
         "url": "https://chromium.googlesource.com/chromium/canvas_bench.git",
@@ -72,8 +72,8 @@
       },
       "src/docs/website": {
         "url": "https://chromium.googlesource.com/website.git",
-        "rev": "ebebad7d52ad3d28f5a21a75561e9bc2b496e472",
-        "hash": "sha256-QZ+SA3FYN0bbfmmLOKLqbxWW1oGN+IigsJrz8ZtTXRI="
+        "rev": "c3cbe61e9891506afb2075e4430a228ad7658e23",
+        "hash": "sha256-+ldn4CDCGR+VMtb6/v496zT/E5pR8LrlVzaXLAbvAjI="
       },
       "src/media/cdm/api": {
         "url": "https://chromium.googlesource.com/chromium/cdm.git",
@@ -82,8 +82,8 @@
       },
       "src/net/third_party/quiche/src": {
         "url": "https://quiche.googlesource.com/quiche.git",
-        "rev": "2c4a124642f095f995cd2e9e2fe10decc08df662",
-        "hash": "sha256-5lcY8lJ+nwRrNe9oycRE4C9FzmkqlWyBL4J/YYSiWiQ="
+        "rev": "80bf9559d3a4c08dde4b85abc46d190a88ffef64",
+        "hash": "sha256-L91DJpFEUuHmejDyDue43Ju1BHG226cuJ/5NwM3KeAA="
       },
       "src/testing/libfuzzer/fuzzers/wasm_corpus": {
         "url": "https://chromium.googlesource.com/v8/fuzzer_wasm_corpus.git",
@@ -92,8 +92,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "ed04c8113c6538f3e1264042da8cb4afd100369b",
-        "hash": "sha256-mZrVJ/P3tPoiSkGBH4fEjNAexLsjAzts8jjkCQZ4kOs="
+        "rev": "1ff8799c596d4fc9acea28343610b1f33650a6fa",
+        "hash": "sha256-aNsNXGV9V3tE9Xj0eb80EdPGi4gYJzmgQk3BIo/wxmY="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -107,13 +107,13 @@
       },
       "src/third_party/angle/third_party/VK-GL-CTS/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/VK-GL-CTS",
-        "rev": "0b04c470ed78569b0b778ece1262d88455ab2b00",
-        "hash": "sha256-PuB0CciB7Gp5f68f5lGxg7f3avOYIFTOJQ1ZKRkuUHc="
+        "rev": "cf7edb26d3be2d8763595ed08fdc41f3c1b1966f",
+        "hash": "sha256-Lg2W1tx0rf+CYL41+vPLQi6SLNUwFz8oRexbnyDT4ZA="
       },
       "src/third_party/anonymous_tokens/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/anonymous-tokens.git",
-        "rev": "de00da44e56cf44f15d7aefe69e122e743e5a019",
-        "hash": "sha256-pV0ltk+MOZSgg92w2VYy2PCK8RLwkoG4hLWpeMxdMvk="
+        "rev": "4640033b0879d78a0725fdf6b7365b00d6841cad",
+        "hash": "sha256-v1QcpAH2HBJgU2yxtgmy33B7Wu+6csBHV1kbSS2+UDE="
       },
       "src/third_party/readability/src": {
         "url": "https://chromium.googlesource.com/external/github.com/mozilla/readability.git",
@@ -132,8 +132,8 @@
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "28ffc61fc935c599677cff4dddfa4a12209ce500",
-        "hash": "sha256-6ySDyyQs/nfFF9AeoUY57GYDx7V8b0GQ17PCwQkzZVk="
+        "rev": "8597a1aaec546a7f19e8e662a49ebf03b2e91308",
+        "hash": "sha256-zCY7dE1C2PGb2pQ/H6oNGjpSHUhhRTfTFkAgdJm3efE="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -142,8 +142,8 @@
       },
       "src/third_party/dawn/third_party/directx-shader-compiler/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler",
-        "rev": "4b537fd7a7f83373000dea9a3d1d308bf47c3d45",
-        "hash": "sha256-bRctHtMo0S4PoSoXJ8XV5D61+trCVBQ+L5kD3huj+ik="
+        "rev": "942eeceb8500349a51ff0c8c1e2670050a0777a9",
+        "hash": "sha256-Y8jL1kWIjjJNgqcODGpBJAs+HT/2pdX7noxxMRrnpbw="
       },
       "src/third_party/dawn/third_party/directx-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectX-Headers",
@@ -152,23 +152,23 @@
       },
       "src/third_party/dawn/third_party/OpenGL-Registry/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/OpenGL-Registry",
-        "rev": "e8f7cd0e35ac8d6f5667a021ff83d04b1fec41ef",
-        "hash": "sha256-5muDTFLFRdz24czuBM9x7QIjJdRj3gzJEItP5A8Xypw="
+        "rev": "1cdd228e34966dd6b95bd203e9f84faba0f371a1",
+        "hash": "sha256-oiHZr5toqrC/Dcs2R4uhuPzAFPPLvRPyOlr2dm5cSBE="
       },
       "src/third_party/dawn/third_party/EGL-Registry/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/EGL-Registry",
-        "rev": "3d7796b3721d93976b6bfe536aa97bbc4bce8667",
-        "hash": "sha256-csSV8Yp0p0UIrodbX5793uO5iZMjQfy+0D2wPif2+Fw="
+        "rev": "5961a7fe64cf8a126890ced6f13d69e0a1e1b83e",
+        "hash": "sha256-YcVdo16TxP5Wxizg3KqYeM9tUaK2ShjFXRRxWEsB5g8="
       },
       "src/third_party/dawn/third_party/webgpu-cts": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts",
-        "rev": "2959e1c3959aa55cd3f02726995ae68159d0e064",
-        "hash": "sha256-Z8hszmUjsRupyLk6LTit1R2rZyYfOakTJ75niMwl/Xs="
+        "rev": "c354d28170af04797c053d223ff53dbdb9e17b8d",
+        "hash": "sha256-bxyqAoOd3NCcH85iDCl1S/QO+SvS+zkwcwWN/sMhJp4="
       },
       "src/third_party/dawn/third_party/webgpu-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webgpu-native/webgpu-headers",
-        "rev": "01addc4ba8a2915a061b7095a6768b512071ab96",
-        "hash": "sha256-E8SldE2oDNgkWX1CL1NoNSuZQvN6ffKDesWLovI+EGs="
+        "rev": "b5ff182caa90e53293f47939716281342c0812ba",
+        "hash": "sha256-e0ZAIulqHeo6aK2Fh0nMgXzFn8jqkXyaU5NdP0mBjxo="
       },
       "src/third_party/disarm/src": {
         "url": "https://chromium.googlesource.com/external/github.com/aengelke/disarm.git",
@@ -197,8 +197,8 @@
       },
       "src/third_party/boringssl/src": {
         "url": "https://boringssl.googlesource.com/boringssl.git",
-        "rev": "defe5810ee8be430bcdeccf46a199bec0e93abdb",
-        "hash": "sha256-u+rYY4gO9oKrkKxSMl/2AnxtdfP2ca+yb+08rvL4qIY="
+        "rev": "ac39ea6853833c1f18fd23614091d11855e71752",
+        "hash": "sha256-DkZphMrh7FBrtKtQ+t/IyMN1dErrUTGQKmzJBDHn3tY="
       },
       "src/third_party/breakpad/breakpad": {
         "url": "https://chromium.googlesource.com/breakpad/breakpad.git",
@@ -212,8 +212,8 @@
       },
       "src/third_party/catapult": {
         "url": "https://chromium.googlesource.com/catapult.git",
-        "rev": "1d18f6e11082de030c45fd55b556d15e3aa628a8",
-        "hash": "sha256-q2LYVudrEEudWHdoN6UagcoR3l9cx682IvfdB4GZMB8="
+        "rev": "50c971fc0958d8c1fb0adcc97f41b90042fa7c87",
+        "hash": "sha256-nRKeUAMXvz57m5WD8IVSIsWdZ++4Y09AxNtVBjxnZQA="
       },
       "src/third_party/ced/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git",
@@ -247,28 +247,28 @@
       },
       "src/third_party/cros_system_api": {
         "url": "https://chromium.googlesource.com/chromiumos/platform2/system_api.git",
-        "rev": "faf06f1112b67fead7dbd81cd9f769f1c9c22726",
-        "hash": "sha256-wdZzNbmtuUu/NhQz2eaNiSeUYiO6jtZ5RYUDQavrhdw="
+        "rev": "e9f9883d1e8849276db2df228d59a84c911696e4",
+        "hash": "sha256-p6zHQxL07wxahhy0b/GPuHstJSw91vGzJAGLDzm6+LI="
       },
       "src/third_party/crossbench": {
         "url": "https://chromium.googlesource.com/crossbench.git",
-        "rev": "98b5ff69cfec93bbdb98695850e7a15cc82101de",
-        "hash": "sha256-SwjdB0nvdbfnKhCNPhjRpK70P3B5RfDx6KHb6Zjn0YM="
+        "rev": "437a7726d609643de0ea64d222689fca6c43cf3d",
+        "hash": "sha256-C0uQKz9R5xWL52wsofid49vO5pCryoUgWGGJVAW5CK0="
       },
       "src/third_party/crossbench-web-tests": {
         "url": "https://chromium.googlesource.com/chromium/web-tests.git",
-        "rev": "b9000ed38c9a012d961d72918b4b33000309bb06",
-        "hash": "sha256-3OZeEcJaxMFHUK5JzbhkHdFn1kBWDYsc9GgHCDHUKgg="
+        "rev": "df7f538dbac4b62cb503179a0e2f1e304fc3096d",
+        "hash": "sha256-0lYlpgim0hvcIZ8FiW7U9SrwgkxBSoQ10D1UgOSh8TY="
       },
       "src/third_party/depot_tools": {
         "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git",
-        "rev": "6411ed52842756261c66b6b8ece6b53ade2570f1",
-        "hash": "sha256-x08CgrvsdaP0+MY8ea0H8jWjgc7/B+ipRhpCLm41lBQ="
+        "rev": "c101dcbe0489c455fce7c2247bfee19680b116c3",
+        "hash": "sha256-E4ckCcnZlKfov8BnUFb0geFyWnSLisEh5RfoEuRbJf0="
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "511172b786248e29d7493bf954faa57f834dc5b3",
-        "hash": "sha256-jKXBklk5bjhwmJ9DlKmuI33y17JglrZuHejufeTm4t4="
+        "rev": "66df492aaa0129d090937e933dd44c5389ab24d2",
+        "hash": "sha256-AcXxBd8+LM1OdOr0MLCSptlAOqM3qz14lxfIn6m7V6Y="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -277,8 +277,8 @@
       },
       "src/third_party/ds_store/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/ds_store.git",
-        "rev": "5cf0b73afdaf6592666364c354501b51c5ce606e",
-        "hash": "sha256-o9oI002FqQHe15yZbv4I7bHMr1NkFghKnLaZKNHZswQ="
+        "rev": "d93392c32b92033789e8e7590f09812f7289873b",
+        "hash": "sha256-SDoGG1HEych32Bg5J5QdqOipVPtR12iwprQn1i3cmJM="
       },
       "src/third_party/dragonbox/src": {
         "url": "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox.git",
@@ -287,8 +287,8 @@
       },
       "src/third_party/eigen3/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.com/libeigen/eigen.git",
-        "rev": "76a7c53018c33cd39e0effeb697fa3295bbd3179",
-        "hash": "sha256-R5VxpUMkWwr41wYDA+8Z72aSg0q7+8PX9R7PFRanllg="
+        "rev": "e350b7eaaf48f6d315bd4e73cc082e9b5b794f79",
+        "hash": "sha256-HxWesCWomisz6o02xFpk325Xqt1F3XL/vKx+Pok05mY="
       },
       "src/third_party/farmhash/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/farmhash.git",
@@ -307,8 +307,8 @@
       },
       "src/third_party/ffmpeg": {
         "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git",
-        "rev": "53fa34a23be9054d25ac2500dbdae9a0e570bb5c",
-        "hash": "sha256-yQE2hS6iClqZQqXXRkzjrYZQh9PIkHhLOeQ8V/j7eKU="
+        "rev": "a06d51a20a28f980b2ddc6b7d73d69b2d29bf323",
+        "hash": "sha256-x3xuk4jyNJMIWtzSXZmDqZA6yT9JUN4K2UB+LCktNd4="
       },
       "src/third_party/flac": {
         "url": "https://chromium.googlesource.com/chromium/deps/flac.git",
@@ -322,8 +322,8 @@
       },
       "src/third_party/fontconfig/src": {
         "url": "https://chromium.googlesource.com/external/fontconfig.git",
-        "rev": "b707078e6e8bb6fd115e2080e69b3194c05e4f1c",
-        "hash": "sha256-8kCxPpJgVtZryhtTUG/36oo8mlDiKmWALGUxMDQ+wOQ="
+        "rev": "d17ee184e436712c2abbe14a9c0ec02fb6acf5c5",
+        "hash": "sha256-T+dLMIvSBcshcgzzxBNef587i5CZN1TXBiuvao5SVUo="
       },
       "src/third_party/fp16/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FP16.git",
@@ -337,8 +337,8 @@
       },
       "src/third_party/freetype/src": {
         "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
-        "rev": "9e9d3b73f31367dbb4261f93c727a277f6632c77",
-        "hash": "sha256-NoXERTcn2SIddhYFtAdRlnikNtVR9GB48aMJqCRwP3E="
+        "rev": "4800589f76dc62fbe523a74a59e0d4850a5dd7df",
+        "hash": "sha256-KYJa5/pj2v/xDkH/h1X0Ltd31TjLmw7oXT3dESgvW7g="
       },
       "src/third_party/fxdiv/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FXdiv.git",
@@ -347,13 +347,13 @@
       },
       "src/third_party/harfbuzz/src": {
         "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
-        "rev": "dfdc088c4d7c5d31dd5b13070b919b51f6c21ea8",
-        "hash": "sha256-DNWpvXkuTMc89lZTTrVWPMj9YQCw80gxOCh2Gmnlw70="
+        "rev": "886fc1e645388080b72f6d9b06347533a0018045",
+        "hash": "sha256-7dQKoExjpm6K6ejIDJ3MEBdUF92WLH2/Bm7gxtq8vtI="
       },
       "src/third_party/ink/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/ink.git",
-        "rev": "a4349e28c716c7baf0aba80d7602476ff9e65662",
-        "hash": "sha256-hgYJYb/6zwnW6vnuOmfzsFZD2x1a07jn9PO9OXY3hGI="
+        "rev": "4aa45f40c047ee173dcbf1095ba9353e3308709d",
+        "hash": "sha256-fek0oPnrkT3GRStFozB5gGTRTYz4E0nce3Ra7uynJCY="
       },
       "src/third_party/emoji-segmenter/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/emoji-segmenter.git",
@@ -362,8 +362,8 @@
       },
       "src/third_party/oak/src": {
         "url": "https://chromium.googlesource.com/external/github.com/project-oak/oak.git",
-        "rev": "e6c31df79a45e4ad6e25a85872622822c48d7e66",
-        "hash": "sha256-O8eRirwsYi68wydxhy/+KD6IFmMmmNq/EPnJTJZFjvs="
+        "rev": "590f1df2c7528b39366a1a72533b6f9e9bf47d1e",
+        "hash": "sha256-2M+pn499Uu2dVCwB7XLr1DSTNcpPaYmJAmfYvJVVc3Q="
       },
       "src/third_party/ots/src": {
         "url": "https://chromium.googlesource.com/external/github.com/khaledhosny/ots.git",
@@ -382,13 +382,13 @@
       },
       "src/third_party/hunspell_dictionaries": {
         "url": "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries.git",
-        "rev": "cccf64a8acc951afe3f47fee023908e55699bc58",
-        "hash": "sha256-mYDPXa64IOKLMNiBiMqDrQMR7gDPI+vdyVc+M7E+ddc="
+        "rev": "cee14e319bb7603a1157bb4d1e216be64ee82b77",
+        "hash": "sha256-9ySOaTS70biP/2tnlby6+L755TRuPIM4lL64aE2E/l4="
       },
       "src/third_party/icu": {
         "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-        "rev": "8cc91d9b6ab9991802fd208ee03a69714fd0251c",
-        "hash": "sha256-vIkKJ5YaSLJZCZ821hCDgceZQC/9JKPZbIHBEZpOUes="
+        "rev": "6ebb40c594776cc2c21ea14df85a2a89a328b364",
+        "hash": "sha256-ySKjLq/G7/BylmdT++OHjO7/nj/sadG/9hMUV2fcIXk="
       },
       "src/third_party/nlohmann_json/src": {
         "url": "https://chromium.googlesource.com/external/github.com/nlohmann/json.git",
@@ -397,8 +397,8 @@
       },
       "src/third_party/jsoncpp/source": {
         "url": "https://chromium.googlesource.com/external/github.com/open-source-parsers/jsoncpp.git",
-        "rev": "60de77f915ab08499032d6e5a63e05e974f85d01",
-        "hash": "sha256-mAIscGzXFVQxP8C2znDR6y/IXkGxq+p0gxdanJeyFME="
+        "rev": "3347a4b86bb914cb565f0cbda19c06e109513300",
+        "hash": "sha256-AiN3vRkyPjf5AVloZV1klnduRVUHvc7QDdOGn9Uo3nE="
       },
       "src/third_party/leveldatabase/src": {
         "url": "https://chromium.googlesource.com/external/leveldb.git",
@@ -412,8 +412,8 @@
       },
       "src/third_party/fuzztest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git",
-        "rev": "8bc765afc32fa8210cfe827ff4c94ab7db1c518b",
-        "hash": "sha256-J0HpOSEizCK23tr0D6+n3tFiKds2kEhfVIYhRNawiLw="
+        "rev": "94c3cf3a4391eb0bb12999128e29cbe625bad2f3",
+        "hash": "sha256-/njpN7ijmxi5uM1fAEcy+pdCLR2HGg8Mcozmt1GyVtI="
       },
       "src/third_party/domato/src": {
         "url": "https://chromium.googlesource.com/external/github.com/googleprojectzero/domato.git",
@@ -427,13 +427,13 @@
       },
       "src/third_party/libaom/source/libaom": {
         "url": "https://aomedia.googlesource.com/aom.git",
-        "rev": "7a210280be0986d63abae0661b71d0c342560b9d",
-        "hash": "sha256-fQ/zyAYCwZDAJfU6+7KmGcBe5iiBy1N9iZPPeHNhkcY="
+        "rev": "441c439b9916474cac15d2822af47a9ad70674a8",
+        "hash": "sha256-2KV2hrkyyHm84slNuVpZVWOLhvGSsgNWbMQg6EKY4Bw="
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
-        "rev": "a843d6269faf338da244b981cfeb7601007b4e6c",
-        "hash": "sha256-k8cFaQ5Y+Cglhk07IdQrhw+PZ5Ilu/nhnbYU9WnOX8k="
+        "rev": "6dcab82c0389d1d1eb0978702c9faafcb89238d4",
+        "hash": "sha256-F2Ukwjnn5z8ccm35SMwKWdxinD630frVTGvBq7iL4oM="
       },
       "src/third_party/nearby/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/nearby-connections.git",
@@ -447,8 +447,8 @@
       },
       "src/third_party/jetstream/main": {
         "url": "https://chromium.googlesource.com/external/github.com/WebKit/JetStream.git",
-        "rev": "7769b693502fa80f28a97bbfacd3296e0513acc5",
-        "hash": "sha256-jh1FTtuS2NVPCmHrSG72lMITbsZlQj7VH2fh0l3NjLM="
+        "rev": "c603c04db8505477867974a69789309ded2cc948",
+        "hash": "sha256-U8uaXNIR4EbPEXloTKF0SJBo16cttshMf0xnV9cFRPw="
       },
       "src/third_party/jetstream/v2.2": {
         "url": "https://chromium.googlesource.com/external/github.com/WebKit/JetStream.git",
@@ -517,8 +517,8 @@
       },
       "src/third_party/libphonenumber/src": {
         "url": "https://chromium.googlesource.com/external/libphonenumber.git",
-        "rev": "17c9061a3af14f2e10907d73df92601b27785713",
-        "hash": "sha256-3p1NYvD5k5jOhxAJiOdijlsO3ca7YaQMQ5iCurbNp24="
+        "rev": "4ad67e90c65e365658ff9a480d3ac29ccfc6977b",
+        "hash": "sha256-GOlcK9HwfXLhLolU6OHXSTVtqSwpAhXLzscBibLQKzU="
       },
       "src/third_party/libprotobuf-mutator/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/libprotobuf-mutator.git",
@@ -542,8 +542,8 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "8729fc25eaaace0736e6a2e1da3cd307f75446fc",
-        "hash": "sha256-sBTu4Rx1xkJIYoAc7jcrXcZbeDyfTrglyzag80lo0o4="
+        "rev": "3ffe23d874a1b454e02be57f3e025d4aa70d6de0",
+        "hash": "sha256-vVHwfBh3dXf+8lIarA6nr86DeL68afi4A0TGidUjuc8="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -557,8 +557,8 @@
       },
       "src/third_party/libyuv": {
         "url": "https://chromium.googlesource.com/libyuv/libyuv.git",
-        "rev": "a0fa6329391922faca64955c1a7bf635ab87d833",
-        "hash": "sha256-8h+PCcocc4fZZWUZ4h1vCtTX4m91FCar6yJ2addm43g="
+        "rev": "2fed9193c94d3701f36188351bd5251854762cb6",
+        "hash": "sha256-oiMn9T9zkg0HgC/jERE1x8ZoiTrteFUz3k8U41Eoz7s="
       },
       "src/third_party/lss": {
         "url": "https://chromium.googlesource.com/linux-syscall-support.git",
@@ -567,13 +567,13 @@
       },
       "src/third_party/mac_alias/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/mac_alias.git",
-        "rev": "caa30be84fa49efd0675c3864a18ae6ffac9f6db",
-        "hash": "sha256-phO7L5/cHoQTHxCq4465UZ0v43AV6U7enVIX3qOOM/I="
+        "rev": "43cd06eb8c233140be75c106e3c673097ffb5761",
+        "hash": "sha256-WoTVRxC8FksY4oIMlDjzups3PQ0k6P1vZHS2VyCTkAg="
       },
       "src/third_party/material_color_utilities/src": {
         "url": "https://chromium.googlesource.com/external/github.com/material-foundation/material-color-utilities.git",
-        "rev": "f05459ea2170f3be610f89a4ddeee8843c2deb61",
-        "hash": "sha256-EQozefgSHR9SM7So2oRgsu1tSPeeZkwjS7HxJYKgWjo="
+        "rev": "5b3618b16fdc3825e21d5679bafd144662088ea1",
+        "hash": "sha256-8sjevvlXUXt/kID2WHxYCAuN3iNqsQNRFFXW5FSw98E="
       },
       "src/third_party/minigbm/src": {
         "url": "https://chromium.googlesource.com/chromiumos/platform/minigbm.git",
@@ -597,33 +597,38 @@
       },
       "src/third_party/openh264/src": {
         "url": "https://chromium.googlesource.com/external/github.com/cisco/openh264",
-        "rev": "fca40fc19f5fb854609d297ae4bde71df72787c9",
-        "hash": "sha256-KMn8T8jCs4tdsmrU/fEBd0IWnBdD702x9JdJ0p98ZGk="
+        "rev": "9547f96ea5c47f4d465d97b07264b997ecc4b4b6",
+        "hash": "sha256-9CB53AYsUIDmoZBHMnYpZ61RFS0Kh6Pd09EhOS+Q1+Y="
       },
       "src/third_party/openscreen/src": {
         "url": "https://chromium.googlesource.com/openscreen",
-        "rev": "11e4e00008df90ce2914335869fbfbd572d24c77",
-        "hash": "sha256-FLyNF/F8d+kbqhrl+O6RAiRBwX8ok+4uxB7P0U/zT40="
+        "rev": "fb748e428dfda43d3b55f3fb8c98d933ef66aa1c",
+        "hash": "sha256-Ki6bdEHmgM/1xZWUS1Sdfb1Suvh1F00xdvoe4+j3tzw="
       },
       "src/third_party/openscreen/src/buildtools": {
         "url": "https://chromium.googlesource.com/chromium/src/buildtools",
-        "rev": "eca5f0685c48ed59ff06077cb18cee00934249dd",
-        "hash": "sha256-sWkgWY2rXVQK83WBVaZxCupQsS/8BtlgagNBQywScPE="
+        "rev": "4277578aa9c45906e51ad33cac1a5a7ad5288010",
+        "hash": "sha256-J8k8l6I6e1z9ZIttYn9r3kmTRYZIrhWBcMYQJWf+eO8="
       },
       "src/third_party/openscreen/src/third_party/tinycbor/src": {
         "url": "https://chromium.googlesource.com/external/github.com/intel/tinycbor.git",
-        "rev": "9441b2ca882f95849c93de03f2c754196db13154",
-        "hash": "sha256-MzMEB46pNRmIEbc/Vn1/bLyIlvPfxP+y76r+pk570j8="
+        "rev": "49d3a238cf4b7b7ff8cba1836803af60ca9c7dc5",
+        "hash": "sha256-tE17zlTDVMnBcynYITdyDaKCK5v9+WvpaYVzsgt7h7A="
+      },
+      "src/third_party/openxr/src": {
+        "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/OpenXR-SDK",
+        "rev": "75c53b6e853dc12c7b3c771edc9c9c841b15faaa",
+        "hash": "sha256-OCvR6aho1IoP7Q5S/AmlfLzbCHc2XPhEEWSWvQgmer4="
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "98db81c619c859a496d29ac8515b66d6090bd145",
-        "hash": "sha256-jEGpc1Wg86LRnyY+BrchMqVt791c6RQFLZFKpvuvZx0="
+        "rev": "2358b16c1947eff67f0732754af6b3c4e1715ff9",
+        "hash": "sha256-fNfpEsunhmhtp04fFbRfrKJq6J8Fy0bGysGrkJNE0yI="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
-        "rev": "da65f7e907e0caf473ddec16e15427465f503d05",
-        "hash": "sha256-DWbdXAaIPKxvpr5D+shklo192TG/YxOQMCZ7KE8wJHI="
+        "rev": "5dbeaad4ceb91470a835426b52e0cb43a3e5ef10",
+        "hash": "sha256-dtzBYqnJ31+j+wz7/HOOYoeQkgcyXdkPAgqv6kT8xvo="
       },
       "src/third_party/protobuf-javascript/src": {
         "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript",
@@ -642,8 +647,8 @@
       },
       "src/third_party/quic_trace/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/quic-trace.git",
-        "rev": "352288a06d2c83ae68b5a402b2219f4678be9f39",
-        "hash": "sha256-JmK7nmHg/BfXvFNG2oMpOV83EF+LwVLdwL6qX5FGREs="
+        "rev": "6ecf6aa8e604655f1dfa72c4a1ae733c4c7fc883",
+        "hash": "sha256-1RAoPSHiIFzq81yh8QCkM+V8jOZXFrOBb2eGAyW1HN0="
       },
       "src/third_party/pywebsocket3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/GoogleChromeLabs/pywebsocket3.git",
@@ -672,8 +677,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "f8b66b7597c4cc859d3ed190e9c6872241e6721c",
-        "hash": "sha256-7IlaEAtSu86OUoWozu2C1ItBvanFO3enJ5No3EZDDYs="
+        "rev": "2466dcf3937437e217e7f284afe0e1aae15891ce",
+        "hash": "sha256-VPP2OMkylXrIga5UnEjuLBc2XwGRI7X9S/dt2GQMOTw="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -702,23 +707,23 @@
       },
       "src/third_party/tflite/src": {
         "url": "https://chromium.googlesource.com/external/github.com/tensorflow/tensorflow.git",
-        "rev": "a387c0a471a69c0c9068334e73d184e1e0ce579f",
-        "hash": "sha256-REahts/Z20Yy000uyrtpvCs6cshboy8PY3mW4xz9xm0="
+        "rev": "a28014403be71a9507e7a90136ecd34399411876",
+        "hash": "sha256-ylJ36QT7MeI4JqbPfjg9OkLZ+WhnRiBI0nBKQ4xI4gg="
       },
       "src/third_party/litert/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/LiteRT.git",
-        "rev": "2add6f4eda319e204c7c021ec871503a0fa766fc",
-        "hash": "sha256-zV+1VfylQfn3yUs99JYsPXFW1OSnQohR8O9Oy4dURJg="
+        "rev": "f67457790c9c2ab67347d6fe53270e8d3df20868",
+        "hash": "sha256-D4jFev0DLZKx/00hq0NzU+W/bRM6jc48Y9r5fz/liss="
       },
       "src/third_party/vulkan-deps": {
         "url": "https://chromium.googlesource.com/vulkan-deps",
-        "rev": "89c8e85edb61327644aca41e27641b43711bc783",
-        "hash": "sha256-r6ttlYFgrJcsHXb9Rdro4/KIQyPfv8ViueSaPRux7YM="
+        "rev": "14ee2ae607c275ecc1769f83e1a05376afa20c68",
+        "hash": "sha256-YKwThfaeKve9Ye8ymQ//z0NM+g9+EwAWYMq8ZYqfxAw="
       },
       "src/third_party/glslang/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/glslang",
-        "rev": "5d69854866df654a898a32d93cff20a181ac82ed",
-        "hash": "sha256-DWvwxPD2T9Ojwg3sRKWuTlt36kqBk0wn5ii7PoXvd5E="
+        "rev": "23076b376e06a99b4c765df5c9836d127c8bbbfc",
+        "hash": "sha256-FXn6G+2wuSSUY6+oz2g+aiI/8pFSDJtqjIoIU1cj5Mo="
       },
       "src/third_party/spirv-cross/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
@@ -727,38 +732,38 @@
       },
       "src/third_party/spirv-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Headers",
-        "rev": "0d25db97cb9b8f725e4c95e4553001710e7fc39d",
-        "hash": "sha256-HvdKHnraSSWBriVgiNfhnC60moYRseDb3aRxxoANX1I="
+        "rev": "496543121ce6419f23d6fa5d7194ba66c36212d2",
+        "hash": "sha256-PTD3GxQnENDngl6bf9YCmCVmvRgdBZczBosFCOCYEXU="
       },
       "src/third_party/spirv-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Tools",
-        "rev": "e39e5c5838bc4b4162c349f2a2e5f163efe5432f",
-        "hash": "sha256-lNBakr+4dRpdjbw204vjarZyz9PLCsFSW/4iFboknCI="
+        "rev": "3a2f6ea08f17f149908a17ff9ba6cba4791d7f96",
+        "hash": "sha256-kDWkBKCHsel9Pqsl+4O3RDGhp+jo/XGRqUmsUig1O0k="
       },
       "src/third_party/vulkan-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Headers",
-        "rev": "0b7f383797fa7be53ae28213e001ae60668ee511",
-        "hash": "sha256-hRAu7Gj7t38huQSKceL6eq5LSjto8pByxmZgkiQIX3o="
+        "rev": "31386378257ac8653ce5b32c93baec385259ebbe",
+        "hash": "sha256-Omj3ohUnf10RzM0QSnoJvGCcURfSOa+kFo/UaKR6ruk="
       },
       "src/third_party/vulkan-loader/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Loader",
-        "rev": "83ddfc5ec5ca64ddd1055cefa1559c568101075a",
-        "hash": "sha256-LqklBLCWg04Qet0CtffTQwqBvkeu2Py8DM8eNuideNo="
+        "rev": "07e50bb6cc89025c37586efd215e2b8280670978",
+        "hash": "sha256-2t3CHuqKM7G4A4YApCTgUZn9kpCYswe+Z8QFbQj9yis="
       },
       "src/third_party/vulkan-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Tools",
-        "rev": "99140cef98b4ea135141e0040d84c17a1543e5e3",
-        "hash": "sha256-lETdemR3/hkPULaDpnrH8mEnL+CBKiXb9YQE1cdG260="
+        "rev": "af0452ed9eedc16acbe58ef378177057d67a8d84",
+        "hash": "sha256-rlM3akwm7o8lK1BO5hmbrfiiE8nozmxaPW+vn6EthEA="
       },
       "src/third_party/vulkan-utility-libraries/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Utility-Libraries",
-        "rev": "245b48c522b5375c0acd5377d52bef5e4917f31e",
-        "hash": "sha256-1h5iWfG+6dOhS6JX4mCyAHbbBe6Nnge775614Atwi1c="
+        "rev": "634022187b2cd1e02e4793e75cdc569ed90e1f51",
+        "hash": "sha256-RczW76DsQCO4pv4wmJKW17iZaGT/GuQ1bDVn/yHt/Hs="
       },
       "src/third_party/vulkan-validation-layers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-ValidationLayers",
-        "rev": "6d4c4f8b14241307a822f21bb9453b2380b66117",
-        "hash": "sha256-fk0IXwY5LJk0WNQHERtq3Yt7KpwBLppkHFgoH47RHpo="
+        "rev": "9ef2b8b81b6273898f37345472d87ca59d3e8d91",
+        "hash": "sha256-MgDP56c9vwj6y7fHMcZzDRC/KmiCqfvEip4H28hCXxU="
       },
       "src/third_party/vulkan_memory_allocator": {
         "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator.git",
@@ -772,8 +777,8 @@
       },
       "src/third_party/wayland-protocols/src": {
         "url": "https://chromium.googlesource.com/external/anongit.freedesktop.org/git/wayland/wayland-protocols.git",
-        "rev": "efbc060534be948b63e1f395d69b583eebba3235",
-        "hash": "sha256-tdpEK7soY0aKSk6VD4nulH7ORubX8RfjXYmNAd/cWKY="
+        "rev": "ee78491a237eaff9389a0ccf8680521d074407d3",
+        "hash": "sha256-kYCbEbh4C4FnqJzwrI+6soYTm5qffEor1Rn2B2f1IKA="
       },
       "src/third_party/wayland-protocols/kde": {
         "url": "https://chromium.googlesource.com/external/github.com/KDE/plasma-wayland-protocols.git",
@@ -797,8 +802,8 @@
       },
       "src/third_party/webgpu-cts/src": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts.git",
-        "rev": "2959e1c3959aa55cd3f02726995ae68159d0e064",
-        "hash": "sha256-Z8hszmUjsRupyLk6LTit1R2rZyYfOakTJ75niMwl/Xs="
+        "rev": "c354d28170af04797c053d223ff53dbdb9e17b8d",
+        "hash": "sha256-bxyqAoOd3NCcH85iDCl1S/QO+SvS+zkwcwWN/sMhJp4="
       },
       "src/third_party/webpagereplay": {
         "url": "https://chromium.googlesource.com/webpagereplay.git",
@@ -812,8 +817,8 @@
       },
       "src/third_party/webrtc": {
         "url": "https://webrtc.googlesource.com/src.git",
-        "rev": "9ea5afcad008b940468c2a15aec339592cf5a935",
-        "hash": "sha256-y0W8g4STp/9vJJQ6ZBt4Pssl9kFLEF1WChxDD+sm68E="
+        "rev": "3a8b0c76e6b7bf0e72141047f82eb2c3f4862c8d",
+        "hash": "sha256-G0R6xmcvBfbd+UghQScDeOvRxB8vbpDA8DxMSvQvkS8="
       },
       "src/third_party/wuffs/src": {
         "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
@@ -827,8 +832,8 @@
       },
       "src/third_party/xnnpack/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/XNNPACK.git",
-        "rev": "eccfcfe85b347d8f48015ecdf9fa7db1a9ef61cb",
-        "hash": "sha256-BqbqC2PUcvTdz3IxxkySHxzpfNp1uI7dFLMx50JbXMc="
+        "rev": "1eb7302a49e708c5c4dc3dd473be6e60ec598d6a",
+        "hash": "sha256-TLdfmJ8w5fNg7bIujsXq7ANzXRV0BcwVhD2hpqYu5NA="
       },
       "src/third_party/libei/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/libinput/libei.git",
@@ -837,18 +842,18 @@
       },
       "src/third_party/zstd/src": {
         "url": "https://chromium.googlesource.com/external/github.com/facebook/zstd.git",
-        "rev": "5c7b7bad26808e6b40ac3b3d0075466e27738a9d",
-        "hash": "sha256-dncfOdwIDcMGT5VvzpzMBAbLkE4e6vAPeZBlEmoWcCc="
+        "rev": "10da6ba6de05e29169261fa4b68eb99239f770dd",
+        "hash": "sha256-SlzDju1lHe7uRgMbdA5txa4FQQrzhjY2z5gygU6qpME="
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "d1fed5cd7e3b114dea70f18b20d26f816322833d",
-        "hash": "sha256-plk9HJHbve54eqfGDBi1gfUqTfFNBNUBHa2YEZQnPmw="
+        "rev": "671f7c27ac0403ceb8074a8dfbcc02cdd7369c3f",
+        "hash": "sha256-0eEMZgbwW5edL4as79OibOVQidQL5rWYcGSdpq7ZPQo="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
-        "rev": "e64987d3ea47f5f5d00c66de617aec591d1c0bcf",
-        "hash": "sha256-LEVJVFhLptUEXDqGt6n9GybLOTfl3uAc2+ifvoD5kiU="
+        "rev": "73470db4a7810560ec92e8aa27ff3c6a8a36bea5",
+        "hash": "sha256-iUlZMjnYSwJgMiy+e79q/L+a7XpdOaK4aY+cd0ianFo="
       }
     }
   },
