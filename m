From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Thu, 22 Oct 2026 12:08:30 +0000
Message-ID: <577342.patch.abab708c3df2@nixpkgs.nixlore.dev>
In-Reply-To: <577342@nixpkgs.nixlore.dev>
References: <577342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577342/commits/abab708c3df21ccb8d34318b1f8e18ea31d6748c
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/10/stable-channel-update-for-desktop_02018666648.html

This update includes 353 security fixes.

(cherry picked from commit f69104be186364293038584d43bb8d2af6be67aa)
---
 .../networking/browsers/chromium/common.nix   |  38 ++-
 .../networking/browsers/chromium/info.json    | 306 +++++++++---------
 2 files changed, 175 insertions(+), 169 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index cd5f9af13c1d..61a8cbc21029 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -209,12 +209,15 @@ let
 
   _crubit =
     {
-      "154" = {
-        rev = "69b85cba43f85a6439dc0be86a6fe424bb07a100";
-        hash = "sha256-hSN4ZW3LsN3cerv3h3whAYLDZuoE6YaLuR9WY48P3E0=";
-        cargoHash = "sha256-xJWYE0gfEkf0WvrkaDkXiOYwvrlQGqa7QxkosXKH6UQ=";
-      };
       "155" = {
+        # version string wrong on purpose because of a previous typo
+        version = "0-unstable-2026-09-11";
+        rev = "a355b02da81bc9f350925c73ec0322ce4d5140f1";
+        hash = "sha256-Z2wsYe2Tln+CeAV9naC1QRnmvrz3HZXF06cNIp1RqU4=";
+        cargoHash = "sha256-5EB6yTk+eGffjUK/TXf6ZxCU0p05Dh1nL8q3Nl6TiiY=";
+      };
+      "156" = {
+        version = "0-unstable-2026-09-09";
         rev = "a355b02da81bc9f350925c73ec0322ce4d5140f1";
         hash = "sha256-Z2wsYe2Tln+CeAV9naC1QRnmvrz3HZXF06cNIp1RqU4=";
         cargoHash = "sha256-5EB6yTk+eGffjUK/TXf6ZxCU0p05Dh1nL8q3Nl6TiiY=";
@@ -224,7 +227,8 @@ let
 
   crubit = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "crubit";
-    version = "0-unstable-2026-09-11";
+
+    inherit (_crubit) version cargoHash;
 
     src = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/google/crubit.git";
@@ -232,8 +236,6 @@ let
       inherit (_crubit) rev hash;
     };
 
-    inherit (_crubit) cargoHash;
-
     buildInputs = [
       buildPackages.rustc.llvmPackages.llvm
     ];
@@ -267,7 +269,11 @@ let
         sourceRoot
         ;
       nativeBuildInputs = [ zstd ];
-      hash = "sha256-RO1fJ4Qgt5CxcEwtZT+7SZx7XqiaAmURK3DdEnzIP2k=";
+      hash =
+        if chromiumVersionAtLeast "156" then
+          "sha256-hb/HSco4PeudjnZFGb2+IHw4rQ7ShI42XWqKOwdgrb4="
+        else
+          "sha256-RO1fJ4Qgt5CxcEwtZT+7SZx7XqiaAmURK3DdEnzIP2k=";
     };
 
     nativeBuildInputs = [
@@ -286,14 +292,14 @@ let
   # https://chromium.googlesource.com/devtools/devtools-frontend/+/66df492aaa0129d090937e933dd44c5389ab24d2/package.json#57
   _esbuild =
     {
-      "154" = {
-        version = "0.25.1";
-        hash = "sha256-vrhtdrvrcC3dQoJM6hWq6wrGJLSiVww/CNPlL1N5kQ8=";
-      };
       "155" = {
         version = "0.28.2";
         hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
       };
+      "156" = {
+        version = "0.28.2";
+        hash = "sha256-I1u+9U5Oj/KzxSjCxwyitwSuDKimatkbC3R2OtaUsfM=";
+      };
     }
     .${lib.versions.major upstream-info.version};
 
@@ -387,12 +393,12 @@ let
   );
 
   bidi = fetchzip {
-    # https://chromium.googlesource.com/chromium/src/+/155.0.8059.39/third_party/chromium-bidi/DEPS#64
+    # https://chromium.googlesource.com/chromium/src/+/156.0.8078.47/third_party/chromium-bidi/DEPS#64
     # FIXME: We cannot use fetchNpmDeps here because the package-lock.json uses airlock-proxy.uplink.goog:999 a bunch of times
-    url = "https://commondatastorage.googleapis.com/chromium-nodejs/chromium-bidi/e7aab7e5ac29d62f5c023d7e8ba5eedc09a11945a88b0e174fc42f64c0820071";
+    url = "https://commondatastorage.googleapis.com/chromium-nodejs/chromium-bidi/028c7baf9de02f6ae103b1911ab13d1aeb48f0ddd8fa702f9c150cdaf8cb5f5b";
     extension = "tar.gz";
     stripRoot = false;
-    hash = "sha256-Td9MpgNDdHTlqvmlu7v2JwkhCbN9NvSlzcbnHSSjieA=";
+    hash = "sha256-7QePRM3DcHkGKalADPYBiLDljJoWK5sEzgn+k9SqfHU=";
   };
 
   base = rec {
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index ed8f48a3a214..a6c02a277389 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,39 +1,39 @@
 {
   "chromium": {
-    "version": "155.0.8059.84",
+    "version": "156.0.8078.47",
     "chromedriver": {
-      "version": "155.0.8059.85",
-      "hash_darwin": "sha256-4yNhOajSBufsqa2jylH+585oeQAxyVaug2MymTIrjuc=",
-      "hash_darwin_aarch64": "sha256-WxqkrJ5RuuGN/L3CxYkU5TMzAqLNEkVsqG0MKSWk4/Y="
+      "version": "156.0.8078.48",
+      "hash_darwin": "sha256-ALLnAVluvlQJNhEoyExdp0ldwWqmJnXaSOWmJECesuI=",
+      "hash_darwin_aarch64": "sha256-zZ0NwkcmAC5KIS0K6C4lFXuOedPCRVKbWD7V4yDVXQE="
     },
     "deps": {
       "depot_tools": {
-        "rev": "dca727ba1f8fa8f1e3b12a815d065818bb61d395",
-        "hash": "sha256-sbN7Qhyoi3ay75LtkQ5TiDKTHJSTBDPRiNsf3vUZY2k="
+        "rev": "a07c06fe67a1a9d64ac4728df3a11c1ceb0cf73e",
+        "hash": "sha256-HarXNOKhTGsm5r52JMGBZ/KdM4Kbvy87PqqGxj2QbjQ="
       },
       "gn": {
-        "version": "0-unstable-2026-09-11",
-        "rev": "cfcd774b98f3433e18b722f9a7ff06119825b8eb",
-        "hash": "sha256-HllmWYlbBMhSXVaOjB7+ncBUF8GUdKm8LfNjiV+EdL0="
+        "version": "0-unstable-2026-09-28",
+        "rev": "510ec7992c30f172205792f190e96111a896ba8f",
+        "hash": "sha256-hmbaR9MfMh5Wn9dARc+QeHmEdkG6WDtvT11IFD5vzJo="
       },
       "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "5869fe313571d75152b77813cf0a4ee26a4e6df0",
-        "hash": "sha256-UpPOs4ZYYek7hb/qWxT8pvxNvI4cISC1PWP9umv9KWA=",
+        "rev": "1d17a2e2ee147bb7d6ae2ab6abdb3a2510c17775",
+        "hash": "sha256-QHzPnbTLJMUMnaGkUlu+QODqmqk/+bMRJNS8aeY/PqA=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git",
-        "rev": "70510081984cfcdb14a15b3e08dfe9776dc7ed37",
-        "hash": "sha256-IC5Dy3elgEezXmRyDbafx5i+V9wiDLMmnpi7O7BucdE="
+        "rev": "9f796802e5d633c96dbe97e0b6683d5e62594f9f",
+        "hash": "sha256-7GQFeCa90PeDqckTqxUfPTL2bQfrEZR75MMwSpKiOHk="
       },
       "src/third_party/compiler-rt/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt.git",
-        "rev": "ccf6305a0bdd648ec1c873de316ca483a7136498",
-        "hash": "sha256-XyG65i7HCbCUlbGD0MLy6jZqptNbrUwA3sHN3UmWRXg="
+        "rev": "627967b9c76e9a9d09a29e2c48a9283556f5a3a3",
+        "hash": "sha256-5tuKeJDijNoJ+SDG63kR2vi5SFDQJlpE8s7xL/ndUJ0="
       },
       "src/third_party/libc++/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git",
@@ -42,18 +42,18 @@
       },
       "src/third_party/libc++abi/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git",
-        "rev": "14024f8f89421ba73a3d28c9b8f9fbd745d92dff",
-        "hash": "sha256-CWDCp7ocJQWbbGSI5LlTIbWmI3m+iktGChyK7BCd2bc="
+        "rev": "127292c11d332549ba1e0aebcece6d4c91de9239",
+        "hash": "sha256-GdjIDdOv4wW99TJXc14sv0t4CbMCJQJObeWfLPBtRsw="
       },
       "src/third_party/libunwind/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git",
