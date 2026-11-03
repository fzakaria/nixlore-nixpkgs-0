From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 156.0.8078.79 -> 157.0.8103.38
Date: Tue, 03 Nov 2026 22:40:36 +0000
Message-ID: <582857.patch.cbe094a83aad@nixpkgs.nixlore.dev>
In-Reply-To: <582857@nixpkgs.nixlore.dev>
References: <582857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582857/commits/cbe094a83aad0c6d7f9ddcebf2401e724ec62272
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop.html

This update includes 213 security fixes.
---
 .../networking/browsers/chromium/common.nix   |  85 +++--
 .../networking/browsers/chromium/info.json    | 309 +++++++++---------
 2 files changed, 206 insertions(+), 188 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 48aaa4a9684e..01bd45904154 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -208,19 +208,18 @@ let
 
   _crubit =
     {
-      "155" = {
-        # version string wrong on purpose because of a previous typo
-        version = "0-unstable-2026-09-11";
-        rev = "a355b02da81bc9f350925c73ec0322ce4d5140f1";
-        hash = "sha256-Z2wsYe2Tln+CeAV9naC1QRnmvrz3HZXF06cNIp1RqU4=";
-        cargoHash = "sha256-5EB6yTk+eGffjUK/TXf6ZxCU0p05Dh1nL8q3Nl6TiiY=";
-      };
       "156" = {
         version = "0-unstable-2026-09-09";
         rev = "a355b02da81bc9f350925c73ec0322ce4d5140f1";
         hash = "sha256-Z2wsYe2Tln+CeAV9naC1QRnmvrz3HZXF06cNIp1RqU4=";
         cargoHash = "sha256-5EB6yTk+eGffjUK/TXf6ZxCU0p05Dh1nL8q3Nl6TiiY=";
       };
+      "157" = {
+        version = "0-unstable-2026-09-30";
+        rev = "20dc640430bd60ff2f7f8dbf69c311c5f807adde";
+        hash = "sha256-rfqmDsqdABuUIDHOu+pLjExbWMbhdvB5U82oxvCTBHA=";
+        cargoHash = "sha256-oTuGEb0NK+pC9X6kwt6C6qFW6sIWp6j+m5ySv3VXgVA=";
+      };
     }
     .${lib.versions.major upstream-info.version};
 
@@ -235,23 +234,25 @@ let
       inherit (_crubit) rev hash;
     };
 
