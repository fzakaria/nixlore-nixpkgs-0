From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromium,chromedriver: 158.0.8127.107 -> 159.0.8154.58
Date: Wed, 09 Dec 2026 00:22:47 +0000
Message-ID: <599647.patch.b8eb91c4d768@nixpkgs.nixlore.dev>
In-Reply-To: <599647@nixpkgs.nixlore.dev>
References: <599647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599647/commits/b8eb91c4d7688cdd53cce8dc12d506b64838e4e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop_01009249016.html

This update includes 273 security fixes.

(cherry picked from commit 0de60eb927a0f6ef82e57275ae1ad1b89ce2a8b3)
---
 .../networking/browsers/chromium/common.nix   |  30 ++
 .../networking/browsers/chromium/info.json    | 324 +++++++++---------
 2 files changed, 187 insertions(+), 167 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index a69f38f21866..6befa2307aa7 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -239,6 +239,12 @@ let
         hash = "sha256-0I3zO0Kit6Cu2AuEXJ7Gr1wa5tVlvS+b8kw3NUBfvns=";
         cargoHash = "sha256-yp57PHbCMy4YDXfsqdt9ZPSL5ZDYylM2DQxQYJng7fA=";
       };
+      "159" = {
+        version = "0-unstable-2026-11-04";
+        rev = "6cdbd6b427cbaf539e32c84d8df42a4830981304";
+        hash = "sha256-JTs4owGd6Jo8EjRQKubPsf7N4mGypzx1ZLw61BoZI+0=";
+        cargoHash = "sha256-TB9WL5dylPrXH8yRHGLi/CuS8fPTA04qyRIhR2il0A0=";
+      };
     }
     .${lib.versions.major upstream-info.version};
 
@@ -908,6 +914,30 @@ let
         revert = true;
         hash = "sha256-Dip5axpXSJbdGmtS7t81nLCvjRPBSkAuJA4Lo6MFKLw=";
       })
+    ]
+    ++ lib.optionals (versionRange "159" "160") [
+      # ERROR Unresolved dependencies.
+      # //chrome/browser/vr:xr_browser_tests_vr_required(//build/toolchain/linux/unbundle:default)
+      #   needs //device/vr:openxr_data(//build/toolchain/linux/unbundle:default)
+      (fetchpatch {
+        name = "chromium-159-backport-vr-Guard-device-vr-openxr_data-dep-with-enable_openxr.patch";
+        # https://chromium-review.googlesource.com/c/chromium/src/+/8846136
+        url = "https://chromium.googlesource.com/chromium/src/+/0f6843da2e00af0250bfebe50e83718108c9046b^!?format=TEXT";
+        decode = "base64 -d";
+        hash = "sha256-U+2qDI9CQqMPmxLmCwWfNWpN3zDksVNWUPu5MVRI0hg=";
+      })
+    ]
+    ++ lib.optionals (chromiumVersionAtLeast "159" && lib.versionOlder llvmVersion "24") [
+      # error: invalid value 'typefunchashpointersplit' in '-falloc-token-mode=typefunchashpointersplit'
+      (fetchpatch {
+        name = "chromium-159-revert-PA-Introduce-Clang-AllocToken-s-TypeFuncHash-mode.patch";
+        # https://chromium-review.googlesource.com/c/chromium/src/+/8603136
+        url = "https://chromium.googlesource.com/chromium/src/+/ae0b25bdd57f2ede7e51fe9d6eef2c4ab39f466e^!?format=TEXT";
+        decode = "base64 -d";
+        revert = true;
+        includes = [ "build/config/sanitizers/BUILD.gn" ];
+        hash = "sha256-CY1V4GpwKxjyQHqa0bEzlnDBrBhTgciSj08vN4uVMxc=";
+      })
     ];
 
     postPatch =
diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 250692caadfa..fa3b95429e71 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,49 +1,49 @@
 {
   "chromium": {
-    "version": "158.0.8127.107",
+    "version": "159.0.8154.58",
     "chromedriver": {
-      "version": "158.0.8127.108",
-      "hash_darwin": "sha256-tzKszy3PLUq9yTQq/nDJK8ZQugIptR/VE4lfltF843M=",
-      "hash_darwin_aarch64": "sha256-8FcgssjlwwJtwH5WdcounJh7UdS7SioQoEanByzx66M="
+      "version": "159.0.8154.59",
+      "hash_darwin": "sha256-XrD/RSkPjgQswNUc8FYyDRCK6GjOQsV4RmckndCN0zU=",
+      "hash_darwin_aarch64": "sha256-KElPkcLi8bQisRvifVTLUmqElYr2WlQMlOXStlc2gS4="
     },
     "deps": {
       "depot_tools": {
-        "rev": "b86fc981b72ab966f8260f73b4eca600b3b12677",
-        "hash": "sha256-RzxwX2jidFvACt8j0lnmaD1V/nIqoHraw3c0sSShPRs="
+        "rev": "c4cdaeebba9b9ed92d041997317ffdbd042158ac",
+        "hash": "sha256-TRj3+bRTyxCMDRRdL71P0gNhoVzkxmaMWpDK2F+AU2U="
       },
       "gn": {
-        "version": "0-unstable-2026-10-23",
-        "rev": "938087829fcbcc8fd87835ee301dd522c7637685",
-        "hash": "sha256-KF8o+xqqQOeATs30Ln6+FXS800IQcGawP3XCXy7xfw8="
+        "version": "0-unstable-2026-11-06",
+        "rev": "4df39f484f1f49f5c7f6264adc88d27811cb7b00",
+        "hash": "sha256-nNCLvBf3YU1axEWxRYLR2pcpzB/O1VZKcC0yTK4eHRs="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "03768130ff041b65ae5b9ec12e4f1902756ffb44",
-        "hash": "sha256-TagUdNe1k4WfTs3lJpwUHsme1UHusH8EvgHJDQ6UUu4=",
+        "rev": "dddaafb376caed960222ec039fe068737c3bb2db",
+        "hash": "sha256-PohUP4u31NG7F/5NzVVA793TEz0esDNr5dOuiJ6tHmA=",
         "postFetch": "find $out/third_party/blink/{manual_tests,perf_tests,tools,web_tests} $out/{chrome,chrome/updater,media,components,content}/test/data $out/third_party/sqlite/fuzz $out/tools/perf/testdata -type f ! -regex '.*\\.\\(gn\\|gni\\|grd\\|grdp\\|pydeps\\)$' -delete"
       },
       "src/third_party/clang-format/script": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git",
-        "rev": "9f796802e5d633c96dbe97e0b6683d5e62594f9f",
-        "hash": "sha256-7GQFeCa90PeDqckTqxUfPTL2bQfrEZR75MMwSpKiOHk="
+        "rev": "a5bc718d465e842f6e637749a718748284b5ef80",
+        "hash": "sha256-oCcs42vGbqeBEDYUxPHuLoOicYX1XSKky6Tb/NldWq8="
       },
       "src/third_party/compiler-rt/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt.git",
-        "rev": "b8403c8cb61be59a519c3cf63217190c414bdf07",
-        "hash": "sha256-1/vHbrhvo/WhQDfmvQjqZ3UjaNjjJN8288wThilgACY="
+        "rev": "b4a6f558b5de38b73a51119d162178fe5ad98180",
+        "hash": "sha256-g3HNZZmdIgf0XOZnZCJt0lbTeN/pyYtUkDpjfZEaqU8="
       },
       "src/third_party/libc++/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git",
-        "rev": "9ba7713d3a0f1e179904c984bb626748b15e57d6",
-        "hash": "sha256-7AmayBfUB8v6DhBSsh36Mvbli8rf1EWqaOQKxo2rGGw="
+        "rev": "def01bd012f56d2fd8f5e2dc75dc28a846ab9cdb",
+        "hash": "sha256-eys8KfQs/dg/dTyf0xduoGMTfXsxezou+t+4ul/5hDI="
       },
       "src/third_party/libc++abi/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git",