-        "rev": "24a407d5353ad38f948f107c7d6bc2bcbb4bca24",
-        "hash": "sha256-iTGml7oLp3OW34WspZ61haElaCZ8e2dnuDSnz5xr9O8="
+        "rev": "8d41badfccd4bc7dfd17817f65217f2868d69be8",
+        "hash": "sha256-CYzqg2Bx5fSkp1fa8nWnxG4uIHocZYZy+DN5gYvagt4="
       },
       "src/third_party/llvm-libc/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git",
-        "rev": "91b3328166da1db7db15cb49c714d59198e56cab",
-        "hash": "sha256-B0eWDx710c3h6x4D9KLjze7HccTnBgZsH3nxwi3DrNc="
+        "rev": "b8b28272d32b75f0ee71acd2fa1144c8b5b95460",
+        "hash": "sha256-93RkcksgiFhm6f+6W7oc44EaLxihY0URrIMYszQyQFM="
       },
       "src/chrome/test/data/perf/canvas_bench": {
         "url": "https://chromium.googlesource.com/chromium/canvas_bench.git",
@@ -72,8 +72,8 @@
       },
       "src/docs/website": {
         "url": "https://chromium.googlesource.com/website.git",
-        "rev": "a88b32e46218523463a769f0ecfcb4da46649ce5",
-        "hash": "sha256-knTCscQtADecwnDD3n9WC+sFVJ6ZwRvxFyO42oL20o4="
+        "rev": "70bb13377fed8671966ab9565b7627f2e73ae1a2",
+        "hash": "sha256-9y7mx7wiwqzdM6SjNUmhLxFB3JkdVrdOu0NWQm09UDc="
       },
       "src/media/cdm/api": {
         "url": "https://chromium.googlesource.com/chromium/cdm.git",
@@ -82,8 +82,8 @@
       },
       "src/net/third_party/quiche/src": {
         "url": "https://quiche.googlesource.com/quiche.git",
-        "rev": "0b2bc13f4fdad122a0ffc163b182a9b0f9cfdfbd",
-        "hash": "sha256-ONGxsjCSl4Oy88KNN5wMx4UTRS2tSkma0IXQSED1M+k="
+        "rev": "a1628192cf32ba40d21e0dd80f485d68c24ff87a",
+        "hash": "sha256-+67MRq/zzJIltgLPOhOvsIGOJyH4i8EH+tsdw3AK+mw="
       },
       "src/testing/libfuzzer/fuzzers/wasm_corpus": {
         "url": "https://chromium.googlesource.com/v8/fuzzer_wasm_corpus.git",
@@ -92,8 +92,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "cccf60cde32c911b017a315b82235df61da5057b",
-        "hash": "sha256-tL63N8GeRSzJzArRqGAUhc+MwuDKPGdWGL2PkdLE1TI="
+        "rev": "3b89d84e9d59f75675ac4e2bef58fc068a9f0577",
+        "hash": "sha256-wIgm5Mhctjal/HrGuJmL5yBl1n0dr9Hy45wwnSDF5PU="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -107,8 +107,8 @@
       },
       "src/third_party/angle/third_party/VK-GL-CTS/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/VK-GL-CTS",
