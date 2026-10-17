From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pdfium: 8066 -> 8110
Date: Sat, 17 Oct 2026 23:51:12 +0000
Message-ID: <575442.patch.a7b91f716a0f@nixpkgs.nixlore.dev>
In-Reply-To: <575442@nixpkgs.nixlore.dev>
References: <575442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575442/commits/a7b91f716a0fea8f94a33b5ea40ed5f232237e61
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol medium
---
 ...darwin-embedder-test-pixel-tolerance.patch | 20 ++++++++---------
 pkgs/by-name/pd/pdfium/package.nix            | 13 +++++++++++
 pkgs/by-name/pd/pdfium/sources.json           | 22 +++++++++----------
 .../pdfium/use-system-libjpeg-headers.patch   | 12 ++++++++++
 4 files changed, 45 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfium/use-system-libjpeg-headers.patch

diff --git a/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch b/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
index c0fd58130024..3e5d408a5633 100644
--- a/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
+++ b/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
@@ -1,15 +1,13 @@
 --- a/testing/embedder_test.cpp
 +++ b/testing/embedder_test.cpp
-@@ -1155,6 +1155,11 @@ void EmbedderTest::CompareBitmapWithExpectationSuffix(
-     SCOPED_TRACE(testing::Message()
-                  << "CompareBitmapWithExpectationSuffix() with " << png_path);
--    CompareBitmapToPngFile(bitmap, png_path, options);
-+    DiffOptions adjusted_options = options;
+@@ -1286,6 +1286,10 @@ void EmbedderTest::CompareBitmapWithExpectationSuffix(
+                    kFontationsDiffOptions.max_window_mean_squared_error);
+     }
+   }
 +#if BUILDFLAG(IS_MAC)
-+    adjusted_options.max_pixel_per_channel_delta =
-+        std::max(adjusted_options.max_pixel_per_channel_delta, 1);
++  effective_options.max_pixel_per_channel_delta =
++      std::max(effective_options.max_pixel_per_channel_delta, 1);
 +#endif
-+    CompareBitmapToPngFile(bitmap, png_path, adjusted_options);
-     if (EmbedderTestEnvironment::GetInstance()->write_pngs()) {
-       WriteBitmapToPng(bitmap, png_path);
-     }
+   std::vector<std::string> candidate_png_path =
+       GetEmbedderTestExpectationsWithSuffixPath(expectation_png_name);
+   for (const std::string& png_path : candidate_png_path) {
diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index bff4bd275b2d..98d87f92452b 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -16,9 +16,11 @@
   harfbuzz,
   icu,
   lcms2,
+  libhwy,
   libjpeg,
   libpng,
   libtiff,
+  libyuv,
   llvmPackages,
   ninja,
   openjpeg,
@@ -231,6 +233,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-system-clang-runtime.patch
     # Let the nixpkgs compiler wrapper configure system libc++ hardening.
     ./use-system-libcxx-hardening.patch
+    # Resolve JPEG headers through the target that supports system libjpeg.
+    ./use-system-libjpeg-headers.patch
     # Keep thin archives linkable when Linux Clang builds use the system linker.
     ./thin-archive-no-lld.patch
     # Fix Chromium's Linux unbundle cross toolchain on nixpkgs.
@@ -268,9 +272,11 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
     icu
     lcms2
+    libhwy
     libjpeg
     libpng
     libtiff
+    libyuv
     openjpeg
     zlib
   ];
@@ -291,9 +297,16 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace public/fpdfview.h \
       --replace-fail '#if defined(COMPONENT_BUILD)' '#if defined(COMPONENT_BUILD) || defined(FPDF_IMPLEMENTATION)'
 
+    mkdir -p third_party/highway/src
+    cp build/linux/unbundle/highway.gn third_party/highway/BUILD.gn
+    cp ${libhwy.src}/hwy.gni third_party/highway/src/hwy.gni
+
     mkdir -p third_party/icu
     cp build/linux/unbundle/icu.gn third_party/icu/BUILD.gn
 