-        "rev": "440f88852530ac197479edb1463dda1916692cce",
-        "hash": "sha256-njnKWqhMUSdANq+AE2evZhI/gSTj1c0kzqbKc5eCPJg="
+        "rev": "de3f73284c8614bb9408e45d70649f8e7933172e",
+        "hash": "sha256-+yQus2y6+5APU74DaUz5tHUUEaEKWSFc01U1JJjrB4k="
       },
       "src/third_party/libunwind/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git",
@@ -52,8 +52,8 @@
       },
       "src/third_party/llvm-libc/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git",
-        "rev": "567c143bea85f11d15702a120561a8e51f46f02c",
-        "hash": "sha256-02A4c5JDvbHS6S3aX8vFN5yKZbTD8E0uX4+W+oFLepc="
+        "rev": "885e2a900ba002ef0ba7b4757da90b0f3aa309e8",
+        "hash": "sha256-l6O4ePoDD+9m3g4stE3gSrZTbCaIu6nKUSQnMNL+6zI="
       },
       "src/chrome/test/data/perf/canvas_bench": {
         "url": "https://chromium.googlesource.com/chromium/canvas_bench.git",
@@ -72,8 +72,8 @@
       },
       "src/docs/website": {
         "url": "https://chromium.googlesource.com/website.git",
-        "rev": "47ee94275c3b0ad9a38c6724bd11eefba4b616ba",
-        "hash": "sha256-aRKNV9hlyh7HPEvd4z5sK/7f+7mmuvTMdVmDCgcMqls="
+        "rev": "d8303f620f61ba5c155466d46501d1c3e096c699",
+        "hash": "sha256-BCupepUdAQbKarQ+K7zPJ2XjJuSxzA9P8qCLZecL0gk="
       },
       "src/media/cdm/api": {
         "url": "https://chromium.googlesource.com/chromium/cdm.git",
@@ -82,8 +82,8 @@
       },
       "src/net/third_party/quiche/src": {
         "url": "https://quiche.googlesource.com/quiche.git",
-        "rev": "132bfd90ea370faeacee616c70d10210bb12ba66",
-        "hash": "sha256-eeerNX4mS4UIHKAXm7mmvv+CXsyEp6Df8o9sAjs5d7E="
+        "rev": "ac027f3065b8dcdf268386040785a5dc759f79a9",
+        "hash": "sha256-hn0BNxEIDdgOxUpJSKpO+6DrpOe3U6RiKZTlrEtZ05c="
       },
       "src/testing/libfuzzer/fuzzers/wasm_corpus": {
         "url": "https://chromium.googlesource.com/v8/fuzzer_wasm_corpus.git",
@@ -92,18 +92,18 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "5325970247c108762b103c803fda46d81ce23c67",
-        "hash": "sha256-VYCtqGQf4AUK8yt9CpBkKuX3Pf+WzBMtUfGR6ls9kXs="
+        "rev": "2ec7b6db14f29fe82a4e69f8037811717b9cd92f",
+        "hash": "sha256-SXf5mv94n83Seu2avoK2NxwVtkbYOHa7Cb2Xq+rZ7GA="
       },
       "src/third_party/angle/third_party/rapidjson/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Tencent/rapidjson",
-        "rev": "24b5e7a8b27f42fa16b96fc70aade9106cf7102f",
-        "hash": "sha256-oHHLYRDMb7Y/k0CwsdsxPC5lglr2IChQi0AiOMiFn78="
+        "rev": "297637bc0a0f00dc504dbc1a47ebdaa577f8ae19",
+        "hash": "sha256-VW7nkgByMJseWWPsSklzdtUiX0tPVWfLj1Tr3x11TT4="
       },
       "src/third_party/angle/third_party/VK-GL-CTS/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/VK-GL-CTS",
-        "rev": "83573e36d58c26af63c5de1dcd03a907f4e79f2c",
-        "hash": "sha256-263TVUMP4q9OlfiMZ2jWIeKTxWLr6uFEjHD8IzbrtbA="
+        "rev": "dc51d716a70671743b3d339ca283cc66d0e33ec4",
+        "hash": "sha256-u2klJMVaW/bX7BlAmKnILSZx9M0skLBVnGq02064UCA="
       },
       "src/third_party/anonymous_tokens/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/anonymous-tokens.git",