-        "rev": "1942832354c96f0de379f491519734256fbd4f9d",
-        "hash": "sha256-w7iJkp18MM8n/8lMiIhhyUQNTMGU7a2LcwgPeM2Lxuc="
+        "rev": "93bca01861b0e3ef3c387027a9791e6d065f900c",
+        "hash": "sha256-dB0Z2Ecg+BrpZNfCLACK6Gqw5cqQn1cO8P3zlZNWZ+o="
       },
       "src/third_party/anonymous_tokens/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/anonymous-tokens.git",
@@ -127,13 +127,13 @@
       },
       "src/third_party/dav1d/libdav1d": {
         "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git",
-        "rev": "a34e0685b9111b9eb1d7835ea7bea5b425dced73",
-        "hash": "sha256-fQfnZrQCoVaVj3gqWsxoloqV3nc5XpNmHkyclASoKhU="
+        "rev": "bf5a8792744ee78c977dfb16503f9156dde6401d",
+        "hash": "sha256-UE2U1jns6+TL/p1WQ1A2PqPhITFrx71B0B339SvUhjY="
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "42d0e90fe3552a2a8e95ca8e506bc19bbda12729",
-        "hash": "sha256-pfFpMkJSgkb57FsQx+PlLFQCYahrPjAaUD3dS5Orncc="
+        "rev": "1da41e55bb915dd03f61028fad64a99ee1786d48",
+        "hash": "sha256-9MKTNcUUQErJFVSyTkqnEutezsr45WJoXkPY5LVEftY="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -142,8 +142,8 @@
       },
       "src/third_party/dawn/third_party/directx-shader-compiler/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler",
-        "rev": "b9e9f840b3ed530a7f67010ee899a02a613d3586",
-        "hash": "sha256-yHxDx26pRrCEgqwS5wOC0CJlvX4fYPiqZVVJKwsNpl8="
+        "rev": "9757d44faa47de7e8d1bb731c30551ec608624f9",
+        "hash": "sha256-KZE9Kl5hDRPOwj6wW14EDx4wPcJy12w3l+s/7I2PhfY="
       },
       "src/third_party/dawn/third_party/directx-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectX-Headers",
@@ -157,18 +157,18 @@
       },
       "src/third_party/dawn/third_party/EGL-Registry/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/EGL-Registry",
-        "rev": "5961a7fe64cf8a126890ced6f13d69e0a1e1b83e",
-        "hash": "sha256-YcVdo16TxP5Wxizg3KqYeM9tUaK2ShjFXRRxWEsB5g8="
+        "rev": "db3425b8246136faccb5e2782b5694960bd6edf1",
+        "hash": "sha256-P9whusrQkDWZpwaBnroDimsxORkwNJMFrfZcwvxMbvE="
       },
       "src/third_party/dawn/third_party/webgpu-cts": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts",
-        "rev": "32cc9f03ad14135b5f6f833dba83e7e80edc256f",
-        "hash": "sha256-zDptR7qskhiSag5Q1lOQCGj9lrFwyC56BxCiONXP+C8="
+        "rev": "81aeeb49e5b15587ec6c1f59b2fdcb4074ffcf63",
+        "hash": "sha256-dTapJsIGrOr5mOLdV7pgIdc2t3S38z0QETVarpcwPVg="
       },
       "src/third_party/dawn/third_party/webgpu-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webgpu-native/webgpu-headers",
-        "rev": "b5ff182caa90e53293f47939716281342c0812ba",
-        "hash": "sha256-e0ZAIulqHeo6aK2Fh0nMgXzFn8jqkXyaU5NdP0mBjxo="
+        "rev": "0caa056b5c804e9219d5f8c668a7c29d4dd9c95b",
+        "hash": "sha256-e6zw5+bICNi9FrxeB5tlpmSh32n6+OUXtErg1gkMQmk="
       },
       "src/third_party/disarm/src": {
         "url": "https://chromium.googlesource.com/external/github.com/aengelke/disarm.git",
@@ -192,18 +192,18 @@
       },
       "src/third_party/libpfm4/src": {
         "url": "https://chromium.googlesource.com/external/git.code.sf.net/p/perfmon2/libpfm4.git",
-        "rev": "6870a9f00412830ceaa7e4384bb92ee323e2a28f",
-        "hash": "sha256-U/j0ON8CSbjmfd1t6jGweTy0s5eQxhAo7D4sS2fKr68="
+        "rev": "995ad37079531b7c3a98cbd164b7619f3b0adc0d",
+        "hash": "sha256-FawvArPkDJHFt1TVXdYgiepNOBjJvRAiOgigRfOp59M="
       },
       "src/third_party/boringssl/src": {
         "url": "https://boringssl.googlesource.com/boringssl.git",
-        "rev": "b780f192ce515ed8ed358f6c0947bd7acce438b9",
-        "hash": "sha256-zdwQgFESJZhj2UcoPsuhDzayEUyNiuDuGUWoK4LkZJ4="
+        "rev": "2ea3200c3a3ec176613ab7a0b9a4ffc6db846120",
+        "hash": "sha256-ua4WDGGMsRypx31RPi1KzyTf3bQ10k601ljeZx+mBOA="
       },
       "src/third_party/breakpad/breakpad": {
         "url": "https://chromium.googlesource.com/breakpad/breakpad.git",
-        "rev": "a9df3bd99cf8b863a92502ef906b5ddc399c2c9a",
-        "hash": "sha256-imDAHOdGarJg2zMfZ6anBnoPrxtJreG39PvGvUsQjAE="
+        "rev": "868abe6f016cfeabfb7208681e89031ae667c336",
+        "hash": "sha256-MQJiDXmNBMZjXDzqizSn3pJoJmRvD4gVygSeiAR8gmI="
       },
       "src/third_party/cast_core/public/src": {
         "url": "https://chromium.googlesource.com/cast_core/public",
@@ -212,8 +212,8 @@
       },
       "src/third_party/catapult": {
         "url": "https://chromium.googlesource.com/catapult.git",
-        "rev": "471aa8aec31a4de79a96b72815180bc9dc71c420",
-        "hash": "sha256-MqoBBQfWEACkFSXu8bXAttbbpPCgxBOaPXTbY4vtuHo="
+        "rev": "f411808cd159db5e47be79ebee59fffca3da1bd4",
+        "hash": "sha256-85mUOVcvtQiJ7cLlkHCubWgZh6bmfgSTIyeNbDt+iss="
       },
       "src/third_party/ced/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git",