+    mkdir -p third_party/libyuv
+    cp build/linux/unbundle/libyuv.gn third_party/libyuv/BUILD.gn
+
     install -Dm644 ${generateShimHeaders}/generate_shim_headers.py \
       tools/generate_shim_headers/generate_shim_headers.py
 
diff --git a/pkgs/by-name/pd/pdfium/sources.json b/pkgs/by-name/pd/pdfium/sources.json
index 05bc399cbbcc..f9ee0496d59a 100644
--- a/pkgs/by-name/pd/pdfium/sources.json
+++ b/pkgs/by-name/pd/pdfium/sources.json
@@ -1,31 +1,31 @@
 {
   "version": {
-    "major": 156,
+    "major": 158,
     "minor": 0,
-    "build": 8066,
-    "patch": 2
+    "build": 8110,
+    "patch": 1
   },
   "pdfium": {
-    "hash": "sha256-gABzgxJYoRvkGyWi9EwHGLq+gmdzJsQyzOeXKwbcx/0="
+    "hash": "sha256-PMU7tXIJJs1WXZLw8yP4Qz0tPT+N8IjIxIIWqzub5dQ="
   },
   "build": {
-    "rev": "2cd94c0abeada712aeea6906d99021913c9fc28d",
-    "hash": "sha256-ZKYkK/h2Ll8Q2zp3CJlc+mZuZe6b55fwh7xUkT1x27U="
+    "rev": "ebdaeefa62db7c40f27cacb0eb034db3a5cdb849",
+    "hash": "sha256-y5OihZ42g75TGGWNdc5L2p3WqzmYm37qMBO6zIS/I3E="
   },
   "chromiumBuildtools": {
-    "hash": "sha256-hCMtQADZX2xHvnyZneNRuUEZlunLqyLp7cshudfPLuw="
+    "hash": "sha256-Vtow8uVdeSMUVlV2o6bXrzHutzDEiGu0a3mTunw1reE="
   },
   "abseil": {
-    "rev": "435e7d977fb36fb47854a4c552c0706dad0bd7cf",
-    "hash": "sha256-khfl3Y7Q823BSBmQUgacU83HdODjhVRLY0pu4cGCoec="
+    "rev": "a00d74bb55b38f213a3c6110b4bcab5bb565bd56",
+    "hash": "sha256-g6Yiw9VB5wMNkm0PFVrk11qLQFFHtD5wZp+hEMOvNRE="
   },
   "dragonbox": {
     "rev": "beeeef91cf6fef89a4d4ba5e95d47ca64ccb3a44",
     "hash": "sha256-j6swuGgYGfiFcK3iqd4EKTeU92rZHKTbF5T1fcak/ko="
   },
   "fastFloat": {
-    "rev": "34164f547b7df3f5d794ff67e9f885c36819ebfc",
-    "hash": "sha256-DOwDLnMwlXAP5SfDJuxhkmLmcBZ1wBvXEJr5RuHepp4="
+    "rev": "b0ab987b3dfdde13fa1915f65ef2a5c068d9208c",
+    "hash": "sha256-Hfnoet/FMCqm5Qx7A6/2NnSlmWgTFJrOqHvXh1TDd6U="
   },
   "gtest": {
     "rev": "4fe3307fb2d9f86d19777c7eb0e4809e9694dde7",
diff --git a/pkgs/by-name/pd/pdfium/use-system-libjpeg-headers.patch b/pkgs/by-name/pd/pdfium/use-system-libjpeg-headers.patch
new file mode 100644
index 000000000000..cad4f15f55f5
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/use-system-libjpeg-headers.patch
@@ -0,0 +1,12 @@
+--- a/core/fxcodec/BUILD.gn
++++ b/core/fxcodec/BUILD.gn
+@@ -251,8 +251,7 @@ source_set("fxcodec") {
+       "jpeg/jpeg_common.c",
+       "jpeg/jpeg_common.h",
+     ]
+-    public_deps += [ "//third_party/libjpeg_turbo:libjpeg_headers" ]
+-    deps += [ "//third_party:jpeg" ]
++    public_deps += [ "//third_party:jpeg" ]
+   }
+ 
+   if (pdf_use_libyuv) {