-    patches = [
-      (fetchpatch {
-        # needed for patch below
-        name = "partial-rustfmt.patch";
-        # https://github.com/google/crubit/pull/2151
-        url = "https://github.com/google/crubit/commit/3ed0fa613223e09172e22363953f6587fe5d8bb7.patch";
-        includes = [ "cc_bindings_from_rs/rustversion_impl.rs" ];
-        hash = "sha256-+JMYo6ujPF4lQNUUAXwV6D2A4Ss39y8fh+V9lv8BZ2I=";
-      })
-
-      (fetchpatch {
-        name = "fix-rust-1.99-compat.patch";
-        # https://github.com/google/crubit/pull/2204
-        url = "https://github.com/google/crubit/commit/943b515b25ca3868050b3ea3410b0b979ccc28a2.patch";
-        hash = "sha256-pgoAX+pjliRM230w2GS07hbrR2USe5heQP4ETjiacrA=";
-      })
-    ];
+    patches =
+      lib.optionals (!chromiumVersionAtLeast "157") [
+        (fetchpatch {
+          # needed for patch below
+          name = "partial-rustfmt.patch";
+          # https://github.com/google/crubit/pull/2151
+          url = "https://github.com/google/crubit/commit/3ed0fa613223e09172e22363953f6587fe5d8bb7.patch";
+          includes = [ "cc_bindings_from_rs/rustversion_impl.rs" ];
+          hash = "sha256-+JMYo6ujPF4lQNUUAXwV6D2A4Ss39y8fh+V9lv8BZ2I=";
+        })
+      ]
+      ++ [
+        (fetchpatch {
+          name = "fix-rust-1.99-compat.patch";
+          # https://github.com/google/crubit/pull/2204
+          url = "https://github.com/google/crubit/commit/943b515b25ca3868050b3ea3410b0b979ccc28a2.patch";
+          hash = "sha256-pgoAX+pjliRM230w2GS07hbrR2USe5heQP4ETjiacrA=";
+        })
+      ];
 
     buildInputs = [
       buildPackages.rustc.llvmPackages.llvm
@@ -289,11 +290,7 @@ let
         sourceRoot
         ;
       nativeBuildInputs = [ zstd ];
-      hash =
-        if chromiumVersionAtLeast "156" then
-          "sha256-hb/HSco4PeudjnZFGb2+IHw4rQ7ShI42XWqKOwdgrb4="
-        else
-          "sha256-RO1fJ4Qgt5CxcEwtZT+7SZx7XqiaAmURK3DdEnzIP2k=";
+      hash = "sha256-hb/HSco4PeudjnZFGb2+IHw4rQ7ShI42XWqKOwdgrb4=";
     };
 
     nativeBuildInputs = [
@@ -312,11 +309,11 @@ let
   # https://chromium.googlesource.com/devtools/devtools-frontend/+/66df492aaa0129d090937e933dd44c5389ab24d2/package.json#57
   _esbuild =
     {
-      "155" = {
+      "156" = {
         version = "0.28.2";
         hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
       };
-      "156" = {
+      "157" = {
         version = "0.28.2";
         hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
       };
@@ -413,12 +410,13 @@ let
   );
 
   bidi = fetchzip {
-    # https://chromium.googlesource.com/chromium/src/+/156.0.8078.47/third_party/chromium-bidi/DEPS#64
+    # https://chromium.googlesource.com/chromium/src/+/157.0.8103.38/third_party/chromium-bidi/DEPS#64
     # FIXME: We cannot use fetchNpmDeps here because the package-lock.json uses airlock-proxy.uplink.goog:999 a bunch of times
-    url = "https://commondatastorage.googleapis.com/chromium-nodejs/chromium-bidi/028c7baf9de02f6ae103b1911ab13d1aeb48f0ddd8fa702f9c150cdaf8cb5f5b";
+    # EDIT: We could probably use the same string replace we use for fetchNpmDeps in third_party/node
+    url = "https://commondatastorage.googleapis.com/chromium-nodejs/chromium-bidi/7da310bf46956828c164237a912a201d21f51220dfbe60df454188dbad75889c";
     extension = "tar.gz";
     stripRoot = false;
-    hash = "sha256-7QePRM3DcHkGKalADPYBiLDljJoWK5sEzgn+k9SqfHU=";
+    hash = "sha256-1g+AkeY+7SbP6ex0/dSVsg+ZE2K7G2m+ZiDVDM84ylg=";
   };
 
   base = rec {
@@ -443,6 +441,11 @@ let
         hash = upstream-info.deps.npmHash;
       }).overrideAttrs
         (p: {
+          # TODO: npmRegistryOverridesString does not appear to work for airlock-proxy.uplink.goog:999
+          postPatch = lib.optionalString (chromiumVersionAtLeast "157") ''
+            substituteInPlace package-lock.json \
+              --replace-fail "http://airlock-proxy.uplink.goog:999/npm/artifact-foundry-prod/ah-3p-staging-npm/" "https://registry.npmjs.org/"
+          '';
           nativeBuildInputs = p.nativeBuildInputs or [ ] ++ [ zstd ];
         });
 
@@ -830,7 +833,7 @@ let
       # both (all) architectures instead.
       ./patches/chromium-151-dawn-use-Go-from-PATH.patch
     ]
-    ++ lib.optionals (chromiumVersionAtLeast "151.0.7922.169" && !ungoogled) [
+    ++ lib.optionals (versionRange "151.0.7922.169" "157" && !ungoogled) [
       # Don't show misleading Terms of Service dialog on first run that literally says [^1]
       #
       # > This Space Intentionally Blank
@@ -842,6 +845,8 @@ let
       # actually worthwhile, we can drop this revert and update our VM test to handle this dialog.
       # Exclude ungoogled-chromium, as it ships its own variant of this patch.
       # [^1]: https://chromium.googlesource.com/chromium/src/+/151.0.7922.169/components/resources/terms/terms_chromium.txt
+      #
+      # Fixed in M157+ thanks to https://chromium-review.googlesource.com/c/chromium/src/+/8500082
       (fetchpatch {
         name = "chromium-151-revert-Show-Linux-first-run-terms-of-service-dialog-by-default.patch";
         # https://chromium-review.googlesource.com/c/chromium/src/+/8257374
@@ -1071,6 +1076,10 @@ let
         cp -r ${bidi} third_party/chromium-bidi/node_modules
         patchShebangs third_party/chromium-bidi/node_modules
       ''
+      + lib.optionalString (!isElectron && chromiumVersionAtLeast "157") ''
+        substituteInPlace third_party/node/package-lock.json \
+          --replace-fail "http://airlock-proxy.uplink.goog:999/npm/artifact-foundry-prod/ah-3p-staging-npm/" "https://registry.npmjs.org/"
+      ''
       +
         lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform && stdenv.hostPlatform.isAarch64)
           ''
@@ -1167,10 +1176,14 @@ let
         # TODO: remove opt-out of https://chromium.googlesource.com/chromium/src/+/main/docs/modules.md
         use_clang_modules = false;
       }
-      // lib.optionalAttrs (chromiumVersionAtLeast "155") {
+      // lib.optionalAttrs (versionRange "155" "157") {
         # https://chromium-review.googlesource.com/c/v8/v8/+/8365609
         v8_use_metagen_instance_types = false;
       }
+      // lib.optionalAttrs (chromiumVersionAtLeast "157") {
+        # https://chromium-review.googlesource.com/c/v8/v8/+/8524366
+        v8_use_metagen = false;
+      }
       // lib.optionalAttrs (chromiumVersionAtLeast "150") {
         # ERROR at //build/modules/BUILD.gn:80:23: Directory does not exist: /usr/include/
         #     system_headers += expand_directory("${sysroot}/${root_include_dir}", true)
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 26d0d4b2a549..9bbfb3859305 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,28 +1,28 @@
 {
   "chromium": {
-    "version": "156.0.8078.79",
+    "version": "157.0.8103.38",
     "chromedriver": {
-      "version": "156.0.8078.80",
-      "hash_darwin": "sha256-/YkAZPWbSB3VCIdNUmk7c2uwxcoIDXWqoj5o5Tsty6E=",
-      "hash_darwin_aarch64": "sha256-98N/tPUDDtEQ1o7hY2Xm35uDAznNfHKOq5DfgaBWgKE="
+      "version": "157.0.8103.39",
+      "hash_darwin": "sha256-YzciiEYrOV6zgReC39Sm4f1BV3HktSi0VTz/drlB5Fk=",
+      "hash_darwin_aarch64": "sha256-DeSSoqtdEO0wvS2LEAejtGOku5PooRPX509LZ2BOq7Y="
     },
     "deps": {
       "depot_tools": {
-        "rev": "a07c06fe67a1a9d64ac4728df3a11c1ceb0cf73e",
-        "hash": "sha256-HarXNOKhTGsm5r52JMGBZ/KdM4Kbvy87PqqGxj2QbjQ="
+        "rev": "96b9c092c0cdaa9f1ec87b0af777ec85977dee91",
+        "hash": "sha256-XcnkXK9hxAdHISWT1h37Z+kUG0tnCuOoy7t6B02iU5g="
       },
       "gn": {
-        "version": "0-unstable-2026-09-28",
-        "rev": "510ec7992c30f172205792f190e96111a896ba8f",
-        "hash": "sha256-hmbaR9MfMh5Wn9dARc+QeHmEdkG6WDtvT11IFD5vzJo="
+        "version": "0-unstable-2026-10-08",
+        "rev": "0035961837fbcfe875d855744b3eda4fd2eefb43",
+        "hash": "sha256-NOgASZ0XgcDCKozZ2Qdt7/D4c91t3KxZbjACT8zR/OA="
       },
-      "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
+      "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "a21ce95c24ce3964416f09ae1862f53f319eb4d0",
-        "hash": "sha256-5KN7UQ76eSN6TxO6AWbpQTV5DPqHXxsUok3MTirhaxE=",
+        "rev": "a733b5afbb3ba618844ff8876b89ad1a774b2f18",
+        "hash": "sha256-Edfnsq63i16gsrT77OjDQ1VGhZG5zpLB+6yO8MVzz6w=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -32,8 +32,8 @@
       },
       "src/third_party/compiler-rt/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt.git",
-        "rev": "627967b9c76e9a9d09a29e2c48a9283556f5a3a3",
-        "hash": "sha256-5tuKeJDijNoJ+SDG63kR2vi5SFDQJlpE8s7xL/ndUJ0="
+        "rev": "745ff42c0ef36daa46b309fb0de9b85bea856f54",
+        "hash": "sha256-hjr+pLO5BEgkJXcCqld8Mz2zUo4j7a5HoGVOCifru/Y="
       },
       "src/third_party/libc++/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git",
@@ -42,18 +42,18 @@
       },
       "src/third_party/libc++abi/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git",
-        "rev": "127292c11d332549ba1e0aebcece6d4c91de9239",
-        "hash": "sha256-GdjIDdOv4wW99TJXc14sv0t4CbMCJQJObeWfLPBtRsw="
+        "rev": "0e691bb69ac90450d8d53bc8ee5968c62f9c15a7",
+        "hash": "sha256-fFTGBlhE1xQcgoxIfroTmKrhj3BneiLt8vsPr1JlE9g="
       },
       "src/third_party/libunwind/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git",