@@ -247,28 +247,28 @@
       },
       "src/third_party/cros_system_api": {
         "url": "https://chromium.googlesource.com/chromiumos/platform2/system_api.git",
-        "rev": "e9f9883d1e8849276db2df228d59a84c911696e4",
-        "hash": "sha256-p6zHQxL07wxahhy0b/GPuHstJSw91vGzJAGLDzm6+LI="
+        "rev": "0af149cadb77d8e4002cd5e9162043a498db494a",
+        "hash": "sha256-YzfZIybHgDKH6iSdqYirXx+60wz8NE38HMudotub7XI="
       },
       "src/third_party/crossbench": {
         "url": "https://chromium.googlesource.com/crossbench.git",
-        "rev": "385559563561c434453a599e5f14a46f411405e2",
-        "hash": "sha256-tNX9ferT6CJjDyvs4XZ07F/TqNNlUxX/1S2QdOAsMkY="
+        "rev": "043866e26bee4936f0a6a3cf87813fb928d7ea1f",
+        "hash": "sha256-GSUECIv1MBl/6FoPZmb8BlBdaAigUMriOrvVh9XutOA="
       },
       "src/third_party/crossbench-web-tests": {
         "url": "https://chromium.googlesource.com/chromium/web-tests.git",
-        "rev": "33397fe15820ff895d88b4cd9a37e214968ef68d",
-        "hash": "sha256-dnDqtd3X9C4SU8oWvZ2wwAZnJTGM93tecjNYhmgDnL8="
+        "rev": "4483f71db32259409d9c5f7c4c95e2605b7a3b13",
+        "hash": "sha256-4urm1A/L+rTE9Z4axJL0ztT0wbm8yzBrmlXHIptZiiw="
       },
       "src/third_party/depot_tools": {
         "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git",
-        "rev": "dca727ba1f8fa8f1e3b12a815d065818bb61d395",
-        "hash": "sha256-sbN7Qhyoi3ay75LtkQ5TiDKTHJSTBDPRiNsf3vUZY2k="
+        "rev": "a07c06fe67a1a9d64ac4728df3a11c1ceb0cf73e",
+        "hash": "sha256-HarXNOKhTGsm5r52JMGBZ/KdM4Kbvy87PqqGxj2QbjQ="
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "a7b389bcb341f6e5e1bfa107992d3c327db75736",
-        "hash": "sha256-Ekrm6/VYCbQOCkHZbURvRtvAJNqEFS9LLQlFepfzsHU="
+        "rev": "bf69d041b0ad1f74730204a73bff29f3ef1d4ead",
+        "hash": "sha256-KO6X9RR9GLVJOWtbLB82wBvDafxJ+qzHaWbUgNzfrFQ="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -287,18 +287,18 @@
       },
       "src/third_party/eigen3/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.com/libeigen/eigen.git",
-        "rev": "9b196f65756803ab6b9ef60c9e75b6a197b8df8c",
-        "hash": "sha256-qa8QCrc2ziedXIYRZV2xc1tn8Ip0b48wjLsw7PI0eE0="
+        "rev": "04bfe22876d3bab4260f39491cce7a8df17daa40",
+        "hash": "sha256-Iry7rqUC1CdGLIQH5pm1qaMrq8ZD1GiHX4HsEw3Tt48="
       },
       "src/third_party/farmhash/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/farmhash.git",
-        "rev": "816a4ae622e964763ca0862d9dbd19324a1eaf45",
-        "hash": "sha256-5n58VEUxa/K//jAfZqG4cXyfxrp50ogWDNYcgiXVHdc="
+        "rev": "9d99331eb762e9ee22fd97d15a594525ad98310a",
+        "hash": "sha256-xaGBMQIG/mUSzG5BfIosgin5iFSrstw/PmlsF9XYwfQ="
       },
       "src/third_party/fast_float/src": {
         "url": "https://chromium.googlesource.com/external/github.com/fastfloat/fast_float.git",
-        "rev": "34164f547b7df3f5d794ff67e9f885c36819ebfc",
-        "hash": "sha256-DOwDLnMwlXAP5SfDJuxhkmLmcBZ1wBvXEJr5RuHepp4="
+        "rev": "b0ab987b3dfdde13fa1915f65ef2a5c068d9208c",
+        "hash": "sha256-Hfnoet/FMCqm5Qx7A6/2NnSlmWgTFJrOqHvXh1TDd6U="
       },
       "src/third_party/federated_compute/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-parfait/federated-compute.git",
@@ -307,8 +307,8 @@
       },
       "src/third_party/ffmpeg": {
         "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git",
-        "rev": "ba5e7eaea38b6a54157870e0085b2e8c75aa6bcb",
-        "hash": "sha256-bG4sNfVoQhTQ1bg9LerBAYgXiIIW/DPXzYgCg+wZb2U="
+        "rev": "9db86ce5b5b454dfc96c435f9f0723012980c37f",
+        "hash": "sha256-MI/yfyy3RnQXY3qowzRd032LsiirnQ43V7Z9G3E0AjI="
       },
       "src/third_party/flac": {
         "url": "https://chromium.googlesource.com/chromium/deps/flac.git",
@@ -322,8 +322,8 @@
       },
       "src/third_party/fontconfig/src": {
         "url": "https://chromium.googlesource.com/external/fontconfig.git",
-        "rev": "478e7774a514244469424eda870ad2c029bf62a6",
-        "hash": "sha256-uw41KK4lf753libaFCOP8mTv+0mz7ia8Nt9UV8h29vM="
+        "rev": "bd8f7b597de96761750d0365abb49b19d2f8d5c3",
+        "hash": "sha256-YbbkgCy+ivOj+OOKx3R5jmPZJrpP+d7ow6gR3NZgmqw="
       },
       "src/third_party/fp16/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FP16.git",