@@ -122,13 +122,13 @@
       },
       "src/third_party/dav1d/libdav1d": {
         "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git",
-        "rev": "9433da2daa61bf7029a52b84bafa5daf59cdcc9d",
-        "hash": "sha256-2TBK+RRM4rDaJpDzYDXfZSQEJzNJjmng58bIFf+bxCc="
+        "rev": "4e3ab21fbbf84a4bd283ea27f96287fcd7c228c1",
+        "hash": "sha256-E8N8ELNkX8heIPkz9reVJQpFG/R2+tJdC5NMBctSfW4="
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "e522a029d42b98403ca6d1979e8c6607ed61b12a",
-        "hash": "sha256-0Q9H1YvEGWSt3QkL1ibSKchNgAEhkPaAWuQCEB7FjuI="
+        "rev": "8630c3c627c4b76719efac8be0824cb43b26d1c3",
+        "hash": "sha256-bwrXYFi1N2JxKCOadPVu/2okjeADwt1QzykmA6BZcEA="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -137,8 +137,8 @@
       },
       "src/third_party/dawn/third_party/directx-shader-compiler/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler",
-        "rev": "08994f26f78a49a5a293027c5a07bedd9b6f0ea6",
-        "hash": "sha256-dA56bitDmrnnmRSQvwILBq4T2UMJ8Ntvfh1pSnj3o2I="
+        "rev": "189726d8834fb390320dfbc4749d0c64a0e89e83",
+        "hash": "sha256-2rSU+PU5OGutC1cpJ2b0TY5wsUgSc7ikfOVJhzZU3go="
       },
       "src/third_party/dawn/third_party/directx-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectX-Headers",
@@ -152,13 +152,13 @@
       },
       "src/third_party/dawn/third_party/EGL-Registry/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/EGL-Registry",
-        "rev": "e964211ff5f7c2bcada786954a16d5b813379395",
-        "hash": "sha256-nbpfp2gMjhVwNmDvhyuIkkWmQFxseK8soKzvveuPm54="
+        "rev": "8e56e86e65687697ef54114cdb1afabdfac756bf",
+        "hash": "sha256-C4/fEt4YywiHPgE3gcSsDBJ862HMVokIdRq0EqNTOPs="
       },
       "src/third_party/dawn/third_party/webgpu-cts": {
         "url": "https://chromium.googlesource.com/external/github.com/gpuweb/cts",
-        "rev": "cc11994e92512d0a3715e9d28876ec48accb971a",
-        "hash": "sha256-+ikxnPBYDEBITYPaybQCowre+eDVKxrQnbImjUTCqWo="
+        "rev": "d116bcccd1833369fa3715a6df503c0dd9b0d7fa",
+        "hash": "sha256-wUROr9e++Pxenv6XvjYL8KJoBagmrz0KsOtLZemZpQc="
       },
       "src/third_party/dawn/third_party/webgpu-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webgpu-native/webgpu-headers",
@@ -192,8 +192,8 @@
       },
       "src/third_party/boringssl/src": {
         "url": "https://boringssl.googlesource.com/boringssl.git",
-        "rev": "ea9f3a34c3977144c45d272be81842fd891a0bdb",
-        "hash": "sha256-8AgpWzLrKA1kFT/2g6dCyzdOwdbwJ9JWtYf7b+cf6Ck="
+        "rev": "7968531b8f882e3ab4c38fac8d8674231f40442e",
+        "hash": "sha256-kFIDq2VWmA9de/XEczRBcbSLNQqdGCSjYQRCT6U6i0o="
       },
       "src/third_party/breakpad/breakpad": {
         "url": "https://chromium.googlesource.com/breakpad/breakpad.git",
@@ -207,8 +207,8 @@
       },
       "src/third_party/catapult": {
         "url": "https://chromium.googlesource.com/catapult.git",
-        "rev": "4a6f0659c26fc478756e83f0d007b91ca5f6d36f",
-        "hash": "sha256-+j6yssHKMRr0pNla/t+bRPVyqQ9AujQFc9TSUzP2Bk8="
+        "rev": "41561ed5d95bf57917114f37e1523b33c4e031f1",
+        "hash": "sha256-3ZlgbehKGsRmGFwCbRGGVr3J+bcQcBOpmZL1D1fjswk="
       },
       "src/third_party/ced/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git",
@@ -232,8 +232,8 @@
       },
       "src/third_party/cpuinfo/src": {
         "url": "https://chromium.googlesource.com/external/github.com/pytorch/cpuinfo.git",
-        "rev": "66ee79c038d70dad9f08705b2c9b3e58f6d8f512",
-        "hash": "sha256-A+kTj3GthwmO2kKeG3gG/zjvvt45OmuEvAtRLzwfEyM="
+        "rev": "731932997e55e84900e6f95aefb6edd167b0edcc",
+        "hash": "sha256-BfndQo6FTnCHDhrV5qW6rmej9/ImEpIqrWNUXCDXSao="
       },
       "src/third_party/crc32c/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/crc32c.git",