-        "rev": "8d41badfccd4bc7dfd17817f65217f2868d69be8",
-        "hash": "sha256-CYzqg2Bx5fSkp1fa8nWnxG4uIHocZYZy+DN5gYvagt4="
+        "rev": "9c0490ec858b3201b9aedbe219b530b95dc0be7e",
+        "hash": "sha256-JDPGyhiEPgM3C0OPd45y27Xoaz8fS5lnzyOgkw3uzhc="
       },
       "src/third_party/llvm-libc/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git",
-        "rev": "b8b28272d32b75f0ee71acd2fa1144c8b5b95460",
-        "hash": "sha256-93RkcksgiFhm6f+6W7oc44EaLxihY0URrIMYszQyQFM="
+        "rev": "97e60a1e7f7180965cc84e22ddde9f1d4ffd640f",
+        "hash": "sha256-zv8hCCISx2AiKeyLwZ8MGAM4LnBOAGYHH4jqCR9y94s="
       },
       "src/chrome/test/data/perf/canvas_bench": {
         "url": "https://chromium.googlesource.com/chromium/canvas_bench.git",
@@ -72,8 +72,8 @@
       },
       "src/docs/website": {
         "url": "https://chromium.googlesource.com/website.git",
-        "rev": "70bb13377fed8671966ab9565b7627f2e73ae1a2",
-        "hash": "sha256-9y7mx7wiwqzdM6SjNUmhLxFB3JkdVrdOu0NWQm09UDc="
+        "rev": "f1913ba8be7e2f05851aa2f3624ad055c13243cf",
+        "hash": "sha256-PiOf4LriUclfCy/rjfJJoRlLrO5+BPTk4YH++kEBFlU="
       },
       "src/media/cdm/api": {
         "url": "https://chromium.googlesource.com/chromium/cdm.git",
@@ -82,8 +82,8 @@
       },
       "src/net/third_party/quiche/src": {
         "url": "https://quiche.googlesource.com/quiche.git",
-        "rev": "a1628192cf32ba40d21e0dd80f485d68c24ff87a",
-        "hash": "sha256-+67MRq/zzJIltgLPOhOvsIGOJyH4i8EH+tsdw3AK+mw="
+        "rev": "541aa2a7889b7ea7651e41afc58211f2a256850a",
+        "hash": "sha256-BtznrgJTTaxLqhzjmYrWv0q3UhzRE2Cm3JuwgLMvThE="
       },
       "src/testing/libfuzzer/fuzzers/wasm_corpus": {
         "url": "https://chromium.googlesource.com/v8/fuzzer_wasm_corpus.git",
@@ -92,8 +92,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "127e783de33425c27a70a3f48da9d9202d6a0745",
-        "hash": "sha256-KYCjI3BrREBHvwtCgioPz+38GXWOffEez9sZqpZDmS0="
+        "rev": "751417514a521b2e92d6928260c62122138824d3",
+        "hash": "sha256-KyWs3Y+J5yAXoX8AapbdTAQgONg86Z+v5UqBIDG9YVs="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -107,8 +107,8 @@
       },
       "src/third_party/angle/third_party/VK-GL-CTS/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/VK-GL-CTS",
-        "rev": "93bca01861b0e3ef3c387027a9791e6d065f900c",
-        "hash": "sha256-dB0Z2Ecg+BrpZNfCLACK6Gqw5cqQn1cO8P3zlZNWZ+o="
+        "rev": "c28b3629309398dc2641c8d4d40079a952160cba",
+        "hash": "sha256-letq9Q2Ca4JnnkQzrA8sAjen7Aotq/sFlEvdQVHflHE="
       },
       "src/third_party/anonymous_tokens/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/anonymous-tokens.git",
@@ -127,13 +127,13 @@
       },
       "src/third_party/dav1d/libdav1d": {
         "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git",
-        "rev": "bf5a8792744ee78c977dfb16503f9156dde6401d",
-        "hash": "sha256-UE2U1jns6+TL/p1WQ1A2PqPhITFrx71B0B339SvUhjY="
+        "rev": "99f3354ed0b9b4bf3c7c9347318dbcc522c94af5",
+        "hash": "sha256-avb/o0BmRfx9PFg4UMfH6psnamwwU0qW7gVi2rCjvPQ="
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "8114a24a35eed1db88d1d897e8bd193a8c334712",
-        "hash": "sha256-dqhsoLcd9v5DEXxUll1c5/cNQMbk/EXhM5fR7T/ch3E="
+        "rev": "3c24c91e70eaf701ae92ab8cc414669cc4c38892",
+        "hash": "sha256-S6QiLSiNUN1mCfTeEQiu2wrm7Nq3ShEVpLxL7L7shzY="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -152,8 +152,8 @@
       },
       "src/third_party/dawn/third_party/OpenGL-Registry/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/OpenGL-Registry",
-        "rev": "1cdd228e34966dd6b95bd203e9f84faba0f371a1",
-        "hash": "sha256-oiHZr5toqrC/Dcs2R4uhuPzAFPPLvRPyOlr2dm5cSBE="
+        "rev": "6af574a14089ccfee87efe230ebcdd8742859813",
+        "hash": "sha256-STucWu1jVFoj2Tcr7xC1fj/t71cgXypBZs0taZVrn1w="
       },
       "src/third_party/dawn/third_party/EGL-Registry/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/EGL-Registry",
@@ -162,13 +162,13 @@
       },
       "src/third_party/dawn/third_party/webgpu-cts": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts",
-        "rev": "81aeeb49e5b15587ec6c1f59b2fdcb4074ffcf63",
-        "hash": "sha256-dTapJsIGrOr5mOLdV7pgIdc2t3S38z0QETVarpcwPVg="
+        "rev": "cc11994e92512d0a3715e9d28876ec48accb971a",
+        "hash": "sha256-+ikxnPBYDEBITYPaybQCowre+eDVKxrQnbImjUTCqWo="
       },
       "src/third_party/dawn/third_party/webgpu-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webgpu-native/webgpu-headers",
