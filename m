From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] pdfium: enable upstream tests
Date: Mon, 27 Apr 2026 04:31:46 +0000
Message-ID: <513864.patch.108c00fd1c00@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864/commits/108c00fd1c00d204dba0bde0f28772b7a0df8968
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.4 xhigh
---
 ...darwin-embedder-test-pixel-tolerance.patch |  13 ++
 pkgs/by-name/pd/pdfium/package.nix            | 157 +++++++++++++-----
 pkgs/by-name/pd/pdfium/sources.json           |  10 +-
 pkgs/by-name/pd/pdfium/update.sh              |  31 +++-
 4 files changed, 169 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch

diff --git a/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch b/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
new file mode 100644
index 000000000000..ab54d37b0f24
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
@@ -0,0 +1,13 @@
+--- a/testing/embedder_test.cpp
++++ b/testing/embedder_test.cpp
+@@ -1180,7 +1180,9 @@ void EmbedderTest::CompareBitmapWithExpectationSuffix(
+
+     SCOPED_TRACE(testing::Message()
+                  << "CompareBitmapWithExpectationSuffix() with " << png_path);
+-    CompareBitmapToPngFile(bitmap, png_path, max_pixel_per_channel_delta);
++    CompareBitmapToPngFile(
++        bitmap, png_path,
++        std::max(max_pixel_per_channel_delta, GetPlatformMaxPixelDelta()));
+     if (EmbedderTestEnvironment::GetInstance()->write_pngs()) {
+       WriteBitmapToPng(bitmap, png_path);
+     }
diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 1cda63b93019..5752ad23f0b4 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
   stdenv,
+  fetchurl,
   fetchzip,
   freetype,
   gclient2nix,
   glib,
+  glibcLocales,
   gn,
   harfbuzz,
   icu,
@@ -30,56 +32,70 @@ let
   version = toString versionInfo.build;
   chromiumSrcRef = "refs/branch-heads/${version}";
 
-  gclientDeps = gclient2nix.importGclientDeps {
-    "src" = {
-      fetcher = "fetchFromGitiles";
-      args = {
-        url = "https://pdfium.googlesource.com/pdfium";
-        rev = "refs/heads/chromium/${version}";
-        inherit (sources.pdfium) hash;
+  canRunTests = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  gclientDeps = gclient2nix.importGclientDeps (
+    {
+      "src" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://pdfium.googlesource.com/pdfium";
+          rev = "refs/heads/chromium/${version}";
+          inherit (sources.pdfium) hash;
+        };
       };
-    };
 
-    "src/build" = {
-      fetcher = "fetchFromGitiles";
-      args = {
-        url = "https://chromium.googlesource.com/chromium/src/build.git";
-        inherit (sources.build) rev hash;
+      "src/build" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://chromium.googlesource.com/chromium/src/build.git";
+          inherit (sources.build) rev hash;
+        };
       };
-    };
 
-    "src/third_party/abseil-cpp" = {
-      fetcher = "fetchFromGitiles";
-      args = {
-        url = "https://chromium.googlesource.com/chromium/src/third_party/abseil-cpp";
-        inherit (sources.abseil) rev hash;
+      "src/third_party/abseil-cpp" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://chromium.googlesource.com/chromium/src/third_party/abseil-cpp";
+          inherit (sources.abseil) rev hash;
+        };
       };
-    };
 
-    "src/third_party/fast_float/src" = {
-      fetcher = "fetchFromGitiles";
-      args = {
-        url = "https://chromium.googlesource.com/external/github.com/fastfloat/fast_float";
-        inherit (sources.fastFloat) rev hash;
+      "src/third_party/fast_float/src" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://chromium.googlesource.com/external/github.com/fastfloat/fast_float";
+          inherit (sources.fastFloat) rev hash;
+        };
       };
-    };
 
-    "src/third_party/simdutf" = {
-      fetcher = "fetchFromGitiles";
-      args = {
-        url = "https://chromium.googlesource.com/chromium/src/third_party/simdutf";
-        inherit (sources.simdutf) rev hash;
+      "src/third_party/simdutf" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://chromium.googlesource.com/chromium/src/third_party/simdutf";
+          inherit (sources.simdutf) rev hash;
+        };
       };
-    };
 
-    "src/third_party/test_fonts" = {
-      fetcher = "fetchFromGitiles";
-      args = {
-        url = "https://chromium.googlesource.com/chromium/src/third_party/test_fonts";
-        inherit (sources.testFonts) rev hash;
+      "src/third_party/test_fonts" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://chromium.googlesource.com/chromium/src/third_party/test_fonts";
+          inherit (sources.testFonts) rev hash;
+        };
       };
-    };
-  };
+    }
+    // lib.optionalAttrs canRunTests {
+      # PDFium's native test targets use Chromium's googletest wrapper targets.
+      "src/third_party/googletest/src" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://chromium.googlesource.com/external/github.com/google/googletest";
+          inherit (sources.gtest) rev hash;
+        };
+      };
+    }
+  );
 
   generateShimHeaders = fetchzip {
     url = "https://chromium.googlesource.com/chromium/src/+archive/${chromiumSrcRef}/tools/generate_shim_headers.tar.gz";
@@ -93,6 +109,11 @@ let
     stripRoot = false;
   };
 