@@ -242,38 +242,33 @@
       },
       "src/third_party/cros_system_api": {
         "url": "https://chromium.googlesource.com/chromiumos/platform2/system_api.git",
-        "rev": "003766e04c2518357425077e1e1d0ef8e12bf306",
-        "hash": "sha256-n97nx3eMEs+tNY0INhYXi/7JCgQVJBfi9f788qHwVLs="
+        "rev": "1556097473d3393c505df291e62a80d0dc1d5949",
+        "hash": "sha256-lzjKoWJmR/R4JemP8kcK051IxE6Ra+FOzNqypPuKbOM="
       },
       "src/third_party/crossbench": {
         "url": "https://chromium.googlesource.com/crossbench.git",
-        "rev": "4e3359f5fdee4d0abaf5425096812e8be613e505",
-        "hash": "sha256-IMkchhPRBwULvEVTNf45/lEGIWoXJh9D4BHUcFEueHY="
+        "rev": "9c8fdc904db8dac9c5d91ba3e7758a44bf07add7",
+        "hash": "sha256-Q691M3eX2VSDffpHgwflkPlYJVIBqylmzpQW25q/X1I="
       },
       "src/third_party/crossbench-web-tests": {
         "url": "https://chromium.googlesource.com/chromium/web-tests.git",
-        "rev": "e0202531507cbca798946c6f0daa869fb3e2c9cc",
-        "hash": "sha256-gQGZZ/F1HLgv1OSJaxpVGulWMl6IzYvyrodEzXKLB84="
+        "rev": "41aa922b8818757d52e50e37e7f27fbfd116c566",
+        "hash": "sha256-ekq5WMYDREXpPpk3vOXyNBqJnrJHwyWFFIuQ9zuMJMc="
       },
       "src/third_party/depot_tools": {
         "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git",
-        "rev": "b86fc981b72ab966f8260f73b4eca600b3b12677",
-        "hash": "sha256-RzxwX2jidFvACt8j0lnmaD1V/nIqoHraw3c0sSShPRs="
+        "rev": "c4cdaeebba9b9ed92d041997317ffdbd042158ac",
+        "hash": "sha256-TRj3+bRTyxCMDRRdL71P0gNhoVzkxmaMWpDK2F+AU2U="
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "42cb92fdc3b3ef7af0b2f07ad232c9439f2fa7bf",
-        "hash": "sha256-pLAmq1kIbZnQWjFmyHQ49f/lQUEZuO3e3jrLR6+/qzo="
-      },
-      "src/third_party/dom_distiller_js/dist": {
-        "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
-        "rev": "015cda307cf81e293889c0887cffff4f0aa090ce",
-        "hash": "sha256-rugOr3rlrU2itym1s6SeKmqCfkmFL915yQkoUxce5Yc="
+        "rev": "40da9a2f224cd64c35cc55d804891e70885339ba",
+        "hash": "sha256-by5cGPp0B03sQL3kU+GpxjyxjaM0gjzmi903w5G/I9M="
       },
       "src/third_party/ds_store/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/ds_store.git",
-        "rev": "3a85d45dbb9dc08a6d74770010e5053e0561e538",
-        "hash": "sha256-Fso2CC8nW2xI5M3meLdcjHfrPKk2TthkAxUMYZZ1BJ4="
+        "rev": "7cf6d586e4aee8a35f12e1136d6956a334ec7301",
+        "hash": "sha256-+7LWzj84MXCfEuYf9JvL7ducAimjmAtw8yn38pvWMks="
       },
       "src/third_party/dragonbox/src": {
         "url": "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox.git",
@@ -282,8 +277,8 @@
       },
       "src/third_party/eigen3/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.com/libeigen/eigen.git",
-        "rev": "7177d997a36148ac1cecb26e3cda8fa0ef35711e",
-        "hash": "sha256-2TaKt/LHZYjANQxi4/85k+aKf1z5O1oC6X3+pbgbzIg="
+        "rev": "7f34b4ed8f5c8befdb2556b9803d6cfa86fee5c5",
+        "hash": "sha256-qjY7inuryAfBsvQXIPhR33Q+Aki1nepkodeqVLN/Ruk="
       },
       "src/third_party/farmhash/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/farmhash.git",
@@ -292,18 +287,18 @@
       },
       "src/third_party/fast_float/src": {
         "url": "https://chromium.googlesource.com/external/github.com/fastfloat/fast_float.git",
-        "rev": "42f254836ee416ffcf2f4e6576260003ac33d48c",
-        "hash": "sha256-HnxLKPATEMGZoUvsbtEv/inmQr4AzwWfChP3UDDeUJA="
+        "rev": "dbeabeeb3e6791cb96994c2a7a084c36e62ccfb2",
+        "hash": "sha256-6ugcfxXUk+8+YER3kBGE1Xz0a85rl2MTBUzvlsIJlBI="
       },
       "src/third_party/federated_compute/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-parfait/federated-compute.git",
-        "rev": "a9d5262aa05a4b1ff3c23697d644023c5d913840",
-        "hash": "sha256-+2JqHj+wPdK6Co84iUnwjRBRmr8xolxsrcAknuZdY9g="
+        "rev": "84ee1e5e8102b9dbcc700a738428342b85e05df0",
+        "hash": "sha256-aike8I8PYIk/P/Vc99GbqkbLhCXWwsG5WXiGlD+suxc="
       },
       "src/third_party/ffmpeg": {
         "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git",
-        "rev": "42a2a7a2b2ceb0b1554af1e99a8cdaae189404bb",
-        "hash": "sha256-B6gs5OsRwXwpyP/w2X049+2PazCMB/JjwWEP145wy4U="
+        "rev": "50888952b9399d6f95316f19916d1a8ba31765d5",
+        "hash": "sha256-+oEBChSdxKBi4F6sjZOwK/dGktwxMzOv5SgF+FQzCIA="
       },
       "src/third_party/flac": {
         "url": "https://chromium.googlesource.com/chromium/deps/flac.git",
@@ -342,13 +337,13 @@
       },
       "src/third_party/harfbuzz/src": {
         "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git",
-        "rev": "12ee77ee00514c442bcd28f9aa9d56b708c37382",
-        "hash": "sha256-TPWKUApcxKnbFZmx0XjZeXEqVYWKWruF/MPYydKjKDQ="
+        "rev": "316e8022228475d7cf35c2b08f6acd5ebf93da57",
+        "hash": "sha256-G72GzI2Yp/2XPUjLZJ8dT5XWQMvu9ItNX+CgtcHNxEQ="
       },
       "src/third_party/ink/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/ink.git",
-        "rev": "b6def591a73a6aa0ffce1e58dc69b39de31484ba",
-        "hash": "sha256-I6JGQQrInctpHXHot/92gxUSbe9EPDbkAAFdEdxgsGY="
+        "rev": "bbbdbe3be2cf7717e88c6384689bfd698c3a9b46",
+        "hash": "sha256-h1HYGO+z+avD2mYcCTC2zHSh5Da+I5QQBiy/R+GIl8w="
       },
       "src/third_party/emoji-segmenter/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/emoji-segmenter.git",