-        "rev": "0caa056b5c804e9219d5f8c668a7c29d4dd9c95b",
-        "hash": "sha256-e6zw5+bICNi9FrxeB5tlpmSh32n6+OUXtErg1gkMQmk="
+        "rev": "a1dc77409bb2b8bd80540cbf4b8db219e123e909",
+        "hash": "sha256-hkwn8AMzkjF6j2J5qJo8FYAoMeBc0DjU0/FQddSgg/s="
       },
       "src/third_party/disarm/src": {
         "url": "https://chromium.googlesource.com/external/github.com/aengelke/disarm.git",
@@ -197,23 +197,23 @@
       },
       "src/third_party/boringssl/src": {
         "url": "https://boringssl.googlesource.com/boringssl.git",
-        "rev": "2ea3200c3a3ec176613ab7a0b9a4ffc6db846120",
-        "hash": "sha256-ua4WDGGMsRypx31RPi1KzyTf3bQ10k601ljeZx+mBOA="
+        "rev": "5b83e5d1abf0ae0033ae52ab579d906b67633b2c",
+        "hash": "sha256-TPwlW/v5Vx6h0pSddm3fhf4Fs714w/8zqqYV45aK1tA="
       },
       "src/third_party/breakpad/breakpad": {
         "url": "https://chromium.googlesource.com/breakpad/breakpad.git",
-        "rev": "868abe6f016cfeabfb7208681e89031ae667c336",
-        "hash": "sha256-MQJiDXmNBMZjXDzqizSn3pJoJmRvD4gVygSeiAR8gmI="
+        "rev": "6598c9c33fc02da7805401f3b0f1a733e6a24071",
+        "hash": "sha256-tS/maYabuAo7l2smTcsCmrIGMg0vcslJl0weLaOA9gM="
       },
       "src/third_party/cast_core/public/src": {
         "url": "https://chromium.googlesource.com/cast_core/public",
-        "rev": "f5ee589bdaea60418f670fa176be15ccb9a34942",
-        "hash": "sha256-yQxm1GMMne80bLl1P7OAN3bJLz1qRNAvou2/5MKp2ig="
+        "rev": "1629985cfc0b065310738512a000b6e68716aa03",
+        "hash": "sha256-Q93HYQK+gabwn9zgbgMuP1i2A5aF6oFqbyEGrHqbJy0="
       },
       "src/third_party/catapult": {
         "url": "https://chromium.googlesource.com/catapult.git",
-        "rev": "f411808cd159db5e47be79ebee59fffca3da1bd4",
-        "hash": "sha256-85mUOVcvtQiJ7cLlkHCubWgZh6bmfgSTIyeNbDt+iss="
+        "rev": "3d4673f57764ba5f999699abf34a52a3584e8b6c",
+        "hash": "sha256-sJaAZNcvxTuYocLmOPiswhrHcEspOX+NpiUT35GGyrQ="
       },
       "src/third_party/ced/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git",
@@ -247,28 +247,28 @@
       },
       "src/third_party/cros_system_api": {
         "url": "https://chromium.googlesource.com/chromiumos/platform2/system_api.git",
-        "rev": "0af149cadb77d8e4002cd5e9162043a498db494a",
-        "hash": "sha256-YzfZIybHgDKH6iSdqYirXx+60wz8NE38HMudotub7XI="
+        "rev": "c21834b66e85db8f93d7da9b9173bb640f9a6e51",
+        "hash": "sha256-YqFppy+xVByVfSr4ZOF9QVsfq/6+UkJXsKQRO6TGn+U="
       },
       "src/third_party/crossbench": {
         "url": "https://chromium.googlesource.com/crossbench.git",
-        "rev": "043866e26bee4936f0a6a3cf87813fb928d7ea1f",
-        "hash": "sha256-GSUECIv1MBl/6FoPZmb8BlBdaAigUMriOrvVh9XutOA="
+        "rev": "87113d767a7d9d4f1fbdaccfd877ee36d3f4b2c7",
+        "hash": "sha256-Vq87IFr4bnDzY/hFEKbgbRWvqDkwzo93aaApu43z1uo="
       },
       "src/third_party/crossbench-web-tests": {
         "url": "https://chromium.googlesource.com/chromium/web-tests.git",
-        "rev": "4483f71db32259409d9c5f7c4c95e2605b7a3b13",
-        "hash": "sha256-4urm1A/L+rTE9Z4axJL0ztT0wbm8yzBrmlXHIptZiiw="
+        "rev": "ca67d07edc2937541c38bb57e680f3787c446d0d",
+        "hash": "sha256-tsQ/SsBiuRXKgHVCJyzFpERBszhPU9/JGXdnPYhPloE="
       },
       "src/third_party/depot_tools": {
         "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git",
-        "rev": "a07c06fe67a1a9d64ac4728df3a11c1ceb0cf73e",
-        "hash": "sha256-HarXNOKhTGsm5r52JMGBZ/KdM4Kbvy87PqqGxj2QbjQ="
+        "rev": "96b9c092c0cdaa9f1ec87b0af777ec85977dee91",
+        "hash": "sha256-XcnkXK9hxAdHISWT1h37Z+kUG0tnCuOoy7t6B02iU5g="
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "8c62f844ad8e0664ff41a633bfc17c472f1c5fd6",
-        "hash": "sha256-fICLXlsXpQz1/AIAau3hdFwGBm/6WCZmHxuPmxs2ThI="
+        "rev": "12ada949de6a27116dea47c600da5322f44c64f4",
+        "hash": "sha256-9JV9WNyFnPQJOLbjhCQ4QdLbvbhG29/yzmxooRanEtw="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -277,8 +277,8 @@
       },
       "src/third_party/ds_store/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/ds_store.git",
-        "rev": "6f971c764a511f609615c6c4f5ae2a9403ff32cb",
-        "hash": "sha256-YP0YH2PTejiGSNq9psQdZM62cY95Nvt63Zvk9IbV0kA="
+        "rev": "3a85d45dbb9dc08a6d74770010e5053e0561e538",
+        "hash": "sha256-Fso2CC8nW2xI5M3meLdcjHfrPKk2TthkAxUMYZZ1BJ4="
       },
       "src/third_party/dragonbox/src": {
         "url": "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox.git",
@@ -287,8 +287,8 @@
       },
       "src/third_party/eigen3/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.com/libeigen/eigen.git",
-        "rev": "04bfe22876d3bab4260f39491cce7a8df17daa40",
-        "hash": "sha256-Iry7rqUC1CdGLIQH5pm1qaMrq8ZD1GiHX4HsEw3Tt48="
+        "rev": "80778f586abc56b544e92e5423e71991007c197f",
+        "hash": "sha256-uYPx5Hw1Z6Ug2K+dw3dvRA4bGzxxTJnAy7TS2bpXpM8="
       },
       "src/third_party/farmhash/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/farmhash.git",
@@ -297,18 +297,18 @@
       },
       "src/third_party/fast_float/src": {
         "url": "https://chromium.googlesource.com/external/github.com/fastfloat/fast_float.git",
-        "rev": "b0ab987b3dfdde13fa1915f65ef2a5c068d9208c",
-        "hash": "sha256-Hfnoet/FMCqm5Qx7A6/2NnSlmWgTFJrOqHvXh1TDd6U="
+        "rev": "42f254836ee416ffcf2f4e6576260003ac33d48c",
+        "hash": "sha256-HnxLKPATEMGZoUvsbtEv/inmQr4AzwWfChP3UDDeUJA="
       },
       "src/third_party/federated_compute/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-parfait/federated-compute.git",