@@ -337,8 +337,8 @@
       },
       "src/third_party/freetype/src": {
         "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git",
-        "rev": "5c79d6cd1ac73d70a55f3d963fb568aa32f6d794",
-        "hash": "sha256-jgR7vaLueKLmRDiCKUltvGto0XVR6f3blVTObbz9NSA="
+        "rev": "891f904e2e7b4289f615598cd4b69832f87d2f3a",
+        "hash": "sha256-DOFkN/P0RARCU0kxB8J2X7UOnogrlBl5asuATzWBc4w="
       },
       "src/third_party/fxdiv/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Maratyszcza/FXdiv.git",
@@ -352,8 +352,8 @@
       },
       "src/third_party/ink/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/ink.git",
-        "rev": "4aa45f40c047ee173dcbf1095ba9353e3308709d",
-        "hash": "sha256-fek0oPnrkT3GRStFozB5gGTRTYz4E0nce3Ra7uynJCY="
+        "rev": "1d5a871aefe0a401685cd4388b9b92f9b1c5cadb",
+        "hash": "sha256-ESmSOE5vdunmGOPwJ2TKIJYMnNyZyXP/0zny4MNbM3Q="
       },
       "src/third_party/emoji-segmenter/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/emoji-segmenter.git",
@@ -362,8 +362,8 @@
       },
       "src/third_party/oak/src": {
         "url": "https://chromium.googlesource.com/external/github.com/project-oak/oak.git",
-        "rev": "d3e0f13998b13628fa8b55be52c9ddf31244668d",
-        "hash": "sha256-1+mLuGlOwdgONpHsMrXbcAdcp0ZacyDrqU4GetGsGMo="
+        "rev": "14031232cec7d3d454e89bbae36404d74abf18dc",
+        "hash": "sha256-07MW//bffdPitD5jhwyqfCND3Hq9iKB7HcMGGZJ6GS4="
       },
       "src/third_party/ots/src": {
         "url": "https://chromium.googlesource.com/external/github.com/khaledhosny/ots.git",
@@ -372,8 +372,8 @@
       },
       "src/third_party/libgav1/src": {
         "url": "https://chromium.googlesource.com/codecs/libgav1.git",
-        "rev": "c1deec657b32b911920c78e078cfd089faa77200",
-        "hash": "sha256-HV9Ob0UywJcJD9+crmPmZmx8rJMomJQU0KZbCxBg5Ww="
+        "rev": "085032331f60c10055d32ab52932bd7bd77e6f53",
+        "hash": "sha256-j8jg/QXZSyDg/sleQMtkwrorz9o+xOrtdO4qMcHsEU4="
       },
       "src/third_party/googletest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/googletest.git",
@@ -387,8 +387,8 @@
       },
       "src/third_party/icu": {
         "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-        "rev": "6ebb40c594776cc2c21ea14df85a2a89a328b364",
-        "hash": "sha256-ySKjLq/G7/BylmdT++OHjO7/nj/sadG/9hMUV2fcIXk="
+        "rev": "19dfb44a62ae60ce6b0060de8c0cef5d5c527177",
+        "hash": "sha256-UMjFhJMAZzC/LQwpSPHkADt0cFObnVRrk2wqyCK+JNQ="
       },
       "src/third_party/nlohmann_json/src": {
         "url": "https://chromium.googlesource.com/external/github.com/nlohmann/json.git",
@@ -407,13 +407,13 @@
       },
       "src/third_party/libFuzzer/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt/lib/fuzzer.git",
-        "rev": "adc3407201e641a73a551d2f1181c684c33eea56",
-        "hash": "sha256-cQSGw02XSIx8CAuDbCjVHHOxdkPsdn4Wkp3vIF9K95k="
+        "rev": "9951014982324338ea932dfdba259aeb1cca70f7",
+        "hash": "sha256-nrYn8GrGeCZtv2aUkx7jjdZftWEdiE8zF0uXLuSxWxQ="
       },
       "src/third_party/fuzztest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git",
-        "rev": "846bda6f291e26b7f8fb33c8de23796129bffd12",
-        "hash": "sha256-2mEp/J/iVSny9K5ZRoB4g137saY+9FrtjwyrS7gsyPg="
+        "rev": "7a8e9056de2a4f745082a4b3861a67ada47ced36",
+        "hash": "sha256-I0rldbb8zbskUiZpIi1UOaBLiwDBuAeHqYeeNdVzpPI="
       },
       "src/third_party/domato/src": {
         "url": "https://chromium.googlesource.com/external/github.com/googleprojectzero/domato.git",
@@ -427,13 +427,13 @@
       },
       "src/third_party/libaom/source/libaom": {
         "url": "https://aomedia.googlesource.com/aom.git",
-        "rev": "023743a7d78d9c7d33390c5c45b35495ea013a21",
-        "hash": "sha256-kl+OQxWi6UULdrWPIkDTCldN6UVb2itE0vTbiKu/QoQ="
+        "rev": "7b6197cb8fdc1ce555a03d23a9d25242c61d38e6",
+        "hash": "sha256-jXOhbe565KA1PMycsN48GP4QzBuvnGtlu7uonGbZUzE="
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
-        "rev": "3da6b895e3ed2084ad9d16c45cb6b4485d680ecb",
-        "hash": "sha256-YEg3e6r2RYMMe/CsxAjtjSUCAFjzZ8CLv45TSPu+oow="
+        "rev": "d25069779cc7258d5f8816d3ca175d463b0b6444",
+        "hash": "sha256-Xn9QTuep5J13ubgPwBwsWGAjq2Bg13mO+Sgm5Ibd4zc="
       },
       "src/third_party/nearby/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/nearby-connections.git",