@@ -357,8 +352,8 @@
       },
       "src/third_party/oak/src": {
         "url": "https://chromium.googlesource.com/external/github.com/project-oak/oak.git",
-        "rev": "8288b8006066499d95c370498da9bb04348914f3",
-        "hash": "sha256-vB4W/0j4nDM0ra7wjcd3PGa5AT/eKreWw4myCOi/v7Q="
+        "rev": "5e3b64f6ac085e32e9c06b4ca2085a0f5dfa9896",
+        "hash": "sha256-dwiar9oGehRxUzHAGpRsaqa91ikD+zkccXRxHZ1xU98="
       },
       "src/third_party/ots/src": {
         "url": "https://chromium.googlesource.com/external/github.com/khaledhosny/ots.git",
@@ -367,23 +362,23 @@
       },
       "src/third_party/libgav1/src": {
         "url": "https://chromium.googlesource.com/codecs/libgav1.git",
-        "rev": "c3c824dcc1b907eed484f88ca7af21c743d27494",
-        "hash": "sha256-jm7cvHavU/j6EYDDI9Cfli8yP9ZT6p/BCVqnmbCwl5g="
+        "rev": "4ad433700e5d7c45df3d6146b7c92c8945c19e64",
+        "hash": "sha256-h82xRKLYLRfWongt3bEjGteBXUWnUMyvtGITZAXS7cc="
       },
       "src/third_party/googletest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/googletest.git",
-        "rev": "0b656495436f57212be8700794a3d5fb14000c5f",
-        "hash": "sha256-tApQZuyf9OBIeLirYc/woWq61jHSRjRxp9Eo971miHw="
+        "rev": "6450691fd7d07ef932582206fbafb1a513927e08",
+        "hash": "sha256-1nq5BfYLLQ3SoaunT4eq85OQLHeTfBHtB2y5UYLHJPo="
       },
       "src/third_party/hunspell_dictionaries": {
         "url": "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries.git",
-        "rev": "eb106bd524eea61487644fffeec0d229fa41791a",
-        "hash": "sha256-wrO6UES61TCogLKtGo7cGFi8aXByL16Mng7TpoD0n5A="
+        "rev": "00f6e69c905b30fdf701cdcef6a517582d7e0028",
+        "hash": "sha256-wj5HZoodjbZZ8YFRYR1nllgcFd//FBCawuFBWBh295k="
       },
       "src/third_party/icu": {
         "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-        "rev": "c66ba5d8cda8b645d16778c92c902a871c0fd45c",
-        "hash": "sha256-+gYKnnz3YTyWnX9xekotR5KIc05vEm8xFIpvPDKvTHw="
+        "rev": "d3c612f4414600bd06a68db89944df130b5bc248",
+        "hash": "sha256-l6XXVsOPRlCl9VCE0RyYe9A5gru89b0g+Pa4GNDTI5g="
       },
       "src/third_party/nlohmann_json/src": {
         "url": "https://chromium.googlesource.com/external/github.com/nlohmann/json.git",
@@ -407,8 +402,8 @@
       },
       "src/third_party/fuzztest/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git",
-        "rev": "a2d3cb097f07a91dd26768db7d9f0898cd42b0f0",
-        "hash": "sha256-bBmM1M0ZjTsv70CI2Wnht5H50p3gxCF9Y9RIUrjaxN8="
+        "rev": "9d57951ffcd9f087508bcc71ea896a7ea13a55fb",
+        "hash": "sha256-b4ocWUz9PW3d9RQt9pDNmzP2WPi+5QS+1K6bdNoW5eg="
       },
       "src/third_party/domato/src": {
         "url": "https://chromium.googlesource.com/external/github.com/googleprojectzero/domato.git",
@@ -422,13 +417,13 @@
       },
       "src/third_party/libaom/source/libaom": {
         "url": "https://aomedia.googlesource.com/aom.git",
-        "rev": "8f126544519961bb3d5afe83455f4caf5d312d05",
-        "hash": "sha256-kaSrSDo26PllnhrYdXE5V8PgamUhrzCcm1MLrBY55Zw="
+        "rev": "2187a67588dff3fff499bed8068de15229b5327e",
+        "hash": "sha256-dGdtnxzQncHeYKO6qZffowhYd7R/qSVkov2sgTUKwFs="
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
-        "rev": "40732a9090353e3dae550b77d799a0ce5c7a3c29",
-        "hash": "sha256-/fohpPh7FyNotPO6y6kVA6OIRnB/QRojoDlApAqbPBI="
+        "rev": "c6cd4481e0da25645fdaa5cfa8c76ebfbd7c3b66",
+        "hash": "sha256-gmWZg1tbBvkOO716jiup746/Bv+gE70So2ILBJwFpKE="
       },
       "src/third_party/nearby/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/nearby-connections.git",
@@ -442,8 +437,8 @@
       },
       "src/third_party/jetstream/main": {
         "url": "https://chromium.googlesource.com/external/github.com/WebKit/JetStream.git",
-        "rev": "c603c04db8505477867974a69789309ded2cc948",
-        "hash": "sha256-U8uaXNIR4EbPEXloTKF0SJBo16cttshMf0xnV9cFRPw="
+        "rev": "5fb9b4915f47792e6368d54d79ba3ba85e5600cc",
+        "hash": "sha256-n/yxicsDZMSh+HiAXyEMN7hjqk8DOzDu6r3rmvtF6kM="
       },
       "src/third_party/jetstream/v2.2": {
         "url": "https://chromium.googlesource.com/external/github.com/WebKit/JetStream.git",
@@ -517,8 +512,8 @@
       },
       "src/third_party/libphonenumber/src": {
         "url": "https://chromium.googlesource.com/external/libphonenumber.git",
-        "rev": "1ae0d623301b302f828628dfc368c983e8d27141",
-        "hash": "sha256-HopgkJEc4DrPMAwyHXCtd/GKwPwrWQR3YvZaKwyeKls="
+        "rev": "981600cc587fb87483ad294a61daa187afc64b2c",
+        "hash": "sha256-k0n7IThxDQyJf86I6GnlQp2ibUnGlFnqSgNTUsRsnsk="
       },
       "src/third_party/libprotobuf-mutator/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/libprotobuf-mutator.git",