-        "rev": "f5241fb459426f88af484a909927044a71306209",
-        "hash": "sha256-B6DRBWqq9UXYwmcZa/mqS7KY/JCAfCCPiSzX99kIsbk="
+        "rev": "a9d5262aa05a4b1ff3c23697d644023c5d913840",
+        "hash": "sha256-+2JqHj+wPdK6Co84iUnwjRBRmr8xolxsrcAknuZdY9g="
       },
       "src/third_party/ffmpeg": {
         "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git",
-        "rev": "9db86ce5b5b454dfc96c435f9f0723012980c37f",
-        "hash": "sha256-MI/yfyy3RnQXY3qowzRd032LsiirnQ43V7Z9G3E0AjI="
+        "rev": "5c85ff666b3434d9323b83437f910ad8431ab7c9",
+        "hash": "sha256-4FUmHoSWjpWWzz883OqAaUQ9CuCoXi3NR6MKOoFRyjE="
       },
       "src/third_party/flac": {
         "url": "https://chromium.googlesource.com/chromium/deps/flac.git",
@@ -322,8 +322,8 @@
       },
       "src/third_party/fontconfig/src": {
         "url": "https://chromium.googlesource.com/external/fontconfig.git",
-        "rev": "bd8f7b597de96761750d0365abb49b19d2f8d5c3",
-        "hash": "sha256-YbbkgCy+ivOj+OOKx3R5jmPZJrpP+d7ow6gR3NZgmqw="
+        "rev": "d416ada7b20a1cdd5050b60a7a1bbdb3d9ddd2dc",
+        "hash": "sha256-oe4OWQQyiuUHZcLQ7Rhtt2Wv1kv0OxNtZBbeK317wFU="
       },
       "src/third_party/fp16/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FP16.git",
@@ -337,8 +337,8 @@
       },
       "src/third_party/freetype/src": {
         "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
-        "rev": "891f904e2e7b4289f615598cd4b69832f87d2f3a",
-        "hash": "sha256-DOFkN/P0RARCU0kxB8J2X7UOnogrlBl5asuATzWBc4w="
+        "rev": "37515cf56ba3349656049edbed89ffc6f6466f2d",
+        "hash": "sha256-Mcmb67mYYs6c8yQv39iIq5gxUGBZmWQXkMGSOw6jt14="
       },
       "src/third_party/fxdiv/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FXdiv.git",
@@ -347,13 +347,13 @@
       },
       "src/third_party/harfbuzz/src": {
         "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
-        "rev": "f5efbbef3841bdcdc6427bde7c2971f62ac8c8f1",
-        "hash": "sha256-wUQCb2VoZ/bD/as7SBg39XCgbMzhpBFcuNy/gZmq5V0="
+        "rev": "12ee77ee00514c442bcd28f9aa9d56b708c37382",
+        "hash": "sha256-TPWKUApcxKnbFZmx0XjZeXEqVYWKWruF/MPYydKjKDQ="
       },
       "src/third_party/ink/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/ink.git",
-        "rev": "1d5a871aefe0a401685cd4388b9b92f9b1c5cadb",
-        "hash": "sha256-ESmSOE5vdunmGOPwJ2TKIJYMnNyZyXP/0zny4MNbM3Q="
+        "rev": "b6def591a73a6aa0ffce1e58dc69b39de31484ba",
+        "hash": "sha256-I6JGQQrInctpHXHot/92gxUSbe9EPDbkAAFdEdxgsGY="
       },
       "src/third_party/emoji-segmenter/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/emoji-segmenter.git",
@@ -362,8 +362,8 @@
       },
       "src/third_party/oak/src": {
         "url": "https://chromium.googlesource.com/external/github.com/project-oak/oak.git",
-        "rev": "14031232cec7d3d454e89bbae36404d74abf18dc",
-        "hash": "sha256-07MW//bffdPitD5jhwyqfCND3Hq9iKB7HcMGGZJ6GS4="
+        "rev": "3ec9bd888b4bcfbe5dea1def3c642911e71e1c96",
+        "hash": "sha256-Kj5H9+85KQvouPGWGiUwj+7FaCtbcszzv/7hc2+FpE8="
       },
       "src/third_party/ots/src": {
         "url": "https://chromium.googlesource.com/external/github.com/khaledhosny/ots.git",
@@ -402,18 +402,18 @@
       },
       "src/third_party/leveldatabase/src": {
         "url": "https://chromium.googlesource.com/external/leveldb.git",
-        "rev": "7ee830d02b623e8ffe0b95d59a74db1e58da04c5",
-        "hash": "sha256-a1fcVI9Vsm1qE17Fnx5UxwOy4ZFMMJ0OKwNs/gZHYQI="
+        "rev": "bb74ef739973a70ca9f0d90788a1da89b788c0ad",
+        "hash": "sha256-We8k4jQ/PlU4Lfd0B3vh3ridXThVDVsAYYCM8+FKGBU="
       },
       "src/third_party/libFuzzer/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt/lib/fuzzer.git",
-        "rev": "9951014982324338ea932dfdba259aeb1cca70f7",
-        "hash": "sha256-nrYn8GrGeCZtv2aUkx7jjdZftWEdiE8zF0uXLuSxWxQ="
+        "rev": "c7ea90fb61105752fa78e257e77a7c5d62fff7d3",
+        "hash": "sha256-U2di0nxo0UTycVzimBCCDpVllPMhmg6H7W0z/4l5vNo="
       },
       "src/third_party/fuzztest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git",
-        "rev": "7a8e9056de2a4f745082a4b3861a67ada47ced36",
-        "hash": "sha256-I0rldbb8zbskUiZpIi1UOaBLiwDBuAeHqYeeNdVzpPI="
+        "rev": "a8861f3aa71443dabaf42dc9cba78b3982524a51",
+        "hash": "sha256-t002FjWujqPyUTL9yUlpY8oXpgrigV7IyV4HLKgA6Fc="
       },
       "src/third_party/domato/src": {
         "url": "https://chromium.googlesource.com/external/github.com/googleprojectzero/domato.git",
@@ -427,13 +427,13 @@
       },
       "src/third_party/libaom/source/libaom": {
         "url": "https://aomedia.googlesource.com/aom.git",
-        "rev": "016144ea8b8b84b9cfa1c3fba56227b2d3471229",
-        "hash": "sha256-EmBofb9iGIimvJ5ruHAWJzLweB5aAs54/gh+tjsrLWU="
+        "rev": "5d3d740dde020e56edf33b686ff3a7848342319e",
+        "hash": "sha256-m3dp9A9UQ0Vs0Wa3eY5ehrUUvV5f79YdRICyS+9YSRk="
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
-        "rev": "d25069779cc7258d5f8816d3ca175d463b0b6444",
-        "hash": "sha256-Xn9QTuep5J13ubgPwBwsWGAjq2Bg13mO+Sgm5Ibd4zc="
+        "rev": "70426ba092e1136198239469c9273d1597052b25",
+        "hash": "sha256-vuvHyfZR8XZutChGpMTHG0t66rrekz+22BIVciRUp5k="
       },
       "src/third_party/nearby/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/nearby-connections.git",