@@ -522,8 +522,8 @@
       },
       "src/third_party/libphonenumber/src": {
         "url": "https://chromium.googlesource.com/external/libphonenumber.git",
-        "rev": "806ee32e8c8c74ca339d8c91a6d86ef58687c9f4",
-        "hash": "sha256-7vflbieL4irjt4pzkx37/JJekxkwizIEE9WkFIU4qj4="
+        "rev": "0ae309f1940227efe688f5eb1815ef45a6fbee8d",
+        "hash": "sha256-0dOWoIMFjdrz59OnshSk4uDg2AA33ENIdkrlLeqMy2Y="
       },
       "src/third_party/libprotobuf-mutator/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/libprotobuf-mutator.git",
@@ -542,13 +542,13 @@
       },
       "src/third_party/libva-fake-driver/src": {
         "url": "https://chromium.googlesource.com/chromiumos/platform/libva-fake-driver.git",
-        "rev": "a9bcab9cd6b15d4e3634ca44d5e5f7652c612194",
-        "hash": "sha256-em/8rNqwv6szlxyji7mnYr3nObSW/x3OzEEnkiLuqpI="
+        "rev": "04f902b9ba9f8083b19d22e7b55591bbcaae31c0",
+        "hash": "sha256-uPtmHS3r4JHwt9kasXPQSaxVkRbMhGXmY4M5Ku3n8/I="
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "d2413e2ca11039724ca33bb4d661ca2c94cb501e",
-        "hash": "sha256-i52RJ1uRK4fXQ3THqK2oPAwvWZAslzlb5fj7C9KjKzw="
+        "rev": "5e680f30801d03c21078f8c4b772464752516211",
+        "hash": "sha256-KlA3F06KBVkf+KUQlb7/q2FQ4mgRphZKSH4nR+JodMY="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -562,8 +562,8 @@
       },
       "src/third_party/libyuv": {
         "url": "https://chromium.googlesource.com/libyuv/libyuv.git",
-        "rev": "2dd4257364d39c38d79465c4ddc4b93137fe729b",
-        "hash": "sha256-4buYtVyYYk+M5ni3Xz6ibfW47ZQkHJaf+bDoPyDQZnw="
+        "rev": "f1c9b5898619f2ced836030c023249f5a8b189d1",
+        "hash": "sha256-eHKGS5lVlLx4o07OWw63xCOVR78H7j+nt5Tt0cm9gXM="
       },
       "src/third_party/lss": {
         "url": "https://chromium.googlesource.com/linux-syscall-support.git",
@@ -607,8 +607,8 @@
       },
       "src/third_party/openscreen/src": {
         "url": "https://chromium.googlesource.com/openscreen",
-        "rev": "d11342d20e542b48cc63e2d932a273c20cc99820",
-        "hash": "sha256-HFlost2NFzPiSlWMNPEQiSf+UpAddyfv3ssiTXypfeU="
+        "rev": "a515d3a249e7411fa251a27125815a06a2d73862",
+        "hash": "sha256-oQl+bL1fbvr42GqTgNrxNJX8upAFt9Nkn17580CnmfY="
       },
       "src/third_party/openscreen/src/buildtools": {
         "url": "https://chromium.googlesource.com/chromium/src/buildtools",
@@ -627,13 +627,13 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "39f0ed4a657e53ed743a16d10d77dec086a08e03",
-        "hash": "sha256-nhyXgsf+vrrQvXj+xfqMg99IkiK9Y+KFp3HuL/LFbdM="
+        "rev": "2f22dfe030ded6a7666aeea4899d400bd2e338a4",
+        "hash": "sha256-ml8IuU1VmrQ8QeEIupn8JCfFvnwYm25nt/KaX0VRpxA="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
-        "rev": "d10115a34cfa887efd75606c460f541d1b854e23",
-        "hash": "sha256-eafcV53eS9Ldri+Lp6THX/F/ZY21DlrzTGhjinn9LYs="
+        "rev": "403906f4adfbf287a02e5546f8430dcc9d56b649",
+        "hash": "sha256-co2BXwGSloHlAz2BZF3yDmEjfuOtjzFKEAdxTF8w+GE="
       },
       "src/third_party/protobuf-javascript/src": {
         "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript",
@@ -657,8 +657,8 @@
       },
       "src/third_party/pywebsocket3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/GoogleChromeLabs/pywebsocket3.git",
-        "rev": "284690c2a68ca1d4fc766807e00b354afd695897",
-        "hash": "sha256-CaO2ZpMYF21k27pa4XJ8qHdeN0vciWeGCV8ng14lNdE="
+        "rev": "139224e0d71db84fe1922601cb92ec8c8f3885ba",
+        "hash": "sha256-Zctvh8nWzUqNlaqb0MNN/Nbw8W5EOWfdZP6GQwStP8E="
       },
       "src/third_party/re2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/re2.git",
@@ -672,23 +672,23 @@
       },
       "src/third_party/search_engines_data/resources": {
         "url": "https://chromium.googlesource.com/external/search_engines_data.git",
-        "rev": "1d39fffec1e14bf6f430a65b8de65669cb1479e6",
-        "hash": "sha256-Z/ADKjc1w/ejd83WUPu23cCOau3IibkWSev8jn2gaLE="
+        "rev": "5dc9f1afd38a8ac2b26b1972eb4fc1bbd5754e8c",
+        "hash": "sha256-+C9i8ofKLb+kMFISQbpB/+hZuAL1dlrwc4QhlpL9OW8="
       },
       "src/third_party/sframe/src": {
         "url": "https://chromium.googlesource.com/external/github.com/cisco/sframe",
-        "rev": "b14090904433bed0d4ec3f875b9b39f3e0555930",
-        "hash": "sha256-bw+6ycUpnFZJhtXFUzr7XTOljNrs+7oFdVY+LN0Rqek="
+        "rev": "6a37f061f4eda0c6594c91ecf99b5ff498c8c124",
+        "hash": "sha256-hpA4Pw0uOcmAo3T6tg38Xvl5H2KJfRUdncBlLHWgZiE="
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "29ed1e87a0a50f3d8347e988842d9d59e7573efa",
-        "hash": "sha256-K4fY0b3fUVwhix09GLSEIneTOFMAfIH5Ocjsq7lHQdI="
+        "rev": "886e42fda11610a56dd1b22e8697e27f9d1e34f2",
+        "hash": "sha256-DxiY+I/KT48A0b9L0bd6SsGoKDfoNeaqe3n+6yjxrVQ="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
-        "rev": "0ff96f7835817a27d0487325b6c16033e2992eb5",
-        "hash": "sha256-OgZQwkQcVgRMf62ROGuY+3zQhBoWuUSP4naTmSKdq8s="
+        "rev": "07bb4de10a63e8cc2e1724865454eba635742383",
+        "hash": "sha256-xGLjpOYy8Guz+nHoR/DYFPg6rg5m72M/sCmNXCvsGuQ="
       },
       "src/third_party/snappy/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/snappy.git",
