From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chromium,chromedriver: 157.0.8103.78 -> 158.0.8127.36
Date: Tue, 17 Nov 2026 20:18:02 +0000
Message-ID: <589630.patch.5356311f878b@nixpkgs.nixlore.dev>
In-Reply-To: <589630@nixpkgs.nixlore.dev>
References: <589630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589630/commits/5356311f878b7192989d0eb276bc06d5f63674dc
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01699533288.html

This update includes 204 security fixes.
---
 .../networking/browsers/chromium/common.nix   |  66 ++--
 .../networking/browsers/chromium/info.json    | 320 +++++++++---------
 2 files changed, 200 insertions(+), 186 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 6c2e8d5edc99..0caa4514e0a0 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -232,6 +232,12 @@ let
         hash = "sha256-rfqmDsqdABuUIDHOu+pLjExbWMbhdvB5U82oxvCTBHA=";
         cargoHash = "sha256-oTuGEb0NK+pC9X6kwt6C6qFW6sIWp6j+m5ySv3VXgVA=";
       };
+      "158" = {
+        version = "0-unstable-2026-10-15";
+        rev = "d757594f6f7ac27c0cf9c8ea63d9136f8e1f77ae";
+        hash = "sha256-0I3zO0Kit6Cu2AuEXJ7Gr1wa5tVlvS+b8kw3NUBfvns=";
+        cargoHash = "sha256-yp57PHbCMy4YDXfsqdt9ZPSL5ZDYylM2DQxQYJng7fA=";
+      };
     }
     .${lib.versions.major upstream-info.version};
 
@@ -257,7 +263,7 @@ let
           hash = "sha256-+JMYo6ujPF4lQNUUAXwV6D2A4Ss39y8fh+V9lv8BZ2I=";
         })
       ]