@@ -492,8 +492,8 @@
       },
       "src/third_party/cros-components/src": {
         "url": "https://chromium.googlesource.com/external/google3/cros_components.git",
-        "rev": "0abb2efaa3d16db861c9710b193c39e657ac3bdf",
-        "hash": "sha256-viuntf6umyLZwDR9BXG+ZOakp9f8rvpZYDBYAUkKzL4="
+        "rev": "8d175bbffcaed7d388701535cc8c95457c179cff",
+        "hash": "sha256-R006KxdnaICIsOHpHlTQGKUJEkUs/PsetK2lISdDCDk="
       },
       "src/third_party/libdrm/src": {
         "url": "https://chromium.googlesource.com/chromiumos/third_party/libdrm.git",
@@ -522,13 +522,13 @@
       },
       "src/third_party/libphonenumber/src": {
         "url": "https://chromium.googlesource.com/external/libphonenumber.git",
-        "rev": "0ae309f1940227efe688f5eb1815ef45a6fbee8d",
-        "hash": "sha256-0dOWoIMFjdrz59OnshSk4uDg2AA33ENIdkrlLeqMy2Y="
+        "rev": "33be5664343676b27761213d8f5500d682568ea7",
+        "hash": "sha256-csaJmPPp6QhXLgwHpJJOuyAJ9MWlV3JPQO/XhOiuoPE="
       },
       "src/third_party/libprotobuf-mutator/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/libprotobuf-mutator.git",
-        "rev": "c1c950eae0440c3808f2b8bd7c57d0c6a42c1a90",
-        "hash": "sha256-Su1SPr/GEFi7/N8/HrFkVbGfWH0vYdcJ5/on8zLMcyU="
+        "rev": "4373c81cd7d50a65f7fbd8dc3779c0c3b1dc9d72",
+        "hash": "sha256-FGrDHr8ye/xG3Kw4256g946uquS6f7dFq0PBd5Vqx0Y="
       },
       "src/third_party/libsrtp": {
         "url": "https://chromium.googlesource.com/chromium/deps/libsrtp.git",
@@ -547,8 +547,8 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "de61454cf81594d5927899da122fc53dcc4a846e",
-        "hash": "sha256-L9Wjsr67RgZ1bj686Y7N5nweg2fmUzuR6IkezoMGHiU="
+        "rev": "d603b5421220b05fd37c5bb6439eb0398cc1f1fe",
+        "hash": "sha256-ijgDvjxgNSo/qHxADEA0zDgqyr7vnFBJOENkQOutgJY="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -557,13 +557,13 @@
       },
       "src/third_party/libwebp/src": {
         "url": "https://chromium.googlesource.com/webm/libwebp.git",
-        "rev": "b43b2caa710c0c997c066cb32c7fea1391fad70a",
-        "hash": "sha256-k+nEPxiBvfBKIBVHCCQUayhpiVPSScPHdTlUriCDDlQ="
+        "rev": "68dd1c3040d500f56fe7ffb754b1813fb64b5887",
+        "hash": "sha256-R2UDJ3L55jC+mWXSuETYrOgO7FIp/T+xPKgLJlddnfU="
       },
       "src/third_party/libyuv": {
         "url": "https://chromium.googlesource.com/libyuv/libyuv.git",
-        "rev": "f1c9b5898619f2ced836030c023249f5a8b189d1",
-        "hash": "sha256-eHKGS5lVlLx4o07OWw63xCOVR78H7j+nt5Tt0cm9gXM="
+        "rev": "1e2e3a35993609da1d89ac170b907719d555f4b3",
+        "hash": "sha256-AkCyW9qaI8ikrmXcehixiE0XTmMXjHCUtWZI4BAdMRE="
       },
       "src/third_party/lss": {
         "url": "https://chromium.googlesource.com/linux-syscall-support.git",
@@ -572,8 +572,8 @@
       },
       "src/third_party/mac_alias/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/mac_alias.git",
-        "rev": "d0c076b4562541c1509d9874f42880378245d268",
-        "hash": "sha256-bhU0/l+WnRai+hUPGUfwllkEAR9bnKbeaRLt0m/5XDE="
+        "rev": "ecc3ad82459ec92894de5994d1b5c4adacbbc7a7",
+        "hash": "sha256-KUy4BPspHpNEKRX0eZx3ugqfohnsQ8GOZiWyNjgi2Pw="
       },
       "src/third_party/material_color_utilities/src": {
         "url": "https://chromium.googlesource.com/external/github.com/material-foundation/material-color-utilities.git",
@@ -582,8 +582,8 @@
       },
       "src/third_party/minigbm/src": {
         "url": "https://chromium.googlesource.com/chromiumos/platform/minigbm.git",
-        "rev": "9d21b5cb5896c0cde186b54d430131f9f537104c",
-        "hash": "sha256-uzdoA4yBp3ZIHYtW/OsxfNwxtxKFo+V9jx3u3MEkrV8="
+        "rev": "a2d42f09d696b04e6ded5ad38596d8554ffd8988",
+        "hash": "sha256-kA1IqVVcN7hlt27RvNHJRlsbIGDSpV/0xeP5ZfJq+Io="
       },
       "src/third_party/pipewire/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/pipewire/pipewire.git",
@@ -607,8 +607,8 @@
       },
       "src/third_party/openscreen/src": {
         "url": "https://chromium.googlesource.com/openscreen",
-        "rev": "a515d3a249e7411fa251a27125815a06a2d73862",
-        "hash": "sha256-oQl+bL1fbvr42GqTgNrxNJX8upAFt9Nkn17580CnmfY="
+        "rev": "8978b74badf042795c07fcf99d0a53dccbd3dcf6",
+        "hash": "sha256-mao6MaBBFAYjwIwYMLNi27gOhx1qGyQxaCWGb9B7W9g="
       },
       "src/third_party/openscreen/src/buildtools": {
         "url": "https://chromium.googlesource.com/chromium/src/buildtools",
@@ -617,8 +617,13 @@
       },
       "src/third_party/openscreen/src/third_party/tinycbor/src": {
         "url": "https://chromium.googlesource.com/external/github.com/intel/tinycbor.git",
-        "rev": "bac6648fed8c0ff3d34616e4fff7cdcca634a18e",
-        "hash": "sha256-uORje/zcnyarvycjhpbaiP8bbaqhPQn5tJ3Ewc89mRA="
+        "rev": "213155c8729b07dea836c5ac6e807a089486bf7b",
+        "hash": "sha256-aVSaHJ+syjf/t4YE1UfmQnEclVTOASog9E9Rg1rnvNs="
+      },
+      "src/third_party/openscreen/src/third_party/simple_dns/src": {
+        "url": "https://chromium.googlesource.com/external/github.com/balliegojr/simple-dns.git",
+        "rev": "5c7ec98798d7c9f7d76df7aa3bbe754913ff5159",
+        "hash": "sha256-5rKB0P98L+PM8pA7j6Ebx5GMnq0C6awTYkltJjFOqOw="
       },
       "src/third_party/openxr/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/OpenXR-SDK",