+  testFontsBundle = fetchurl {
+    url = "https://storage.googleapis.com/chromium-fonts/${sources.testFonts.bundle.object}";
+    inherit (sources.testFonts.bundle) hash;
+  };
+
   chromiumCpu =
     platform:
     if platform.isx86_64 then
@@ -117,6 +138,36 @@ let
       stdenv.cc
     ];
   };
+
+  disabledUnitTests = [
+    # This checks for one exact compressed byte sequence, but PDFium here
+    # intentionally uses the system zlib implementation.
+    "FlateModule.Encode"
+    # This observes retain/release churn through std::set lookup and differs
+    # with the system standard library implementation used in nixpkgs.
+    "RetainPtr.SetContains"
+  ];
+
+  disabledEmbedderTests = [
+    # These assert exact serialized PDF and font-subset output. With system
+    # libraries, output differs from upstream's in-tree stack; known
+    # contributors are HarfBuzz subsetting and zlib-compressed save output.
+    "CPDFFontSubsetterTest.MultipleFontsMultipleTexts"
+    "FPDFSaveWithFontSubsetEmbedderTest.SaveWithoutSubsetWithNewText"
+    "FPDFSaveWithFontSubsetEmbedderTest.SaveWithSubsetWithNewText"
+    # These render tests also differ from upstream's in-tree stack. The known
+    # FreeType difference is the system autofit/autohinting configuration.
+    "FPDFViewEmbedderTest.RenderAnnotsGrayScale"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "FPDFProgressiveRenderEmbedderTest.RenderHighlightWithColorScheme"
+    "FPDFProgressiveRenderEmbedderTest.RenderHighlightWithColorSchemeAndConvertFillToStroke"
+    "FPDFAnnotEmbedderTest.ModifyRectQuadpointsWithAP"
+  ];
+
+  mkDisabledGtestFilter = disabledTests: "-${lib.concatStringsSep ":" disabledTests}";
+  unitTestFilter = mkDisabledGtestFilter disabledUnitTests;
+  embedderTestFilter = mkDisabledGtestFilter disabledEmbedderTests;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdfium";
@@ -129,6 +180,7 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "src";
   __structuredAttrs = true;
   strictDeps = true;