-      ++ [
+      ++ lib.optionals (!chromiumVersionAtLeast "158") [
         (fetchpatch {
           name = "fix-rust-1.99-compat.patch";
           # https://github.com/google/crubit/pull/2204
@@ -319,28 +325,15 @@ let
 
   # esbuild binary needs to match the version in the vendored node_modules:
   # https://chromium.googlesource.com/devtools/devtools-frontend/+/66df492aaa0129d090937e933dd44c5389ab24d2/package.json#57
-  _esbuild =
-    {
-      "156" = {
-        version = "0.28.2";
-        hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
-      };
-      "157" = {
-        version = "0.28.2";
-        hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
-      };
-    }
-    .${lib.versions.major upstream-info.version};
-
   esbuild = buildGoModule (finalAttrs: {
     pname = "esbuild";
-    inherit (_esbuild) version;
+    version = "0.28.2";
 
     src = fetchFromGitHub {
       owner = "evanw";
       repo = "esbuild";
       tag = "v${finalAttrs.version}";
-      inherit (_esbuild) hash;
+      hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
     };
 
     vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
@@ -421,14 +414,28 @@ let
     ) chromiumDeps
   );
 
-  bidi = fetchzip {
-    # https://chromium.googlesource.com/chromium/src/+/157.0.8103.38/third_party/chromium-bidi/DEPS#64
-    # FIXME: We cannot use fetchNpmDeps here because the package-lock.json uses airlock-proxy.uplink.goog:999 a bunch of times
-    # EDIT: We could probably use the same string replace we use for fetchNpmDeps in third_party/node
-    url = "https://commondatastorage.googleapis.com/chromium-nodejs/chromium-bidi/7da310bf46956828c164237a912a201d21f51220dfbe60df454188dbad75889c";
+  npmDeps_chromium-bidi =
+    (fetchNpmDeps {
+      src = chromiumDeps."src";
+      sourceRoot = "${chromiumDeps."src".name}/third_party/chromium-bidi";
+      hash = "sha256-VSIoits97mKHHhLRxh7zVLn8p3ZN9LGL8jRQsKmCyEE=";
+    }).overrideAttrs
+      (_: {
+        # TODO: npmRegistryOverridesString does not appear to work for airlock-proxy.uplink.goog:999
+        postPatch = ''
+          substituteInPlace package-lock.json \
+            --replace-fail "http://airlock-proxy.uplink.goog:999/npm/artifact-foundry-prod/ah-3p-staging-npm/" "https://registry.npmjs.org/"
+        '';
+      });
+
+  # FIXME: We can't use fetchNpmDeps for third_party/devtools-frontend because of:
+  # "warning: 755 out of 759 packages (99.5%) are missing 'resolved' URLs and will not be cached."
+  npmDeps_devtools-frontend = fetchzip {
+    # https://chromium.googlesource.com/devtools/devtools-frontend/+/047c90eca37c7170d826d72245d5df9281989cf3/DEPS#273
+    url = "https://commondatastorage.googleapis.com/chromium-nodejs/devtools-frontend/c67f72622077f8d20a0d641e63f95772120577b846ace3e3d434db9f13188350";
     extension = "tar.gz";
     stripRoot = false;
-    hash = "sha256-1g+AkeY+7SbP6ex0/dSVsg+ZE2K7G2m+ZiDVDM84ylg=";
+    hash = "sha256-mNnTa+1IcJzCDV7rrpgQ2XabvcO6b/ltr8o09UXeZhY=";
   };
 
   base = rec {
@@ -803,7 +810,7 @@ let
       # clang++: error: unknown argument: '-fsanitize-ignore-for-ubsan-feature=unreachable'
       ./patches/chromium-155-llvm-22.patch
     ]
-    ++ lib.optionals (chromiumVersionAtLeast "149" && stdenv.hostPlatform.isAarch64) [
+    ++ lib.optionals (versionRange "149" "158" && stdenv.hostPlatform.isAarch64) [
       # [43731/56364] CXX obj/media/gpu/sandbox/sandbox/hardware_video_decoding_sandbox_hook_linux.o
       # FAILED: [code=1] obj/media/gpu/sandbox/sandbox/hardware_video_decoding_sandbox_hook_linux.o
       # clang++ -MD -MF obj/media/gpu/sandbox/sandbox/hardware_video_decoding_sandbox_hook_linux.o.d [...]
@@ -1093,14 +1100,18 @@ let
 
         ${lib.getExe buildPackages.rustc} -V > third_party/rust-toolchain/VERSION
       ''
-      + lib.optionalString (packageName == "chromedriver") ''
-        cp -r ${bidi} third_party/chromium-bidi/node_modules
-        patchShebangs third_party/chromium-bidi/node_modules
+      + lib.optionalString (chromiumVersionAtLeast "158") ''
+        cp -r ${npmDeps_devtools-frontend} third_party/devtools-frontend/src/node_modules
+        patchShebangs third_party/devtools-frontend/src/node_modules
       ''
       + lib.optionalString (!isElectron && chromiumVersionAtLeast "157") ''
         substituteInPlace third_party/node/package-lock.json \
           --replace-fail "http://airlock-proxy.uplink.goog:999/npm/artifact-foundry-prod/ah-3p-staging-npm/" "https://registry.npmjs.org/"
       ''
+      + lib.optionalString (packageName == "chromedriver") ''
+        substituteInPlace third_party/chromium-bidi/package-lock.json \
+          --replace-fail "http://airlock-proxy.uplink.goog:999/npm/artifact-foundry-prod/ah-3p-staging-npm/" "https://registry.npmjs.org/"
+      ''
       +
         lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform && stdenv.hostPlatform.isAarch64)
           ''
@@ -1280,6 +1291,9 @@ let
       + lib.optionalString (chromiumVersionAtLeast "148") ''
         rm -r third_party/node/node_modules/@types/estree
       ''
+      + lib.optionalString (packageName == "chromedriver") ''
+        npmRoot=third_party/chromium-bidi npmDeps=${npmDeps_chromium-bidi} npmConfigHook
+      ''
       + lib.optionalString (chromiumVersionAtLeast "154") ''
         ${lib.getExe gnrt} gen --for-std "third_party/rust-toolchain/lib/rustlib/src/rust"
       '';
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 28650617ffc0..acba4394280c 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,29 +1,29 @@
 {
   "chromium": {
-    "version": "157.0.8103.78",
+    "version": "158.0.8127.36",
     "chromedriver": {
-      "version": "157.0.8103.79",
-      "hash_darwin": "sha256-AOuwIGEEND68CYOCf4Uds0WcQLR+ig6pE2AfVPAHjOk=",
-      "hash_darwin_aarch64": "sha256-8ZhiNCbr1ld4zlx4p8UbgVmdWjcbsTRM7WzT4A1pI24="
+      "version": "158.0.8127.37",
+      "hash_darwin": "sha256-LjPhWtPiTpgC0IuPmSN1a5/WHK3uq6LYEWbGPMwd7o8=",
+      "hash_darwin_aarch64": "sha256-14640NEdB2Sngs5e9/fyap8WH+z+O2EFfMeuFpU9bhs="
     },
     "deps": {
       "depot_tools": {
-        "rev": "96b9c092c0cdaa9f1ec87b0af777ec85977dee91",
-        "hash": "sha256-XcnkXK9hxAdHISWT1h37Z+kUG0tnCuOoy7t6B02iU5g="
+        "rev": "b86fc981b72ab966f8260f73b4eca600b3b12677",
+        "hash": "sha256-RzxwX2jidFvACt8j0lnmaD1V/nIqoHraw3c0sSShPRs="
       },
       "gn": {
-        "version": "0-unstable-2026-10-08",
-        "rev": "0035961837fbcfe875d855744b3eda4fd2eefb43",
-        "hash": "sha256-NOgASZ0XgcDCKozZ2Qdt7/D4c91t3KxZbjACT8zR/OA="
+        "version": "0-unstable-2026-10-23",
+        "rev": "938087829fcbcc8fd87835ee301dd522c7637685",
+        "hash": "sha256-KF8o+xqqQOeATs30Ln6+FXS800IQcGawP3XCXy7xfw8="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "4b3d0dabb8250b6f152d2d85d79e7706e309d087",
-        "hash": "sha256-0l66XnQI3EG3nwZYPjoYxUfOjCtYQwFj6UZKg9GOtqw=",
-        "recompress": true
+        "rev": "14d6f648e8cd7ad750a4044200ce94d3321be260",
+        "hash": "sha256-b9NAaYO2KCx0OLOYsDEW2v83+axrq+mco5Bg/k5/ROg=",
+        "postFetch": "find $out/third_party/blink/{manual_tests,perf_tests,tools,web_tests} $out/{chrome,chrome/updater,media,components,content}/test/data $out/third_party/sqlite/fuzz $out/tools/perf/testdata -type f ! -regex '.*\\.\\(gn\\|gni\\|grd\\|grdp\\|pydeps\\)$' -delete"
       },
       "src/third_party/clang-format/script": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git",
@@ -32,28 +32,28 @@
       },
       "src/third_party/compiler-rt/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt.git",
-        "rev": "745ff42c0ef36daa46b309fb0de9b85bea856f54",
-        "hash": "sha256-hjr+pLO5BEgkJXcCqld8Mz2zUo4j7a5HoGVOCifru/Y="
+        "rev": "b8403c8cb61be59a519c3cf63217190c414bdf07",
+        "hash": "sha256-1/vHbrhvo/WhQDfmvQjqZ3UjaNjjJN8288wThilgACY="
       },
       "src/third_party/libc++/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git",
-        "rev": "97b436da4c33663581d394f4ee0a5977fc38c2f4",
-        "hash": "sha256-HMvG9asIDID5KHhQdScfVYx/7iU9+5o1BjOXf0Ev7JY="
+        "rev": "9ba7713d3a0f1e179904c984bb626748b15e57d6",
+        "hash": "sha256-7AmayBfUB8v6DhBSsh36Mvbli8rf1EWqaOQKxo2rGGw="
       },
       "src/third_party/libc++abi/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git",
-        "rev": "0e691bb69ac90450d8d53bc8ee5968c62f9c15a7",
-        "hash": "sha256-fFTGBlhE1xQcgoxIfroTmKrhj3BneiLt8vsPr1JlE9g="
+        "rev": "440f88852530ac197479edb1463dda1916692cce",
+        "hash": "sha256-njnKWqhMUSdANq+AE2evZhI/gSTj1c0kzqbKc5eCPJg="
       },
       "src/third_party/libunwind/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git",
-        "rev": "9c0490ec858b3201b9aedbe219b530b95dc0be7e",
-        "hash": "sha256-JDPGyhiEPgM3C0OPd45y27Xoaz8fS5lnzyOgkw3uzhc="
+        "rev": "9e44ea2ff4f53a60c2a3d2b6f511d7bab9ab12f0",
+        "hash": "sha256-+Dz1lx1OjW4ZKCokqNKGZpafusYH3ZmR1DTM6ToRWdc="
       },
       "src/third_party/llvm-libc/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git",
-        "rev": "97e60a1e7f7180965cc84e22ddde9f1d4ffd640f",
-        "hash": "sha256-zv8hCCISx2AiKeyLwZ8MGAM4LnBOAGYHH4jqCR9y94s="
+        "rev": "567c143bea85f11d15702a120561a8e51f46f02c",
+        "hash": "sha256-02A4c5JDvbHS6S3aX8vFN5yKZbTD8E0uX4+W+oFLepc="
       },
       "src/chrome/test/data/perf/canvas_bench": {
         "url": "https://chromium.googlesource.com/chromium/canvas_bench.git",
@@ -72,8 +72,8 @@
       },
       "src/docs/website": {
         "url": "https://chromium.googlesource.com/website.git",
-        "rev": "f1913ba8be7e2f05851aa2f3624ad055c13243cf",
-        "hash": "sha256-PiOf4LriUclfCy/rjfJJoRlLrO5+BPTk4YH++kEBFlU="
+        "rev": "47ee94275c3b0ad9a38c6724bd11eefba4b616ba",
+        "hash": "sha256-aRKNV9hlyh7HPEvd4z5sK/7f+7mmuvTMdVmDCgcMqls="
       },
       "src/media/cdm/api": {
         "url": "https://chromium.googlesource.com/chromium/cdm.git",
@@ -82,8 +82,8 @@
       },
       "src/net/third_party/quiche/src": {
         "url": "https://quiche.googlesource.com/quiche.git",
-        "rev": "541aa2a7889b7ea7651e41afc58211f2a256850a",
-        "hash": "sha256-BtznrgJTTaxLqhzjmYrWv0q3UhzRE2Cm3JuwgLMvThE="
+        "rev": "132bfd90ea370faeacee616c70d10210bb12ba66",
+        "hash": "sha256-eeerNX4mS4UIHKAXm7mmvv+CXsyEp6Df8o9sAjs5d7E="
       },
       "src/testing/libfuzzer/fuzzers/wasm_corpus": {
         "url": "https://chromium.googlesource.com/v8/fuzzer_wasm_corpus.git",
@@ -92,13 +92,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "c56e2a4a9b8cb0040920c995a268be559ba53f1c",
-        "hash": "sha256-Iyi1vrnlIO0ESqo5Gqj8B5Wd9ma6bACJGxEudd8FS/M="
-      },
-      "src/third_party/angle/third_party/glmark2/src": {
-        "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
-        "rev": "6edcf02205fd1e8979dc3f3964257a81959b80c8",
-        "hash": "sha256-VebUALLFKwEa4+oE+jF8mBSzhJd6aflphPmcK1Em8bw="
+        "rev": "1f6526a566c27c7c33aa73a78517450a4a2a1714",
+        "hash": "sha256-weJiQqT6C1dSEu5zO7OEY17MKgadt5q8eAE6vm3DrP0="
       },
       "src/third_party/angle/third_party/rapidjson/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Tencent/rapidjson",
@@ -107,8 +102,8 @@
       },
       "src/third_party/angle/third_party/VK-GL-CTS/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/VK-GL-CTS",
-        "rev": "c28b3629309398dc2641c8d4d40079a952160cba",
-        "hash": "sha256-letq9Q2Ca4JnnkQzrA8sAjen7Aotq/sFlEvdQVHflHE="
+        "rev": "83573e36d58c26af63c5de1dcd03a907f4e79f2c",
+        "hash": "sha256-263TVUMP4q9OlfiMZ2jWIeKTxWLr6uFEjHD8IzbrtbA="
       },
       "src/third_party/anonymous_tokens/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/anonymous-tokens.git",
@@ -127,13 +122,13 @@
       },
       "src/third_party/dav1d/libdav1d": {
         "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git",
-        "rev": "99f3354ed0b9b4bf3c7c9347318dbcc522c94af5",
-        "hash": "sha256-avb/o0BmRfx9PFg4UMfH6psnamwwU0qW7gVi2rCjvPQ="
+        "rev": "9433da2daa61bf7029a52b84bafa5daf59cdcc9d",
+        "hash": "sha256-2TBK+RRM4rDaJpDzYDXfZSQEJzNJjmng58bIFf+bxCc="
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "106245fa2b9e1cf8b59b1bb8e010af3c7ca8b600",
-        "hash": "sha256-bnbT0To2pydfN1I/A0iWLhGZ5E5Gfwhl+RZbFbxsZ5s="
+        "rev": "6e24542436a3ef58d4a1110f01712da9afbff3e3",
+        "hash": "sha256-LSg+pyO0uIxzA1zpBgSE1/vs43zUhWbk30rpxNMIwQU="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -142,8 +137,8 @@
       },
       "src/third_party/dawn/third_party/directx-shader-compiler/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler",