@@ -537,8 +532,8 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "2d4d88aa0ca3c57e57c40bf311ba4b3dec2a53e4",
-        "hash": "sha256-9cn3SIXeb9B030LAfoymJ5hN1DBjpLs1e19dABAq6jA="
+        "rev": "6f89cfbcc99f02451106a82c97c05e5682364502",
+        "hash": "sha256-Q0/VQoAgL84SQTJ3WF5GtLYXn6Hdz8QQ0Iqx/UhiSS8="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -562,18 +557,18 @@
       },
       "src/third_party/mac_alias/src": {
         "url": "https://chromium.googlesource.com/external/github.com/dmgbuild/mac_alias.git",
-        "rev": "ecc3ad82459ec92894de5994d1b5c4adacbbc7a7",
-        "hash": "sha256-KUy4BPspHpNEKRX0eZx3ugqfohnsQ8GOZiWyNjgi2Pw="
+        "rev": "79736a993160af8f1375fd4a55944231d87d46e9",
+        "hash": "sha256-kfHLui7KKvsBfPXTwsylsKWj8ArGqIa0Eb5Sc6oT0CA="
       },
       "src/third_party/material_color_utilities/src": {
         "url": "https://chromium.googlesource.com/external/github.com/material-foundation/material-color-utilities.git",
-        "rev": "dd62982dfdefdfc9232ce8d76e122fb1c6d188ae",
-        "hash": "sha256-DcyjZIK0SxjYoR7kZdPDqmgJRHImje59CnpjXABeZGY="
+        "rev": "bd811e4ca2ab94c4ce3cadc89c19b1820b9704b3",
+        "hash": "sha256-WIrJ8HsUsGy0bccMj9lIYVR+O+bDba6+Ua3T7Lqxp5o="
       },
       "src/third_party/minigbm/src": {
         "url": "https://chromium.googlesource.com/chromiumos/platform/minigbm.git",
-        "rev": "a2d42f09d696b04e6ded5ad38596d8554ffd8988",
-        "hash": "sha256-kA1IqVVcN7hlt27RvNHJRlsbIGDSpV/0xeP5ZfJq+Io="
+        "rev": "250c655ac972a4057ccacda6653893f22e15c78e",
+        "hash": "sha256-lCWJVkYVMjosTIdTkVfEZb22i+Yd1fTaSCU1ebHxHzM="
       },
       "src/third_party/pipewire/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/pipewire/pipewire.git",
@@ -597,13 +592,13 @@
       },
       "src/third_party/openh264rs/src": {
         "url": "https://chromium.googlesource.com/chromium/third_party/openh264rs.git",
-        "rev": "8893d61aeb20b7e1784fe995a70d4b52f691b87f",
-        "hash": "sha256-lxRlw53FgSAp+aYc7mQ3L7F21yLOo80zkQAWWA6DIpE="
+        "rev": "2449f95940a399df7dc6369b71341b7588dfda8c",
+        "hash": "sha256-YnucU+LEqfqmhnauSTcvIkyceCn/2r9TATJBpXM8Ge0="
       },
       "src/third_party/openscreen/src": {
         "url": "https://chromium.googlesource.com/openscreen",
-        "rev": "e090df71da01b6b5afff9ef2d9d2c4d28a950b9e",
-        "hash": "sha256-IrBRm47J8GJUysVNase7xEJ98NokJMTBFt7fd7KZx/o="
+        "rev": "f054d85ef869fc3bb267a11abe36f038b6cd8e5c",
+        "hash": "sha256-9FXuCnOEUX2RfW/CuKPa1bWAq5qXD+T19gBT4LM78D4="
       },
       "src/third_party/openscreen/src/buildtools": {
         "url": "https://chromium.googlesource.com/chromium/src/buildtools",
@@ -612,8 +607,8 @@
       },
       "src/third_party/openscreen/src/third_party/tinycbor/src": {
         "url": "https://chromium.googlesource.com/external/github.com/intel/tinycbor.git",
-        "rev": "58e465508488ea7415be1d764e7b72ac36d2dc42",
-        "hash": "sha256-bOFGKNFWwK1AZQ5kTplgMbj3p/8zCNYSP8xKKNgQOEI="
+        "rev": "0cb8ba93637a18e4497e85a3f5c681ee7dba38f4",
+        "hash": "sha256-vEUvNEvpmEBD8sOOaQPtFwK9eCxQG8PgzlX/fL+cpqo="
       },
       "src/third_party/openscreen/src/third_party/simple_dns/src": {
         "url": "https://chromium.googlesource.com/external/github.com/balliegojr/simple-dns.git",
@@ -627,13 +622,13 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "65a1784fbce7c80d4e3e226f69d56e28de06425b",
-        "hash": "sha256-4GcbylaKFucSZh5eH7MV75L2CjXT/Sz5pMiG/6K+HUI="
+        "rev": "8ebce9f265a884d64320228ce83b383d7d5b6c06",
+        "hash": "sha256-2vHEKoacbB5u0g7jxg2YAS9KsfWmw7dNhyyDx0zixY0="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
-        "rev": "214c983f4c72c442d71415d9c81a7e1ed11566a7",
-        "hash": "sha256-VJ5XEsHdLxrsbIFxaMOd30TMX/MEWaXrtFUbNJvZDco="
+        "rev": "b6533c5df1422eae58d2d3212510d47483d2631c",
+        "hash": "sha256-14J8B/wMBL9FdDChbz47G1Sa6HMZWNUWwpg0Pj2df8c="
       },
       "src/third_party/protobuf-javascript/src": {
         "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript",
@@ -667,13 +662,18 @@
       },
       "src/third_party/ruy/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/ruy.git",