@@ -702,8 +702,8 @@
       },
       "src/third_party/swiftshader": {
         "url": "https://swiftshader.googlesource.com/SwiftShader.git",
-        "rev": "5b0479bd2d15058aaa9eb490e364f920ff824a8c",
-        "hash": "sha256-Sh37PDWiFRb2+ffSgapeZK6nPx9+cOl1U8hYuwNUXOA="
+        "rev": "1e80438d2b93ef36a7c05f8d2b81233bac0e3d16",
+        "hash": "sha256-RGzptM7BlGbMEnvlf7ZEVKaXorch+aChrZt+PneXueA="
       },
       "src/third_party/text-fragments-polyfill/src": {
         "url": "https://chromium.googlesource.com/external/github.com/GoogleChromeLabs/text-fragments-polyfill.git",
@@ -712,23 +712,23 @@
       },
       "src/third_party/tflite/src": {
         "url": "https://chromium.googlesource.com/external/github.com/tensorflow/tensorflow.git",
-        "rev": "bf3e7d28d4e95c73044c538381235758004ed18c",
-        "hash": "sha256-RvP4aJ1QULi/YJTiEVRbElnmOGDlKr46BTDXh3OZs2o="
+        "rev": "9edd58f895c58c3db484a9e39ab2e953baca4bca",
+        "hash": "sha256-iDLShSiKMXf2bQoMS4BXEj6Z1lMMvSjcnKzBJqzEQ2I="
       },
       "src/third_party/litert/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/LiteRT.git",
-        "rev": "e0dbf4d47f2e50652496479bd3bca678231b2062",
-        "hash": "sha256-rP8LtK/DPS6mrTCtx9ktFrIV5PrLqSXzRpH3kNeL2a8="
+        "rev": "4dac1538b76bc20bb7f2ba314bcc89dc57c0ee2b",
+        "hash": "sha256-BEjQKsj75hgC/UrtfPDk0H6b5DGjtUY7XOLx+nalOkU="
       },
       "src/third_party/vulkan-deps": {
         "url": "https://chromium.googlesource.com/vulkan-deps",
-        "rev": "634fe15e4d1e699cf3b0516a33d4148a45607870",
-        "hash": "sha256-qi4lpjU+9TvW49pfjZ/pCmBqd2qgS29OS8qAd9vUEWo="
+        "rev": "f86e6c66b639c9a6b24640218931d30a9b0f1e3e",
+        "hash": "sha256-nYDjQcfX7q7YvAjphF3j0c6d4qOK8eZPBbFN7kyCq68="
       },
       "src/third_party/glslang/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/glslang",
-        "rev": "0f99286a3542c19097ea807f751342a89ab11e04",
-        "hash": "sha256-phPVAg9tV4J9sMLJFo4AuhR2UQSd1aCuCqlwsyA5Vcs="
+        "rev": "2ff6f609379ce43c4291c732cf6a19dd2461a680",
+        "hash": "sha256-sctbgPFzMiIrsQ4f2NxesGd57U5IxU3cHUnUtGi9+Wk="
       },
       "src/third_party/spirv-cross/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
@@ -737,38 +737,38 @@
       },
       "src/third_party/spirv-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Headers",
-        "rev": "04fd3caa1e8267e4d95c806cad901181728e1006",
-        "hash": "sha256-RFOwYoGsiGKwUWQqhq2cruLM5oZZPALShn2cR7aUwGw="
+        "rev": "cb42dec3830d3ac67fa449ecdc0c0f73d5e74498",
+        "hash": "sha256-hZ2+H9M55rdvu/MZrrOsZCUXDWbLMDMHyUjDWz/1L7I="
       },
       "src/third_party/spirv-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Tools",
-        "rev": "d6f63db7031c181c146963206da772445704d5a0",
-        "hash": "sha256-EKS63T3wA5SyGmFrjAX2tDeRmE0kQEj9uYN9CbMIijE="
+        "rev": "1d0401cd2b68ae34cda9ff625bedd1be4ed6214a",
+        "hash": "sha256-4kbPbbhTk5Ao6HBiCmEn7LBk1/3Yv2Hqp4HzNA1NbgY="
       },
       "src/third_party/vulkan-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Headers",
-        "rev": "ee2ec5fd83dafce291024683b50dc89219333076",
-        "hash": "sha256-MrmEQKm5S1VQ827tPAOthD/zUfF5dpXRfHVEsRLOTfM="
+        "rev": "3c65a01745e4a1134d32b9c2c456472212dba16d",
+        "hash": "sha256-KElTEUIu/bhaJOQ77dd7Oyf6VY2td3B8Z6Xs6WJjb94="
       },
       "src/third_party/vulkan-loader/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Loader",
-        "rev": "bde79ad2dd832db9180c4a6eca2e84ceb12b1bb0",
-        "hash": "sha256-uSLjQvfZ3uPSsIoiX5f+l79ZmPjmLhoR9YRfnealDWM="
+        "rev": "3270cf8a1349306f0ddee1b500ee2b0d552e1c82",
+        "hash": "sha256-y269aTRmogCIE3NR09HeVApuQdOSuQ4G/NuNhHcKbr8="
       },
       "src/third_party/vulkan-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Tools",
-        "rev": "462d9819e5953e064e1dcdc04d3edc5fc6bc9431",
-        "hash": "sha256-/VHOcuHXW7XkGG7ywBROFj6V/gNQJhawFT8v1gRY8mk="
+        "rev": "69ca4d4b6590ab32e7a398725bfc90f81e6338e6",
+        "hash": "sha256-3bbejjXeao9UeqTeZVWYSuN2iJF2LOohSfk36JXKuqY="
       },
       "src/third_party/vulkan-utility-libraries/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Utility-Libraries",