-        "rev": "9757d44faa47de7e8d1bb731c30551ec608624f9",
-        "hash": "sha256-KZE9Kl5hDRPOwj6wW14EDx4wPcJy12w3l+s/7I2PhfY="
+        "rev": "1527671533a955c40a7e43a68f767fde734c4cb5",
+        "hash": "sha256-/7SoEOg7fHRzE4SZQhwXjY+EhSAiO/zFevPHvzI4+n0="
       },
       "src/third_party/dawn/third_party/directx-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectX-Headers",
@@ -157,8 +152,8 @@
       },
       "src/third_party/dawn/third_party/EGL-Registry/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/EGL-Registry",
-        "rev": "db3425b8246136faccb5e2782b5694960bd6edf1",
-        "hash": "sha256-P9whusrQkDWZpwaBnroDimsxORkwNJMFrfZcwvxMbvE="
+        "rev": "e964211ff5f7c2bcada786954a16d5b813379395",
+        "hash": "sha256-nbpfp2gMjhVwNmDvhyuIkkWmQFxseK8soKzvveuPm54="
       },
       "src/third_party/dawn/third_party/webgpu-cts": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts",
@@ -187,23 +182,23 @@
       },
       "src/third_party/google_benchmark/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/benchmark.git",
-        "rev": "8abf1e701fbd88c8170f48fe0558247e2e5f8e7d",
-        "hash": "sha256-M8QkA8+bckoRjlcVneYXNetmPEWEvmWy/mca5JA40Ho="
+        "rev": "a6b4a9f00b36c19af9997d68a1cf6e0b5b3d032c",
+        "hash": "sha256-yJzrkJxJUtCXmBJK474mu4MHJTT6ZnNnBRNwuCkRHEo="
       },
       "src/third_party/libpfm4/src": {
         "url": "https://chromium.googlesource.com/external/git.code.sf.net/p/perfmon2/libpfm4.git",
-        "rev": "995ad37079531b7c3a98cbd164b7619f3b0adc0d",
-        "hash": "sha256-FawvArPkDJHFt1TVXdYgiepNOBjJvRAiOgigRfOp59M="
+        "rev": "186a658c3e1e49b0ee3da414a7db8ba971a00cb5",
+        "hash": "sha256-6Kqn2McnHMwELGVD0VZ6BIGRKhXYZlOYS2ORCeDyP5g="
       },
       "src/third_party/boringssl/src": {
         "url": "https://boringssl.googlesource.com/boringssl.git",
-        "rev": "5b83e5d1abf0ae0033ae52ab579d906b67633b2c",
-        "hash": "sha256-TPwlW/v5Vx6h0pSddm3fhf4Fs714w/8zqqYV45aK1tA="
+        "rev": "ea9f3a34c3977144c45d272be81842fd891a0bdb",
+        "hash": "sha256-8AgpWzLrKA1kFT/2g6dCyzdOwdbwJ9JWtYf7b+cf6Ck="
       },
       "src/third_party/breakpad/breakpad": {
         "url": "https://chromium.googlesource.com/breakpad/breakpad.git",
-        "rev": "6598c9c33fc02da7805401f3b0f1a733e6a24071",
-        "hash": "sha256-tS/maYabuAo7l2smTcsCmrIGMg0vcslJl0weLaOA9gM="
+        "rev": "94c818ea27482d8a8d32b0c8de50cbca0270db9a",
+        "hash": "sha256-8KOAa7N0ROsZ4gtqih/mgTq6suGJPxvmW57kWWyLX+0="
       },
       "src/third_party/cast_core/public/src": {
         "url": "https://chromium.googlesource.com/cast_core/public",
@@ -212,8 +207,8 @@
       },
       "src/third_party/catapult": {
         "url": "https://chromium.googlesource.com/catapult.git",
-        "rev": "3d4673f57764ba5f999699abf34a52a3584e8b6c",
-        "hash": "sha256-sJaAZNcvxTuYocLmOPiswhrHcEspOX+NpiUT35GGyrQ="
+        "rev": "4a6f0659c26fc478756e83f0d007b91ca5f6d36f",
+        "hash": "sha256-+j6yssHKMRr0pNla/t+bRPVyqQ9AujQFc9TSUzP2Bk8="
       },
       "src/third_party/ced/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git",