-        "rev": "2264753777198e4393fb83c44c693462d57a2be1",
-        "hash": "sha256-ZzkeS9ujkcFxtBQW+IWLXUYBF79N2jBw1CLyyn70/64="
+        "rev": "6f524b038f29504a2d2a7fff2d79d40194aca493",
+        "hash": "sha256-iobdTCKDngapjBgCtix4r6jd8FS/KpHiT9Hl63rpixw="
+      },
+      "src/third_party/safeint/src": {
+        "url": "https://chromium.googlesource.com/external/github.com/dcleblanc/safeint.git",
+        "rev": "72f0745e26091af6d1186fd91426377f16688ba7",
+        "hash": "sha256-hLLlaQXZLHtsfkKnZB7KBYLhfFACJsIDOEHnur2iW3A="
       },
       "src/third_party/search_engines_data/resources": {
         "url": "https://chromium.googlesource.com/external/search_engines_data.git",
-        "rev": "5dc9f1afd38a8ac2b26b1972eb4fc1bbd5754e8c",
-        "hash": "sha256-+C9i8ofKLb+kMFISQbpB/+hZuAL1dlrwc4QhlpL9OW8="
+        "rev": "54e52a25f58421c226805a39507a42e2ff364b28",
+        "hash": "sha256-yzl6nZ77FA/ao/7qmsWX3xcz+zl/RVgo6GeCoZfPqz0="
       },
       "src/third_party/sframe/src": {
         "url": "https://chromium.googlesource.com/external/github.com/cisco/sframe",
@@ -682,8 +682,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "398bc27b7debbe2a494698fd090be72a86f4eaa2",
-        "hash": "sha256-y2nqnkqqKbly+V3ifvJAcKZuuvcC4jAZwawWJvbOmyE="
+        "rev": "0426edc17189413179d678b2cb18ba27d97a364b",
+        "hash": "sha256-jC1ZNgop/EVrh3QJ8lKUNgWfTvj5Qcsjm3nhvTBlI3o="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -712,13 +712,13 @@
       },
       "src/third_party/tflite/src": {
         "url": "https://chromium.googlesource.com/external/github.com/tensorflow/tensorflow.git",
-        "rev": "201e0b2f5e7469145e4c37efb7459eea0b7a79d5",
-        "hash": "sha256-oDlqsV+SrP4PBW49sW8GIob0UeVwiwTC6H7aLyX4WMI="
+        "rev": "961c96e7a721bed97b432b220c91ee567532dd58",
+        "hash": "sha256-Xkmn/BFZiBBVzWZDiGU2NhwgoMPRwWI77Us11d5OZn0="
       },
       "src/third_party/litert/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/LiteRT.git",
-        "rev": "86ae38de889076209e2eb71d9ac43f243226cb3a",
-        "hash": "sha256-PRMS0FAzGLl1oFknszzJBmyfARZEVT068E52VdTruAM="
+        "rev": "38461529489d6cfb20b152694f05c41d9a566d3e",
+        "hash": "sha256-zmyY769T+3b3isasV23obutJ7PB9f/Y0jKdqApgMl1o="
       },
       "src/third_party/ml_drift/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google-ai-edge/ml-drift.git",
@@ -727,13 +727,13 @@
       },
       "src/third_party/vulkan-deps": {
         "url": "https://chromium.googlesource.com/vulkan-deps",
-        "rev": "40a2f4ac1c8988ea00961bfd0cc49f6396e65fa0",
-        "hash": "sha256-QaxNYH6G7HA2tVGSfKEfYfIsIctzzNoh9jGbdtArhbc="
+        "rev": "0ff71152683e61ca20a54fcf08403d9862dca7e7",
+        "hash": "sha256-hsLQeSTE2soPYim2MZXh6PjIUTi9HxEEsthuL3GzTRo="
       },
       "src/third_party/glslang/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/glslang",
-        "rev": "a37cfbe30cd45ec64b3b74fc128eaa9595789192",
-        "hash": "sha256-SC7z2+RTSbNi5SZsOS05EaSq0NbhvGfVy4miwGrlWAo="
+        "rev": "44ef7454512e80d5927d7e6695d490cb69aae2b6",
+        "hash": "sha256-r3TTRsUqJl6Ogs7V3vtMlKE3HRyRP71lxLh6Whf143Q="
       },
       "src/third_party/spirv-cross/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Cross",
@@ -742,38 +742,38 @@
       },
       "src/third_party/spirv-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Headers",
-        "rev": "fbf86836a9b1966586faf7be7bb8a6440e156d62",
-        "hash": "sha256-b0R/OTj5v1C57Cgp9vN/XNl8AGkZTp+vmCYJpYuK2ow="
+        "rev": "6efe5ae6b7c6ad29da3f2cc3f164b9c3d72b78b1",
+        "hash": "sha256-RRhhknqJz8RECVB1s9YiiPRl7vwLqda+7sx809bj+z4="
       },
       "src/third_party/spirv-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/SPIRV-Tools",
-        "rev": "066042ec3a9af3094c794bbbbd3600689fe7ff29",
-        "hash": "sha256-WOyqhwUgkmooUKIjep6zLRKcTd/FECtbooaxAXPRxTc="
+        "rev": "b570f00a782a7bf4006964e8284dd8c10c4c549b",
+        "hash": "sha256-yvAQHxi+0cVf60/zUZOEbMlZmRAaiUlhx9kmqdJbNSg="
       },
       "src/third_party/vulkan-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Headers",
-        "rev": "73814d006638aa00bd553215b054f0f02e457e22",
-        "hash": "sha256-TONba97mghIsHv9SxW82nhS99muvy83JeQlvSmN1eYs="
+        "rev": "88487f687f3100ebe1d3559a8a34d971ee85b977",
+        "hash": "sha256-s8K6ilOMxVjll1Xnk3MnQ3B3X99jkOGE66plnmSlsFo="
       },
       "src/third_party/vulkan-loader/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Loader",
-        "rev": "3172c4859f613576c1811b9e7a25d61230ecaeaa",
-        "hash": "sha256-ozGcnnFC/Xqng1j9/hFB/8xXtXQm2rcIqF7xYl5IzFg="
+        "rev": "f61c41f6b4c0a2fa3d2b900ab690febbf3235172",
+        "hash": "sha256-q5oeF1dBxzorZB7zmigpB6Z/NKj6bh2I7KxWJpZi3iQ="
       },
       "src/third_party/vulkan-tools/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Tools",
-        "rev": "c38e7c390892e06fe4c84f0c19fb891c79f885d9",
-        "hash": "sha256-nkouX1vdAtuxQTaKh6KU55RavWfLRvw8WNpPtnqIAsY="
+        "rev": "1d3fbab1ff5abce9f3eb9f3e7fcf66f455ae4475",
+        "hash": "sha256-ZpHTYgcdDJoSoYNEFfj3hDWLEz4l1YwDxfPSuylIbs4="
       },
       "src/third_party/vulkan-utility-libraries/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-Utility-Libraries",