@@ -627,13 +632,13 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "c97f02a3519c99d5969514970fd8186318cdb2b0",
-        "hash": "sha256-DdoMSaiwAb+nyq1Wppyv24S1ooR2XBDl6ydfD4O0t/U="
+        "rev": "a4d199fba716a1edcc5d032a1d875f9a8ef2c283",
+        "hash": "sha256-MXun5cwDHY45YXvdaUszTdTfPTOD0S4Fd/edfRZo07o="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
-        "rev": "403906f4adfbf287a02e5546f8430dcc9d56b649",
-        "hash": "sha256-co2BXwGSloHlAz2BZF3yDmEjfuOtjzFKEAdxTF8w+GE="
+        "rev": "b480aedf9171d15257a110f893bcaa940f94b907",
+        "hash": "sha256-bxgMzgWXcmSMttnTv01yVcOZRHxWyJK0RzlL1r+QFDQ="
       },
       "src/third_party/protobuf-javascript/src": {
         "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript",
@@ -662,8 +667,8 @@
       },
       "src/third_party/re2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/re2.git",
-        "rev": "972a15cedd008d846f1a39b2e88ce48d7f166cbd",
-        "hash": "sha256-oEU+dz8ax1S36+f9OysjB0GnQj8mjZx1VsZ/UgckdDI="
+        "rev": "2da0056814cf180480a19f5cf811e7e1c054bf6d",
+        "hash": "sha256-80ecSWwzVRH7upyKvmP4WVw9NzZQmP9ylyZIjzW7WCo="
       },
       "src/third_party/ruy/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/ruy.git",
@@ -682,8 +687,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "aa789d9bd566b9865add4070dc6777b3266c64e9",
-        "hash": "sha256-ynH8Q/2lx4HQTnQNXkaKFPpyiY3SNNiOtIr6TrUBWxA="
+        "rev": "ca84ce0a6f1659748188469a89361ccea71e3a64",
+        "hash": "sha256-H/tfxE+LzCXM5+qk0rVMUdjBPJHQ85JIYSV0ZY4BQIw="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -702,8 +707,8 @@
       },
       "src/third_party/swiftshader": {
         "url": "https://swiftshader.googlesource.com/SwiftShader.git",
-        "rev": "1e80438d2b93ef36a7c05f8d2b81233bac0e3d16",
-        "hash": "sha256-RGzptM7BlGbMEnvlf7ZEVKaXorch+aChrZt+PneXueA="
+        "rev": "0f87bb2d3742c2992fd1a7dcb2f051eebf79299c",
+        "hash": "sha256-HW0K7upAK1IqpzxQXNyQ/SVhguHJ8aloF5OuxO6xFaw="
       },
       "src/third_party/text-fragments-polyfill/src": {
         "url": "https://chromium.googlesource.com/external/github.com/GoogleChromeLabs/text-fragments-polyfill.git",
@@ -712,23 +717,23 @@
       },
       "src/third_party/tflite/src": {
         "url": "https://chromium.googlesource.com/external/github.com/tensorflow/tensorflow.git",
-        "rev": "9edd58f895c58c3db484a9e39ab2e953baca4bca",
-        "hash": "sha256-iDLShSiKMXf2bQoMS4BXEj6Z1lMMvSjcnKzBJqzEQ2I="
+        "rev": "35746aec160345c2de2f243cc774e678028d39d3",
+        "hash": "sha256-mVA9hlOPesgVf4bu6mCnQtWHjBSerFmRvJMaFpj2YdU="
       },
       "src/third_party/litert/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/LiteRT.git",
-        "rev": "4dac1538b76bc20bb7f2ba314bcc89dc57c0ee2b",
-        "hash": "sha256-BEjQKsj75hgC/UrtfPDk0H6b5DGjtUY7XOLx+nalOkU="
+        "rev": "2a91591eca78fdded805e6f2d924f484b6ac94a7",
+        "hash": "sha256-1BQyGwowjNT8O4IcRKUbrfcCWMzyPR90VhbDQNZmXag="
       },
       "src/third_party/vulkan-deps": {
         "url": "https://chromium.googlesource.com/vulkan-deps",
-        "rev": "f86e6c66b639c9a6b24640218931d30a9b0f1e3e",
-        "hash": "sha256-nYDjQcfX7q7YvAjphF3j0c6d4qOK8eZPBbFN7kyCq68="
+        "rev": "da42ef74dde0a6687ad63b4c387732f3d55ea974",
+        "hash": "sha256-ky9Z4M7BdN7/WngYGMR5kVPYJMLNEZujK3uNhNZlImM="
       },
       "src/third_party/glslang/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/glslang",
-        "rev": "2ff6f609379ce43c4291c732cf6a19dd2461a680",
-        "hash": "sha256-sctbgPFzMiIrsQ4f2NxesGd57U5IxU3cHUnUtGi9+Wk="
+        "rev": "79c91f375f7e278cf99d6925c2b8d3de83ef0f53",
+        "hash": "sha256-INZR+y/e4GWnszVuBd8j1hlvK2qchrIittqyRdAv2fI="
       },
       "src/third_party/spirv-cross/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
@@ -737,38 +742,38 @@
       },
       "src/third_party/spirv-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Headers",
-        "rev": "cb42dec3830d3ac67fa449ecdc0c0f73d5e74498",
-        "hash": "sha256-hZ2+H9M55rdvu/MZrrOsZCUXDWbLMDMHyUjDWz/1L7I="
+        "rev": "86f980c731e62ae4eaf383d320449d71687936bf",
+        "hash": "sha256-SDfi9eXdnlhhAbT6V4Q5BoM3nkrxkZbiBGmIqWy2Pes="
       },
       "src/third_party/spirv-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Tools",
-        "rev": "1d0401cd2b68ae34cda9ff625bedd1be4ed6214a",
-        "hash": "sha256-4kbPbbhTk5Ao6HBiCmEn7LBk1/3Yv2Hqp4HzNA1NbgY="
+        "rev": "911d1eaf87fd7763b2365d7e339816fa31ec3f4b",
+        "hash": "sha256-VzxenrzCYwWKKPXOCajAXbRLXzdbUsNyv/1t75HXaDo="
       },
       "src/third_party/vulkan-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Headers",