@@ -247,28 +242,28 @@
       },
       "src/third_party/cros_system_api": {
         "url": "https://chromium.googlesource.com/chromiumos/platform2/system_api.git",
-        "rev": "c21834b66e85db8f93d7da9b9173bb640f9a6e51",
-        "hash": "sha256-YqFppy+xVByVfSr4ZOF9QVsfq/6+UkJXsKQRO6TGn+U="
+        "rev": "003766e04c2518357425077e1e1d0ef8e12bf306",
+        "hash": "sha256-n97nx3eMEs+tNY0INhYXi/7JCgQVJBfi9f788qHwVLs="
       },
       "src/third_party/crossbench": {
         "url": "https://chromium.googlesource.com/crossbench.git",
-        "rev": "87113d767a7d9d4f1fbdaccfd877ee36d3f4b2c7",
-        "hash": "sha256-Vq87IFr4bnDzY/hFEKbgbRWvqDkwzo93aaApu43z1uo="
+        "rev": "4e3359f5fdee4d0abaf5425096812e8be613e505",
+        "hash": "sha256-IMkchhPRBwULvEVTNf45/lEGIWoXJh9D4BHUcFEueHY="
       },
       "src/third_party/crossbench-web-tests": {
         "url": "https://chromium.googlesource.com/chromium/web-tests.git",
-        "rev": "ca67d07edc2937541c38bb57e680f3787c446d0d",
-        "hash": "sha256-tsQ/SsBiuRXKgHVCJyzFpERBszhPU9/JGXdnPYhPloE="
+        "rev": "e0202531507cbca798946c6f0daa869fb3e2c9cc",
+        "hash": "sha256-gQGZZ/F1HLgv1OSJaxpVGulWMl6IzYvyrodEzXKLB84="
       },
       "src/third_party/depot_tools": {
         "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git",
-        "rev": "96b9c092c0cdaa9f1ec87b0af777ec85977dee91",
-        "hash": "sha256-XcnkXK9hxAdHISWT1h37Z+kUG0tnCuOoy7t6B02iU5g="
+        "rev": "b86fc981b72ab966f8260f73b4eca600b3b12677",
+        "hash": "sha256-RzxwX2jidFvACt8j0lnmaD1V/nIqoHraw3c0sSShPRs="
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "6f9a57d502c857e2412a57fe03c96286d7877479",
-        "hash": "sha256-gnsmkYdulq9+RQsM9G8FsXn7nlAcnQ9X/1u9yEdoTSQ="
+        "rev": "047c90eca37c7170d826d72245d5df9281989cf3",
+        "hash": "sha256-8WtHA2ClpxuYmZ207cn3/DGEkjr2/iLml7pOhA51fwQ="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -287,8 +282,8 @@
       },
       "src/third_party/eigen3/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.com/libeigen/eigen.git",
-        "rev": "80778f586abc56b544e92e5423e71991007c197f",
-        "hash": "sha256-uYPx5Hw1Z6Ug2K+dw3dvRA4bGzxxTJnAy7TS2bpXpM8="
+        "rev": "7177d997a36148ac1cecb26e3cda8fa0ef35711e",
+        "hash": "sha256-2TaKt/LHZYjANQxi4/85k+aKf1z5O1oC6X3+pbgbzIg="
       },
       "src/third_party/farmhash/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/farmhash.git",
@@ -307,8 +302,8 @@
       },
       "src/third_party/ffmpeg": {
         "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git",
-        "rev": "5c85ff666b3434d9323b83437f910ad8431ab7c9",
-        "hash": "sha256-4FUmHoSWjpWWzz883OqAaUQ9CuCoXi3NR6MKOoFRyjE="
+        "rev": "42a2a7a2b2ceb0b1554af1e99a8cdaae189404bb",
+        "hash": "sha256-B6gs5OsRwXwpyP/w2X049+2PazCMB/JjwWEP145wy4U="
       },
       "src/third_party/flac": {
         "url": "https://chromium.googlesource.com/chromium/deps/flac.git",
@@ -337,8 +332,8 @@
       },
       "src/third_party/freetype/src": {
         "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
-        "rev": "37515cf56ba3349656049edbed89ffc6f6466f2d",
-        "hash": "sha256-Mcmb67mYYs6c8yQv39iIq5gxUGBZmWQXkMGSOw6jt14="
+        "rev": "a5877f48fff8dd6cf8d53c505ce055499376aee2",
+        "hash": "sha256-OJu/XNsXTZF4sFgGh2E7JvOl3sA1oMwW378rFyRkF3k="
       },
       "src/third_party/fxdiv/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FXdiv.git",