-        "rev": "205badc9cf9ca28000fcea4b0addd50d75655c8c",
-        "hash": "sha256-uRpTOpBj2MCP0qa8VMYteKKlAXWe9+0v8NE7lSMV0C0="
+        "rev": "5a873d3b75d38ef6a0833589ce3603d63f3f6a9c",
+        "hash": "sha256-iwTlOVFMU5QaKdXEb+xJJYgCoCAkNXj3gSN/6sKcuLw="
       },
       "src/third_party/vulkan-validation-layers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KhronosGroup/Vulkan-ValidationLayers",
-        "rev": "14d48a8357631a6494d68a635e85a6fa5d408eac",
-        "hash": "sha256-SLxTq/CqfzPxLTjphBUXmag0EAlvfirA5ddHcIOG82I="
+        "rev": "ec186873b9c2948b7a00434d6e51940da954438e",
+        "hash": "sha256-H9ieWO7DDFuHv5h4MHBzGSK+4Jf+JtZA2uCrCyhY7bA="
       },
       "src/third_party/vulkan_memory_allocator": {
         "url": "https://chromium.googlesource.com/external/github.com/GPUOpen-LibrariesAndSDKs/VulkanMemoryAllocator.git",
@@ -790,20 +790,15 @@
         "rev": "ee78491a237eaff9389a0ccf8680521d074407d3",
         "hash": "sha256-kYCbEbh4C4FnqJzwrI+6soYTm5qffEor1Rn2B2f1IKA="
       },
-      "src/third_party/wayland-protocols/kde": {
+      "src/third_party/wayland-protocols/kde/src": {
         "url": "https://chromium.googlesource.com/external/github.com/KDE/plasma-wayland-protocols.git",
-        "rev": "0b07950714b3a36c9b9f71fc025fc7783e82926e",
-        "hash": "sha256-Dmcp/2ms/k7NxPPmPkp0YNfM9z2Es1ZO0uX10bc7N2Y="
-      },
-      "src/third_party/wayland-protocols/gtk": {
-        "url": "https://chromium.googlesource.com/external/github.com/GNOME/gtk.git",
-        "rev": "40ebed3a03aef096addc0af09fec4ec529d882a0",
-        "hash": "sha256-75XNnLkF5Lt1LMRGT+T61k0/mLa3kkynfN+QWvZ0LiQ="
+        "rev": "c5ac4db818f4a575a6ccfe0065b73ecfaba6e93e",
+        "hash": "sha256-2Eqt0+24NEZSk3lEtvpkN5RGZ86EKi7/o4qovXk1hTw="
       },
       "src/third_party/webdriver/pylib": {
         "url": "https://chromium.googlesource.com/external/github.com/SeleniumHQ/selenium/py.git",
-        "rev": "d4ee125066352f260f5cc9a495b2fefce9a9f095",
-        "hash": "sha256-M7r52XJpGUzuIfK9RvYllBiwD/RBNSXdxDVFz2Em9BU="
+        "rev": "07c3d0845c26f6ebb13e7dbd15f80519f1f383d7",
+        "hash": "sha256-y5dM3TmXQHCdFbUh0u/r4omwgyeJwRsDUDFoBp2xZRE="
       },
       "src/third_party/webgl/src": {
         "url": "https://chromium.googlesource.com/external/khronosgroup/webgl.git",
@@ -817,18 +812,13 @@
       },
       "src/third_party/webpagereplay": {
         "url": "https://chromium.googlesource.com/webpagereplay.git",
-        "rev": "7ed888744ce019687980074a909b6588db7da971",
-        "hash": "sha256-bFUS4J46WlNyXCV5QpPg6S/T7MW5U1OuiG4tS+yUe7A="
-      },
-      "src/third_party/webpagereplay/third_party/clang-format/script": {
-        "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git",
-        "rev": "9f796802e5d633c96dbe97e0b6683d5e62594f9f",
-        "hash": "sha256-7GQFeCa90PeDqckTqxUfPTL2bQfrEZR75MMwSpKiOHk="
+        "rev": "c97b499f01fe51a4f702f8bf09abdab4a020cf5f",
+        "hash": "sha256-bnBKPOgqjkMsu1/4dCYjj06al9KTQ/3BAcTbU7Wt8QI="
       },
       "src/third_party/webrtc": {
         "url": "https://webrtc.googlesource.com/src.git",
-        "rev": "fb1c41a93d92d4188f068f437d80ef2c4b50c3a9",
-        "hash": "sha256-P0cN3ae5ELT25jkuaMDXQ8+9f5AOsCBitX8AJoRrWdQ="
+        "rev": "e4a7ca72d35873b589b3b5cb85bb016c60b2534d",
+        "hash": "sha256-tisD6deHFLv5dnoTtkd73agxRlbm6X7q/4ecS/p5vJA="
       },
       "src/third_party/wuffs/src": {
         "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
@@ -842,8 +832,8 @@
       },
       "src/third_party/xnnpack/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/XNNPACK.git",
-        "rev": "49ac6bffa2343b7917163d88e6aacedb7d56d088",
-        "hash": "sha256-ePN5/VBlAhg6CRvpvciyxNmfmo5wR2pQYdlw5R2slV4="
+        "rev": "82be86388c131862c3673c177d9dbcd5d3e3844d",
+        "hash": "sha256-XSrns/b0g34BDGTX28KpII9FePEN/QCeebnKwoFLlOs="
       },
       "src/third_party/libei/src": {
         "url": "https://chromium.googlesource.com/external/gitlab.freedesktop.org/libinput/libei.git",
@@ -857,13 +847,13 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "87d7094b57ea42ac78cc43b88db46808eca9829f",
-        "hash": "sha256-cDnMIHkFIUBJbxAkbJO398Hjci2//zXiya37TY61414="
+        "rev": "f2f87d7723b08e31fde6cca9148937ce907309cf",
+        "hash": "sha256-LID0MMwNTEZ5x4sbROPYCZSfUKlz+aAqTnuMxDidfn8="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
-        "rev": "e2af388a840c95959617a9d3e6bda280e71fada6",
-        "hash": "sha256-lzA6XDfJJsq0oC4dHnYsx2QZIdq+GV+ZAVGvnUaFRtQ="
+        "rev": "ab8b2323432bca46b3d00e14187e9ddb43682fae",
+        "hash": "sha256-YO+WDdSH98TmB+zDo9xVS1DhTJwGAnJTWUyhvkKm9EE="
       }
     }
   },