-        "rev": "3c65a01745e4a1134d32b9c2c456472212dba16d",
-        "hash": "sha256-KElTEUIu/bhaJOQ77dd7Oyf6VY2td3B8Z6Xs6WJjb94="
+        "rev": "c46850864f4661461b0f6cb9922c058ffea4915e",
+        "hash": "sha256-KyHdumYx8qIgQFcr+l4L9ayKpk1/6KBa3f7OyluqKbc="
       },
       "src/third_party/vulkan-loader/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Loader",
-        "rev": "3270cf8a1349306f0ddee1b500ee2b0d552e1c82",
-        "hash": "sha256-y269aTRmogCIE3NR09HeVApuQdOSuQ4G/NuNhHcKbr8="
+        "rev": "6b45d76280a9525740c38c1796060eadb9267488",
+        "hash": "sha256-tglGZ+3C070wZ+z6W+kYC01KWw5ng9xbVqolNYFmUGo="
       },
       "src/third_party/vulkan-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Tools",
-        "rev": "69ca4d4b6590ab32e7a398725bfc90f81e6338e6",
-        "hash": "sha256-3bbejjXeao9UeqTeZVWYSuN2iJF2LOohSfk36JXKuqY="
+        "rev": "a967170a2b8a1ded4dbdf82d533caaec89184efe",
+        "hash": "sha256-6xhtT5jfmvk92QKC2W1wQEiy/sE+Nm+EdTv6eS2RNKA="
       },
       "src/third_party/vulkan-utility-libraries/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Utility-Libraries",
-        "rev": "666fdaa0f87b9d49ae576473227b4b4cf428ba7e",
-        "hash": "sha256-1Ov/gLfivOcYVuS7WEFzebRsFpERgBhJl0hgstR0l/k="
+        "rev": "90738f6edfa19561a978fc5f97543ba37075ba9d",
+        "hash": "sha256-tUhLC0RcCUqNsoQ53zwfjR3mzd8/rSASzWQX463+EqY="
       },
       "src/third_party/vulkan-validation-layers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-ValidationLayers",
-        "rev": "b0688753f1fc04a382ef0fd8c46ecb5a7c91486c",
-        "hash": "sha256-eG+btKij7W9+o4fBO1SvVwYq8STHfNh9LFdbmHziv2Q="
+        "rev": "5b41089a2b3f2ccf5112279034154c3a4e89bf4c",
+        "hash": "sha256-DBiUwIIg5RkCtd0WEKRYnOFNRdb8PnW2CAGCZX5VvnU="
       },
       "src/third_party/vulkan_memory_allocator": {
         "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator.git",
@@ -797,8 +802,8 @@
       },
       "src/third_party/webdriver/pylib": {
         "url": "https://chromium.googlesource.com/external/github.com/SeleniumHQ/selenium/py.git",
-        "rev": "1e954903022e9386b9acf452c24f4458dd4c4fc1",
-        "hash": "sha256-k5qx4xyO83jPtHaMh6aMigMJ3hsytFdFQOcZLmwPEYo="
+        "rev": "6845a0329408f149fafdbe901f480e2bd47be3fb",
+        "hash": "sha256-9sPRx4Y3rj/FTyDP4QvRs2q7fbgJ/YfnCstj++izecA="
       },
       "src/third_party/webgl/src": {
         "url": "https://chromium.googlesource.com/external/khronosgroup/webgl.git",
@@ -807,13 +812,13 @@
       },
       "src/third_party/webgpu-cts/src": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts.git",
-        "rev": "a5e5d7440fa036b74ea13c3c5cb6b618a3c884e9",
-        "hash": "sha256-+v0syXRVf0r95640qen3S9YlhJkCLR+Imxe149hiNLE="
+        "rev": "cc11994e92512d0a3715e9d28876ec48accb971a",
+        "hash": "sha256-+ikxnPBYDEBITYPaybQCowre+eDVKxrQnbImjUTCqWo="
       },
       "src/third_party/webpagereplay": {
         "url": "https://chromium.googlesource.com/webpagereplay.git",
-        "rev": "219ee9a2bb0d0d1440832a0e1d44716833da1ff3",
-        "hash": "sha256-FfLmfG7nUPmiczWYgyu63n7vOuFOi4OjMT9w9igyWFw="
+        "rev": "6a31bb0937dccd01bedae8bd6cdeb8c113937cfb",
+        "hash": "sha256-+thmPEFOo42jdNxezA0AKdQYffqQ0BgHtXTe36fX1qE="
       },
       "src/third_party/webpagereplay/third_party/clang-format/script": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git",
@@ -822,8 +827,8 @@
       },
       "src/third_party/webrtc": {
         "url": "https://webrtc.googlesource.com/src.git",
-        "rev": "19576e37870bfe5a0a910a32f98ff411f722f43a",
-        "hash": "sha256-Pp3s7YVf7FUVEjjEcIwjnAAS3R5G8Id7uhLDGOqest8="
+        "rev": "95554e4a0c5c343fdc989387d9d0ce18e2a2294b",
+        "hash": "sha256-ocpn9O3GJdlU+KdQ7RMqO8UCGnsYwh25wiuflql8/yM="
       },
       "src/third_party/wuffs/src": {
         "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
@@ -837,8 +842,8 @@
       },
       "src/third_party/xnnpack/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/XNNPACK.git",
-        "rev": "b6d54fe94520ee6e1181ca1b402f71dbb5d50efa",
-        "hash": "sha256-Xh/g0k4XcxH8F32n+AcACS0eXhmeEc3oMSuxqjx2+7w="
+        "rev": "5d067b8f52342ba192ad9f67ebab9e77c1d046bc",
+        "hash": "sha256-C5yC8891L5OGyp3eWYPDmJxR8Q5cqJT16Fs1LZPvy9c="
       },
       "src/third_party/libei/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/libinput/libei.git",
@@ -852,13 +857,13 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "c9b3cfcab30ace06c21f9b48a0f0a34805e81e9d",
-        "hash": "sha256-3HhlZ6uCSq8T5a6N6TC7VkMBY3xkFoQUZbqpUUE4nro="
+        "rev": "440c1c463e2e528c309af5067952e7b11631507f",
+        "hash": "sha256-xJagwd/+02xASd1iam69ltdEPEUOwGODfKdkm94D/EQ="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
-        "rev": "865684c4f7092e4ab05adcd3fcf068672ff28d27",
-        "hash": "sha256-cZ6Jwjy+nwrU4qE+D85jq01mxPNuvbszjIU2Pd4LktI="
+        "rev": "868618a8d1327ea3f6ab037b947e51f93b889ce1",
+        "hash": "sha256-6NCYjk9Ji3xQmNqrRxiuYBa0AE9k7f2EHKpBRhV6jKc="
       }
     }
   },