@@ -362,8 +357,8 @@
       },
       "src/third_party/oak/src": {
         "url": "https://chromium.googlesource.com/external/github.com/project-oak/oak.git",
-        "rev": "3ec9bd888b4bcfbe5dea1def3c642911e71e1c96",
-        "hash": "sha256-Kj5H9+85KQvouPGWGiUwj+7FaCtbcszzv/7hc2+FpE8="
+        "rev": "8288b8006066499d95c370498da9bb04348914f3",
+        "hash": "sha256-vB4W/0j4nDM0ra7wjcd3PGa5AT/eKreWw4myCOi/v7Q="
       },
       "src/third_party/ots/src": {
         "url": "https://chromium.googlesource.com/external/github.com/khaledhosny/ots.git",
@@ -372,18 +367,18 @@
       },
       "src/third_party/libgav1/src": {
         "url": "https://chromium.googlesource.com/codecs/libgav1.git",
-        "rev": "085032331f60c10055d32ab52932bd7bd77e6f53",
-        "hash": "sha256-j8jg/QXZSyDg/sleQMtkwrorz9o+xOrtdO4qMcHsEU4="
+        "rev": "c3c824dcc1b907eed484f88ca7af21c743d27494",
+        "hash": "sha256-jm7cvHavU/j6EYDDI9Cfli8yP9ZT6p/BCVqnmbCwl5g="
       },
       "src/third_party/googletest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/googletest.git",
-        "rev": "4fe3307fb2d9f86d19777c7eb0e4809e9694dde7",
-        "hash": "sha256-gJhv3DQQSP5BQ6GmDobq42/Gkx4AbOg/ZS80bM0WpEw="
+        "rev": "0b656495436f57212be8700794a3d5fb14000c5f",
+        "hash": "sha256-tApQZuyf9OBIeLirYc/woWq61jHSRjRxp9Eo971miHw="
       },
       "src/third_party/hunspell_dictionaries": {
         "url": "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries.git",
-        "rev": "cee14e319bb7603a1157bb4d1e216be64ee82b77",
-        "hash": "sha256-9ySOaTS70biP/2tnlby6+L755TRuPIM4lL64aE2E/l4="
+        "rev": "eb106bd524eea61487644fffeec0d229fa41791a",
+        "hash": "sha256-wrO6UES61TCogLKtGo7cGFi8aXByL16Mng7TpoD0n5A="
       },
       "src/third_party/icu": {
         "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
@@ -397,8 +392,8 @@
       },
       "src/third_party/jsoncpp/source": {
         "url": "https://chromium.googlesource.com/external/github.com/open-source-parsers/jsoncpp.git",
-        "rev": "3347a4b86bb914cb565f0cbda19c06e109513300",
-        "hash": "sha256-AiN3vRkyPjf5AVloZV1klnduRVUHvc7QDdOGn9Uo3nE="
+        "rev": "93acc7b155048f1a66c43235cc205519f1e7a6ea",
+        "hash": "sha256-+hIMMLJyxQ8ImZDTkYzTVgZsGTLTcGnJB0p7714es9U="
       },
       "src/third_party/leveldatabase/src": {
         "url": "https://chromium.googlesource.com/external/leveldb.git",
@@ -412,8 +407,8 @@
       },
       "src/third_party/fuzztest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git",
-        "rev": "a8861f3aa71443dabaf42dc9cba78b3982524a51",
-        "hash": "sha256-t002FjWujqPyUTL9yUlpY8oXpgrigV7IyV4HLKgA6Fc="
+        "rev": "a2d3cb097f07a91dd26768db7d9f0898cd42b0f0",
+        "hash": "sha256-bBmM1M0ZjTsv70CI2Wnht5H50p3gxCF9Y9RIUrjaxN8="
       },
       "src/third_party/domato/src": {
         "url": "https://chromium.googlesource.com/external/github.com/googleprojectzero/domato.git",
@@ -427,13 +422,13 @@
       },
       "src/third_party/libaom/source/libaom": {
         "url": "https://aomedia.googlesource.com/aom.git",
-        "rev": "5d3d740dde020e56edf33b686ff3a7848342319e",
-        "hash": "sha256-m3dp9A9UQ0Vs0Wa3eY5ehrUUvV5f79YdRICyS+9YSRk="
+        "rev": "8f126544519961bb3d5afe83455f4caf5d312d05",
+        "hash": "sha256-kaSrSDo26PllnhrYdXE5V8PgamUhrzCcm1MLrBY55Zw="
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
-        "rev": "70426ba092e1136198239469c9273d1597052b25",
-        "hash": "sha256-vuvHyfZR8XZutChGpMTHG0t66rrekz+22BIVciRUp5k="
+        "rev": "40732a9090353e3dae550b77d799a0ce5c7a3c29",
+        "hash": "sha256-/fohpPh7FyNotPO6y6kVA6OIRnB/QRojoDlApAqbPBI="
       },
       "src/third_party/nearby/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/nearby-connections.git",
@@ -442,8 +437,8 @@
       },
       "src/third_party/securemessage/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/securemessage.git",
-        "rev": "fa07beb12babc3b25e0c5b1f38c16aa8cb6b8f84",
-        "hash": "sha256-GS4ccnuiqxMs/LVYAtvSlVAYFp4a5GoZsxcriTX3k78="
+        "rev": "69a02984d4563c6c21132ee882d1d3df1981f5a1",
+        "hash": "sha256-LAXyMmB6rdMtxa9SyiGRDXmszjzYO5ExoASeL3Z0Tbo="
       },
       "src/third_party/jetstream/main": {
         "url": "https://chromium.googlesource.com/external/github.com/WebKit/JetStream.git",
@@ -522,24 +517,19 @@
       },
       "src/third_party/libphonenumber/src": {
         "url": "https://chromium.googlesource.com/external/libphonenumber.git",
-        "rev": "33be5664343676b27761213d8f5500d682568ea7",
-        "hash": "sha256-csaJmPPp6QhXLgwHpJJOuyAJ9MWlV3JPQO/XhOiuoPE="
+        "rev": "1ae0d623301b302f828628dfc368c983e8d27141",
+        "hash": "sha256-HopgkJEc4DrPMAwyHXCtd/GKwPwrWQR3YvZaKwyeKls="
       },
       "src/third_party/libprotobuf-mutator/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/libprotobuf-mutator.git",
-        "rev": "4373c81cd7d50a65f7fbd8dc3779c0c3b1dc9d72",
-        "hash": "sha256-FGrDHr8ye/xG3Kw4256g946uquS6f7dFq0PBd5Vqx0Y="
+        "rev": "a0448e5055e4740774e00d496f016d9fcd572200",
+        "hash": "sha256-8vSgD7uci+DvyyuRh1bVV+3c5I12AtnQkkhUe3SSM5o="
       },
       "src/third_party/libsrtp": {
         "url": "https://chromium.googlesource.com/chromium/deps/libsrtp.git",
         "rev": "cd5d177bf1fde755ddb4c7f0d9ff7693f8b49e5e",
         "hash": "sha256-6tIbthIcUw58AgaNzvSenZPp/e5vHVTp5K2bpPF+Zg0="
       },