+  doCheck = canRunTests;
 
   patches = [
     # Drop Clang flags that older nixpkgs Clang does not support.
@@ -145,6 +197,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./pkg-config-non-linux.patch
     # Keep /nix/store paths out of the macOS SDK sysroot rewrite.
     ./pkg-config-absolute-paths.patch
+    # Accept the same 1-channel Apple rendering tolerance as PDFium's fuzzy
+    # helper for Mac expectation-suffix embedder tests.
+    ./darwin-embedder-test-pixel-tolerance.patch
   ];
 
   nativeBuildInputs = [
@@ -171,6 +226,11 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  env = lib.optionalAttrs (stdenv.hostPlatform.isLinux && canRunTests) {
+    # Locale-sensitive tests expect glibc locales to be available.
+    LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
+  };
+
   postPatch = ''
     substituteInPlace BUILD.gn \
       --replace-fail 'component("pdfium")' 'shared_library("pdfium")'
@@ -194,6 +254,9 @@ stdenv.mkDerivation (finalAttrs: {
     # even when PDFium links against the system libc++.
     mkdir -p buildtools
     cp -r ${chromiumBuildtools}/. buildtools
+  ''
+  + lib.optionalString canRunTests ''
+    tar -xzf ${testFontsBundle} -C third_party/test_fonts
   '';
 
   preConfigure = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -271,6 +334,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   ninjaFlags = [ "pdfium" ];
 
+  checkPhase = ''
+    runHook preCheck
+
+    buildCores=1
+    if [ "''${enableParallelChecking-1}" ]; then
+      buildCores="$NIX_BUILD_CORES"
+    fi
+
+    TERM=dumb ninja -j"$buildCores" pdfium_unittests pdfium_embeddertests
+
+    ./pdfium_unittests --gtest_filter='${unitTestFilter}'
+    ./pdfium_embeddertests --gtest_filter='${embedderTestFilter}'
+
+    runHook postCheck
+  '';
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/pd/pdfium/sources.json b/pkgs/by-name/pd/pdfium/sources.json
index ece1fb758b0c..242613f6338f 100644
--- a/pkgs/by-name/pd/pdfium/sources.json
+++ b/pkgs/by-name/pd/pdfium/sources.json
@@ -23,12 +23,20 @@
     "rev": "cb1d42aaa1e14b09e1452cfdef373d051b8c02a4",
     "hash": "sha256-CG5je117WYyemTe5PTqznDP0bvY5TeXn8Vu1Xh5yUzQ="
   },
+  "gtest": {
+    "rev": "4fe3307fb2d9f86d19777c7eb0e4809e9694dde7",
+    "hash": "sha256-gJhv3DQQSP5BQ6GmDobq42/Gkx4AbOg/ZS80bM0WpEw="
+  },
   "generateShimHeaders": {
     "hash": "sha256-tqhnqYoQeXUTN7OSSVwchpEkGJwhCUSk8TG8LUgrHdg="
   },
   "testFonts": {
     "rev": "7f51783942943e965cd56facf786544ccfc07713",
-    "hash": "sha256-gBnAOW/X2R13AP9507uPsvQ4A2ZUPbvzFcg3Neu3DT8="
+    "hash": "sha256-gBnAOW/X2R13AP9507uPsvQ4A2ZUPbvzFcg3Neu3DT8=",
+    "bundle": {
+      "object": "cd96fc55dc243f6c6f4cb63ad117cad6cd48dceb",
+      "hash": "sha256-7Jc+zNZp1Bf78tCk2scwdEoxdCaP8GLbVFG1XIK8NJI="
+    }
   },
   "simdutf": {
     "rev": "f7356eed293f8208c40b3c1b344a50bd70971983",
diff --git a/pkgs/by-name/pd/pdfium/update.sh b/pkgs/by-name/pd/pdfium/update.sh
index 2d0f52a70639..ea04d095956c 100755
--- a/pkgs/by-name/pd/pdfium/update.sh
+++ b/pkgs/by-name/pd/pdfium/update.sh
@@ -74,10 +74,11 @@ deps_file="$pdfium_src/DEPS"
 build_rev=$(extract_deps_rev "$deps_file" build_revision)
 abseil_rev=$(extract_deps_rev "$deps_file" abseil_revision)
 fast_float_rev=$(extract_deps_rev "$deps_file" fast_float_revision)
+gtest_rev=$(extract_deps_rev "$deps_file" gtest_revision)
 test_fonts_rev=$(extract_deps_rev "$deps_file" test_fonts_revision)
 simdutf_rev=$(extract_deps_rev "$deps_file" simdutf_revision)
 
-for dep_var in build_rev abseil_rev fast_float_rev test_fonts_rev simdutf_rev; do
+for dep_var in build_rev abseil_rev fast_float_rev gtest_rev test_fonts_rev simdutf_rev; do
   if [[ -z ${!dep_var} ]]; then
     echo "failed to extract $dep_var from $deps_file" >&2
     exit 1
@@ -104,8 +105,22 @@ build_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/build.git/+
 chromium_buildtools_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/buildtools.tar.gz")
 abseil_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/abseil-cpp/+archive/${abseil_rev}.tar.gz")
 fast_float_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/fastfloat/fast_float/+archive/${fast_float_rev}.tar.gz")
+gtest_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/google/googletest/+archive/${gtest_rev}.tar.gz")
 generate_shim_headers_hash=$(prefetch_subdir_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/tools/generate_shim_headers.tar.gz")
 test_fonts_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/test_fonts/+archive/${test_fonts_rev}.tar.gz")
+test_fonts_bundle_object=$(
+  curl -sSfL "${chromium_git_url}/chromium/src/third_party/test_fonts/+/${test_fonts_rev}/test_fonts.tar.gz.sha1?format=TEXT" \
+    | base64 -d \
+    | tr -d '\n'
+)
+if [[ -z $test_fonts_bundle_object ]]; then
+  echo "failed to extract testFontsBundleObject from Chromium test_fonts repo" >&2
+  exit 1
+fi
+test_fonts_bundle_hash=$(
+  prefetch file "https://storage.googleapis.com/chromium-fonts/${test_fonts_bundle_object}" \
+    | jq -er '.hash'
+)
 simdutf_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/simdutf/+archive/${simdutf_rev}.tar.gz")
 
 tmp=$(mktemp "$script_dir/.sources.json.XXXXXX")
@@ -124,9 +139,13 @@ jq -n \
   --arg abseil_hash "$abseil_hash" \
   --arg fast_float_rev "$fast_float_rev" \
   --arg fast_float_hash "$fast_float_hash" \
+  --arg gtest_rev "$gtest_rev" \
+  --arg gtest_hash "$gtest_hash" \
   --arg generate_shim_headers_hash "$generate_shim_headers_hash" \
   --arg test_fonts_rev "$test_fonts_rev" \
   --arg test_fonts_hash "$test_fonts_hash" \
+  --arg test_fonts_bundle_object "$test_fonts_bundle_object" \
+  --arg test_fonts_bundle_hash "$test_fonts_bundle_hash" \
   --arg simdutf_rev "$simdutf_rev" \
   --arg simdutf_hash "$simdutf_hash" \
   '{
@@ -150,10 +169,18 @@ jq -n \
       rev: $fast_float_rev,
       hash: $fast_float_hash
     },
+    gtest: {
+      rev: $gtest_rev,
+      hash: $gtest_hash
+    },
     generateShimHeaders: { hash: $generate_shim_headers_hash },
     testFonts: {
       rev: $test_fonts_rev,
-      hash: $test_fonts_hash
+      hash: $test_fonts_hash,
+      bundle: {
+        object: $test_fonts_bundle_object,
+        hash: $test_fonts_bundle_hash
+      }
     },
     simdutf: {
       rev: $simdutf_rev,