-        "rev": "930a38bce146cf85c5bd7cb00fa33a66c640c0c6",
-        "hash": "sha256-HP61lk+zBbuRlP2hDZy0aBQW5N1elhKv/RXw32BK2s4="
+        "rev": "666fdaa0f87b9d49ae576473227b4b4cf428ba7e",
+        "hash": "sha256-1Ov/gLfivOcYVuS7WEFzebRsFpERgBhJl0hgstR0l/k="
       },
       "src/third_party/vulkan-validation-layers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-ValidationLayers",
-        "rev": "e59427bc03981779b8a153e6cd84ea2b1d6bf087",
-        "hash": "sha256-56+dqNQaQPq7VzppDMZ1AdRNL3y7xQvr/JNhQZ3tVMs="
+        "rev": "b0688753f1fc04a382ef0fd8c46ecb5a7c91486c",
+        "hash": "sha256-eG+btKij7W9+o4fBO1SvVwYq8STHfNh9LFdbmHziv2Q="
       },
       "src/third_party/vulkan_memory_allocator": {
         "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator.git",
@@ -802,28 +802,28 @@
       },
       "src/third_party/webgl/src": {
         "url": "https://chromium.googlesource.com/external/khronosgroup/webgl.git",
-        "rev": "064aaf18207438d4f6dd10c98b02b25778257b7f",
-        "hash": "sha256-1B0qHufnOreV7z6TAQggfX5l8TeLq2NgQg0a5Cr0Q3M="
+        "rev": "714857a28445e8f5d8d6ae1c78498578009534d8",
+        "hash": "sha256-XGWi1Xgji9JzZJPpzJzsraNvlg7+Oq5qiSSh7kNRER0="
       },
       "src/third_party/webgpu-cts/src": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts.git",
-        "rev": "32cc9f03ad14135b5f6f833dba83e7e80edc256f",
-        "hash": "sha256-zDptR7qskhiSag5Q1lOQCGj9lrFwyC56BxCiONXP+C8="
+        "rev": "a5e5d7440fa036b74ea13c3c5cb6b618a3c884e9",
+        "hash": "sha256-+v0syXRVf0r95640qen3S9YlhJkCLR+Imxe149hiNLE="
       },
       "src/third_party/webpagereplay": {
         "url": "https://chromium.googlesource.com/webpagereplay.git",
-        "rev": "b2b856131e36c99e9de9c419fe8ca02f857082ba",
-        "hash": "sha256-+hcaP7C5Eh3SLl5B8mRgOVdM/tvnFnb/oqUIWPoe0NA="
+        "rev": "219ee9a2bb0d0d1440832a0e1d44716833da1ff3",
+        "hash": "sha256-FfLmfG7nUPmiczWYgyu63n7vOuFOi4OjMT9w9igyWFw="
       },
       "src/third_party/webpagereplay/third_party/clang-format/script": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git",
-        "rev": "70510081984cfcdb14a15b3e08dfe9776dc7ed37",
-        "hash": "sha256-IC5Dy3elgEezXmRyDbafx5i+V9wiDLMmnpi7O7BucdE="
+        "rev": "9f796802e5d633c96dbe97e0b6683d5e62594f9f",
+        "hash": "sha256-7GQFeCa90PeDqckTqxUfPTL2bQfrEZR75MMwSpKiOHk="
       },
       "src/third_party/webrtc": {
         "url": "https://webrtc.googlesource.com/src.git",
-        "rev": "5bd86a2f17a35dfc986b87d058f511e45805bd1d",
-        "hash": "sha256-AkUe7F7hPHX7GasUB6k1srcbBAAwSfouhxmDtJcASbY="
+        "rev": "ce13eaa8e5750b09c46b088a35d74bdadbac25dc",
+        "hash": "sha256-4CGVEkwY8tqnQ9f9vmvZ7Lk0GkxxoN/j/e7PG6V8Kro="
       },
       "src/third_party/wuffs/src": {
         "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
@@ -837,13 +837,13 @@
       },
       "src/third_party/xnnpack/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/XNNPACK.git",
-        "rev": "3c4596adb505f51c042ee14e76731b9004524b1a",
-        "hash": "sha256-XjzaoVzAx7oqmAgt7TSEMHetMb4Ke2mxJTXTekycff4="
+        "rev": "b6d54fe94520ee6e1181ca1b402f71dbb5d50efa",
+        "hash": "sha256-Xh/g0k4XcxH8F32n+AcACS0eXhmeEc3oMSuxqjx2+7w="
       },
       "src/third_party/libei/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/libinput/libei.git",
-        "rev": "401ed364fd68a81988d0fd1234358dda1262e5f0",
-        "hash": "sha256-Rxef9D8JLJcCU0MgE4OPWUQya7Ax6T+CRl804F5rx5g="
+        "rev": "a9bf31da06f06bfce73702191c3db93aae289459",
+        "hash": "sha256-QMupuSKRJjEhHm6Jm/Jfz5+rrLgv/utSu8OrBfVX/3w="
       },
       "src/third_party/zstd/src": {
         "url": "https://chromium.googlesource.com/external/github.com/facebook/zstd.git",
@@ -852,13 +852,13 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "712e1808de2d7416f1276d0deb1ee4ac978132b8",
-        "hash": "sha256-1r3J/X5zIEBcLwqVF8sA/I7ULI/N2waub2gcSITqwkw="
+        "rev": "392e44423f46d75904da712fadea4c7d5d97967f",
+        "hash": "sha256-1sP1YRGIBDunaLGDD33K7FRhYz82tTeICEBB6XLwGig="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
-        "rev": "b61aca5681312269c2a2bb46ceb6b6f65fdd94dd",
-        "hash": "sha256-53SK4bFxeHaGI8ljM1yzAFW4FAxOPWmugKU+MX4C6Hc="
+        "rev": "865684c4f7092e4ab05adcd3fcf068672ff28d27",
+        "hash": "sha256-cZ6Jwjy+nwrU4qE+D85jq01mxPNuvbszjIU2Pd4LktI="
       }
     }
   },