-      "src/third_party/libsync/src": {
-        "url": "https://chromium.googlesource.com/aosp/platform/system/core/libsync.git",
-        "rev": "074e053f159602aa7558cfb2ae2f3c67878d90e0",
-        "hash": "sha256-NteTlIr2728+W7/mRAVDS87h/8/ynrnAouRR9Ud72jM="
-      },
       "src/third_party/libva-fake-driver/src": {
         "url": "https://chromium.googlesource.com/chromiumos/platform/libva-fake-driver.git",
         "rev": "04f902b9ba9f8083b19d22e7b55591bbcaae31c0",
@@ -547,13 +537,13 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "d603b5421220b05fd37c5bb6439eb0398cc1f1fe",
-        "hash": "sha256-ijgDvjxgNSo/qHxADEA0zDgqyr7vnFBJOENkQOutgJY="
+        "rev": "fb1279dcc6db0cbfb0b6015d0ba7587759c5625a",
+        "hash": "sha256-FEBRqEHXy967w0OSYa34i/RquITSlS6d/oJQO6g8hpw="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
-        "rev": "6184f4484a826724b5293837134ab9492261b941",
-        "hash": "sha256-zXPuisCv2KkGQq23qTNhHeXpyCClUIeyjHra08DHJIw="
+        "rev": "a7c6662c68a90af18dd53dbb1f4262a346e9a547",
+        "hash": "sha256-VjYnVuOi3MZbO23WFmRM4LGIN0uD4v8VA7qiuxWNrf0="
       },
       "src/third_party/libwebp/src": {
         "url": "https://chromium.googlesource.com/webm/libwebp.git",
@@ -577,8 +567,8 @@
       },
       "src/third_party/material_color_utilities/src": {
         "url": "https://chromium.googlesource.com/external/github.com/material-foundation/material-color-utilities.git",
-        "rev": "5b3618b16fdc3825e21d5679bafd144662088ea1",
-        "hash": "sha256-8sjevvlXUXt/kID2WHxYCAuN3iNqsQNRFFXW5FSw98E="
+        "rev": "dd62982dfdefdfc9232ce8d76e122fb1c6d188ae",
+        "hash": "sha256-DcyjZIK0SxjYoR7kZdPDqmgJRHImje59CnpjXABeZGY="
       },
       "src/third_party/minigbm/src": {
         "url": "https://chromium.googlesource.com/chromiumos/platform/minigbm.git",
@@ -597,18 +587,23 @@
       },
       "src/third_party/neon_2_sse/src": {
         "url": "https://chromium.googlesource.com/external/github.com/intel/ARM_NEON_2_x86_SSE.git",
-        "rev": "183fc88bcb90dbfaefba33a292eae8a5ce94bd67",
-        "hash": "sha256-B81CNMxUdb4q2aHTmM7qBALIOawXS6SYBOIxtskKVuM="
+        "rev": "78784fefa872994ea9acbb7371d3003884815116",
+        "hash": "sha256-rFTd8jZb2VGv31p/Sv8vkdxMF3T+ooUDP1LoXbUf1vs="
       },
       "src/third_party/openh264/src": {
         "url": "https://chromium.googlesource.com/external/github.com/cisco/openh264",
-        "rev": "9547f96ea5c47f4d465d97b07264b997ecc4b4b6",
-        "hash": "sha256-9CB53AYsUIDmoZBHMnYpZ61RFS0Kh6Pd09EhOS+Q1+Y="
+        "rev": "1bca62311e447fd9c39fc93de2c4b96cd5ce971c",
+        "hash": "sha256-Elcd//UfC928mFXBwYN3L/+XegZ5aXoa/he/2Qw7YaQ="
+      },
+      "src/third_party/openh264rs/src": {
+        "url": "https://chromium.googlesource.com/chromium/third_party/openh264rs.git",
+        "rev": "8893d61aeb20b7e1784fe995a70d4b52f691b87f",
+        "hash": "sha256-lxRlw53FgSAp+aYc7mQ3L7F21yLOo80zkQAWWA6DIpE="
       },
       "src/third_party/openscreen/src": {
         "url": "https://chromium.googlesource.com/openscreen",
-        "rev": "8978b74badf042795c07fcf99d0a53dccbd3dcf6",
-        "hash": "sha256-mao6MaBBFAYjwIwYMLNi27gOhx1qGyQxaCWGb9B7W9g="
+        "rev": "e090df71da01b6b5afff9ef2d9d2c4d28a950b9e",
+        "hash": "sha256-IrBRm47J8GJUysVNase7xEJ98NokJMTBFt7fd7KZx/o="
       },
       "src/third_party/openscreen/src/buildtools": {
         "url": "https://chromium.googlesource.com/chromium/src/buildtools",
@@ -617,8 +612,8 @@
       },
       "src/third_party/openscreen/src/third_party/tinycbor/src": {
         "url": "https://chromium.googlesource.com/external/github.com/intel/tinycbor.git",
-        "rev": "213155c8729b07dea836c5ac6e807a089486bf7b",
-        "hash": "sha256-aVSaHJ+syjf/t4YE1UfmQnEclVTOASog9E9Rg1rnvNs="
+        "rev": "58e465508488ea7415be1d764e7b72ac36d2dc42",
+        "hash": "sha256-bOFGKNFWwK1AZQ5kTplgMbj3p/8zCNYSP8xKKNgQOEI="
       },
       "src/third_party/openscreen/src/third_party/simple_dns/src": {
         "url": "https://chromium.googlesource.com/external/github.com/balliegojr/simple-dns.git",
@@ -632,13 +627,13 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "a4d199fba716a1edcc5d032a1d875f9a8ef2c283",
-        "hash": "sha256-MXun5cwDHY45YXvdaUszTdTfPTOD0S4Fd/edfRZo07o="
+        "rev": "b23fee3ac22360878efaa8aa533dac892fe777ab",
+        "hash": "sha256-WPYclN/oNbCarRdanbkoHvil1psK7A9qmz2bf4aeB38="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
-        "rev": "b480aedf9171d15257a110f893bcaa940f94b907",
-        "hash": "sha256-bxgMzgWXcmSMttnTv01yVcOZRHxWyJK0RzlL1r+QFDQ="
+        "rev": "214c983f4c72c442d71415d9c81a7e1ed11566a7",
+        "hash": "sha256-VJ5XEsHdLxrsbIFxaMOd30TMX/MEWaXrtFUbNJvZDco="
       },
       "src/third_party/protobuf-javascript/src": {
         "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript",
@@ -652,8 +647,8 @@
       },
       "src/third_party/pyelftools": {
         "url": "https://chromium.googlesource.com/chromiumos/third_party/pyelftools.git",
-        "rev": "8047437615d66d3267ac0134834b80e70639d572",
-        "hash": "sha256-rEnt08K90/Psfa+SQgTUG3YGrhp4/udXG9VKIwPM7pk="
+        "rev": "2909369467745064ab218de04fb3d7199ed44e4c",
+        "hash": "sha256-6AUGbYGoO8BXELf+KVeCUezFUSobEFoAWuitA63F2FE="
       },
       "src/third_party/quic_trace/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/quic-trace.git",
@@ -687,8 +682,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "fef60e46c522b87e5802ddf0a215a763dd5e0483",
-        "hash": "sha256-mhOFPFqDkdKxs/LHBwVxnh1gWrpFLgmsDLxrn9+g5tA="
+        "rev": "3279352fdf1fbbd01a6dd024a52d3f178a6d5f07",
+        "hash": "sha256-Zz16WFwy6dECEvy0LsLMYXM+wrSp3c+HDXkZ7W7ZIro="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -702,13 +697,13 @@
       },
       "src/third_party/sqlite/src": {
         "url": "https://chromium.googlesource.com/chromium/deps/sqlite.git",
-        "rev": "ba8c54c83337618a9f15dd368a267e46b672fc84",
-        "hash": "sha256-0I1kNRIMsBLH7u+l005YAfdOlPsiK+2/PFlHi6Kaj5w="
+        "rev": "c1172ac3c91edb02a86ea9ce479ef5b5fe5c6f34",
+        "hash": "sha256-Jc++UOwtX/0e7tohOIqyN+ugFKRqVQy1J/tnKL2USGo="
       },
       "src/third_party/swiftshader": {
         "url": "https://swiftshader.googlesource.com/SwiftShader.git",
-        "rev": "0f87bb2d3742c2992fd1a7dcb2f051eebf79299c",
-        "hash": "sha256-HW0K7upAK1IqpzxQXNyQ/SVhguHJ8aloF5OuxO6xFaw="
+        "rev": "cddb5c91b23ff70a1f607ea31610aa0d7f4b5ad5",
+        "hash": "sha256-WY3T/XblOQ+L/2xorMB03aqO2LNHxzuL6YUf1ubC12o="
       },
       "src/third_party/text-fragments-polyfill/src": {
         "url": "https://chromium.googlesource.com/external/github.com/GoogleChromeLabs/text-fragments-polyfill.git",
@@ -717,23 +712,28 @@
       },
       "src/third_party/tflite/src": {
         "url": "https://chromium.googlesource.com/external/github.com/tensorflow/tensorflow.git",
-        "rev": "35746aec160345c2de2f243cc774e678028d39d3",
-        "hash": "sha256-mVA9hlOPesgVf4bu6mCnQtWHjBSerFmRvJMaFpj2YdU="
+        "rev": "201e0b2f5e7469145e4c37efb7459eea0b7a79d5",
+        "hash": "sha256-oDlqsV+SrP4PBW49sW8GIob0UeVwiwTC6H7aLyX4WMI="
       },
       "src/third_party/litert/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/LiteRT.git",
-        "rev": "2a91591eca78fdded805e6f2d924f484b6ac94a7",
-        "hash": "sha256-1BQyGwowjNT8O4IcRKUbrfcCWMzyPR90VhbDQNZmXag="
+        "rev": "86ae38de889076209e2eb71d9ac43f243226cb3a",
+        "hash": "sha256-PRMS0FAzGLl1oFknszzJBmyfARZEVT068E52VdTruAM="
+      },
+      "src/third_party/ml_drift/src": {
+        "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/ml-drift.git",
+        "rev": "7483ad8a5181b220a19bcc20ec02dbe9c040c100",
+        "hash": "sha256-nKJivsX6BwPw8yatdjvh7zSUoCSD7UsyhqIm80FfUHE="
       },
       "src/third_party/vulkan-deps": {
         "url": "https://chromium.googlesource.com/vulkan-deps",
-        "rev": "da42ef74dde0a6687ad63b4c387732f3d55ea974",
-        "hash": "sha256-ky9Z4M7BdN7/WngYGMR5kVPYJMLNEZujK3uNhNZlImM="
+        "rev": "40a2f4ac1c8988ea00961bfd0cc49f6396e65fa0",
+        "hash": "sha256-QaxNYH6G7HA2tVGSfKEfYfIsIctzzNoh9jGbdtArhbc="
       },
       "src/third_party/glslang/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/glslang",
-        "rev": "79c91f375f7e278cf99d6925c2b8d3de83ef0f53",
-        "hash": "sha256-INZR+y/e4GWnszVuBd8j1hlvK2qchrIittqyRdAv2fI="
+        "rev": "a37cfbe30cd45ec64b3b74fc128eaa9595789192",
+        "hash": "sha256-SC7z2+RTSbNi5SZsOS05EaSq0NbhvGfVy4miwGrlWAo="
       },
       "src/third_party/spirv-cross/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
@@ -742,38 +742,38 @@
       },
       "src/third_party/spirv-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Headers",
-        "rev": "86f980c731e62ae4eaf383d320449d71687936bf",
-        "hash": "sha256-SDfi9eXdnlhhAbT6V4Q5BoM3nkrxkZbiBGmIqWy2Pes="
+        "rev": "fbf86836a9b1966586faf7be7bb8a6440e156d62",
+        "hash": "sha256-b0R/OTj5v1C57Cgp9vN/XNl8AGkZTp+vmCYJpYuK2ow="
       },
       "src/third_party/spirv-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Tools",
-        "rev": "911d1eaf87fd7763b2365d7e339816fa31ec3f4b",
-        "hash": "sha256-VzxenrzCYwWKKPXOCajAXbRLXzdbUsNyv/1t75HXaDo="
+        "rev": "066042ec3a9af3094c794bbbbd3600689fe7ff29",
+        "hash": "sha256-WOyqhwUgkmooUKIjep6zLRKcTd/FECtbooaxAXPRxTc="
       },
       "src/third_party/vulkan-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Headers",
-        "rev": "c46850864f4661461b0f6cb9922c058ffea4915e",
-        "hash": "sha256-KyHdumYx8qIgQFcr+l4L9ayKpk1/6KBa3f7OyluqKbc="
+        "rev": "73814d006638aa00bd553215b054f0f02e457e22",
+        "hash": "sha256-TONba97mghIsHv9SxW82nhS99muvy83JeQlvSmN1eYs="
       },
       "src/third_party/vulkan-loader/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Loader",
-        "rev": "6b45d76280a9525740c38c1796060eadb9267488",
-        "hash": "sha256-tglGZ+3C070wZ+z6W+kYC01KWw5ng9xbVqolNYFmUGo="
+        "rev": "3172c4859f613576c1811b9e7a25d61230ecaeaa",
+        "hash": "sha256-ozGcnnFC/Xqng1j9/hFB/8xXtXQm2rcIqF7xYl5IzFg="
       },
       "src/third_party/vulkan-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Tools",
-        "rev": "a967170a2b8a1ded4dbdf82d533caaec89184efe",
-        "hash": "sha256-6xhtT5jfmvk92QKC2W1wQEiy/sE+Nm+EdTv6eS2RNKA="
+        "rev": "c38e7c390892e06fe4c84f0c19fb891c79f885d9",
+        "hash": "sha256-nkouX1vdAtuxQTaKh6KU55RavWfLRvw8WNpPtnqIAsY="
       },
       "src/third_party/vulkan-utility-libraries/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Utility-Libraries",
-        "rev": "90738f6edfa19561a978fc5f97543ba37075ba9d",
-        "hash": "sha256-tUhLC0RcCUqNsoQ53zwfjR3mzd8/rSASzWQX463+EqY="
+        "rev": "205badc9cf9ca28000fcea4b0addd50d75655c8c",
+        "hash": "sha256-uRpTOpBj2MCP0qa8VMYteKKlAXWe9+0v8NE7lSMV0C0="
       },
       "src/third_party/vulkan-validation-layers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-ValidationLayers",
-        "rev": "5b41089a2b3f2ccf5112279034154c3a4e89bf4c",
-        "hash": "sha256-DBiUwIIg5RkCtd0WEKRYnOFNRdb8PnW2CAGCZX5VvnU="
+        "rev": "14d48a8357631a6494d68a635e85a6fa5d408eac",
+        "hash": "sha256-SLxTq/CqfzPxLTjphBUXmag0EAlvfirA5ddHcIOG82I="
       },
       "src/third_party/vulkan_memory_allocator": {
         "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator.git",
@@ -802,8 +802,8 @@
       },
       "src/third_party/webdriver/pylib": {
         "url": "https://chromium.googlesource.com/external/github.com/SeleniumHQ/selenium/py.git",
-        "rev": "6845a0329408f149fafdbe901f480e2bd47be3fb",
-        "hash": "sha256-9sPRx4Y3rj/FTyDP4QvRs2q7fbgJ/YfnCstj++izecA="
+        "rev": "d4ee125066352f260f5cc9a495b2fefce9a9f095",
+        "hash": "sha256-M7r52XJpGUzuIfK9RvYllBiwD/RBNSXdxDVFz2Em9BU="
       },
       "src/third_party/webgl/src": {
         "url": "https://chromium.googlesource.com/external/khronosgroup/webgl.git",
@@ -812,13 +812,13 @@
       },
       "src/third_party/webgpu-cts/src": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts.git",
-        "rev": "cc11994e92512d0a3715e9d28876ec48accb971a",
-        "hash": "sha256-+ikxnPBYDEBITYPaybQCowre+eDVKxrQnbImjUTCqWo="
+        "rev": "d116bcccd1833369fa3715a6df503c0dd9b0d7fa",
+        "hash": "sha256-wUROr9e++Pxenv6XvjYL8KJoBagmrz0KsOtLZemZpQc="
       },
       "src/third_party/webpagereplay": {
         "url": "https://chromium.googlesource.com/webpagereplay.git",
-        "rev": "6a31bb0937dccd01bedae8bd6cdeb8c113937cfb",
-        "hash": "sha256-+thmPEFOo42jdNxezA0AKdQYffqQ0BgHtXTe36fX1qE="
+        "rev": "7ed888744ce019687980074a909b6588db7da971",
+        "hash": "sha256-bFUS4J46WlNyXCV5QpPg6S/T7MW5U1OuiG4tS+yUe7A="
       },
       "src/third_party/webpagereplay/third_party/clang-format/script": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git",
@@ -827,13 +827,13 @@
       },
       "src/third_party/webrtc": {
         "url": "https://webrtc.googlesource.com/src.git",
-        "rev": "95554e4a0c5c343fdc989387d9d0ce18e2a2294b",
-        "hash": "sha256-ocpn9O3GJdlU+KdQ7RMqO8UCGnsYwh25wiuflql8/yM="
+        "rev": "fb1c41a93d92d4188f068f437d80ef2c4b50c3a9",
+        "hash": "sha256-P0cN3ae5ELT25jkuaMDXQ8+9f5AOsCBitX8AJoRrWdQ="
       },
       "src/third_party/wuffs/src": {
         "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
-        "rev": "7411f488fe2e2c205c3d3b3d28638b7356522930",
-        "hash": "sha256-AMuAaCbNJYnSeac1B1IRSUh4rlE2KphT04/Ak4Pig5M="
+        "rev": "3bbda65fd6e7266f6cd80bc48f0c7ebce4e8f24b",
+        "hash": "sha256-fsvJf1VgSAyoGSJO+lohFM++q8hHz8l5WG3EoHDphu8="
       },
       "src/third_party/weston/src": {
         "url": "https://chromium.googlesource.com/external/anongit.freedesktop.org/git/wayland/weston.git",
@@ -842,8 +842,8 @@
       },
       "src/third_party/xnnpack/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/XNNPACK.git",
-        "rev": "5d067b8f52342ba192ad9f67ebab9e77c1d046bc",
-        "hash": "sha256-C5yC8891L5OGyp3eWYPDmJxR8Q5cqJT16Fs1LZPvy9c="
+        "rev": "49ac6bffa2343b7917163d88e6aacedb7d56d088",
+        "hash": "sha256-ePN5/VBlAhg6CRvpvciyxNmfmo5wR2pQYdlw5R2slV4="
       },
       "src/third_party/libei/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/libinput/libei.git",
@@ -857,13 +857,13 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "307108153d1e35e6e74528ee55f97b0cd59bf182",
-        "hash": "sha256-zHoM01bSIIBu1Y1Iu5n2b941qKNstRRug+tMKDwYIeM="
+        "rev": "b601a2347f005e8bfadd32f285df97ffba5cf1bd",
+        "hash": "sha256-bnL42sqe3F69zZJ+Qz7BAf3IcT2PlyjyLBtOwRDW80w="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
-        "rev": "868618a8d1327ea3f6ab037b947e51f93b889ce1",
-        "hash": "sha256-6NCYjk9Ji3xQmNqrRxiuYBa0AE9k7f2EHKpBRhV6jKc="
+        "rev": "e2af388a840c95959617a9d3e6bda280e71fada6",
+        "hash": "sha256-lzA6XDfJJsq0oC4dHnYsx2QZIdq+GV+ZAVGvnUaFRtQ="
       }
     }
   },
