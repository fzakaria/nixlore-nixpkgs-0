From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pdfium: devendorize more libraries
Date: Sat, 17 Oct 2026 23:51:13 +0000
Message-ID: <575442.patch.9b9added8e6c@nixpkgs.nixlore.dev>
In-Reply-To: <575442@nixpkgs.nixlore.dev>
References: <575442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575442/commits/9b9added8e6cdc34ed3369306ed8b508af3286d8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol medium
---
 pkgs/by-name/pd/pdfium/package.nix            | 121 +++++++++---------
 pkgs/by-name/pd/pdfium/sources.json           |  16 ---
 pkgs/by-name/pd/pdfium/system-abseil-cpp.gn   |  13 ++
 pkgs/by-name/pd/pdfium/system-googletest.gn   |  26 ++++
 pkgs/by-name/pd/pdfium/update.sh              |  34 +----
 pkgs/by-name/pd/pdfium/use-system-lcms2.patch |  15 +++
 6 files changed, 113 insertions(+), 112 deletions(-)
 create mode 100644 pkgs/by-name/pd/pdfium/system-abseil-cpp.gn
 create mode 100644 pkgs/by-name/pd/pdfium/system-googletest.gn
 create mode 100644 pkgs/by-name/pd/pdfium/use-system-lcms2.patch

diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index 98d87f92452b..edfc93ab34ba 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -6,6 +6,8 @@
   pkgsCross,
   pdfium,
   stdenv,
+  abseil-cpp,
+  fast-float,
   fetchurl,
   fetchzip,
   freetype,
@@ -13,6 +15,7 @@
   glib,
   glibcLocales,
   gn,
+  gtest,
   harfbuzz,
   icu,
   lcms2,
@@ -24,6 +27,7 @@
   llvmPackages,
   ninja,
   openjpeg,
+  simdutf,
   symlinkJoin,
   xcodebuild,
   zlib,
@@ -43,76 +47,40 @@ let
     && stdenv.hostPlatform.isLinux
     && stdenv.hostPlatform.isx86_64;
 
-  gclientDeps = gclient2nix.importGclientDeps (
-    {
-      "src" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://pdfium.googlesource.com/pdfium";
-          rev = "refs/heads/chromium/${version}";
-          inherit (sources.pdfium) hash;
-        };
-      };
-
-      "src/build" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://chromium.googlesource.com/chromium/src/build.git";
-          inherit (sources.build) rev hash;
-        };
-      };
-
-      "src/third_party/abseil-cpp" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://chromium.googlesource.com/chromium/src/third_party/abseil-cpp";
-          inherit (sources.abseil) rev hash;
-        };
-      };
-
-      "src/third_party/dragonbox/src" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox";
-          inherit (sources.dragonbox) rev hash;
-        };
+  gclientDeps = gclient2nix.importGclientDeps {
+    "src" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://pdfium.googlesource.com/pdfium";
+        rev = "refs/heads/chromium/${version}";
+        inherit (sources.pdfium) hash;
       };
+    };
 
-      "src/third_party/fast_float/src" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://chromium.googlesource.com/external/github.com/fastfloat/fast_float";
-          inherit (sources.fastFloat) rev hash;
-        };
+    "src/build" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/chromium/src/build.git";
+        inherit (sources.build) rev hash;
       };
+    };
 
-      "src/third_party/simdutf" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://chromium.googlesource.com/chromium/src/third_party/simdutf";
-          inherit (sources.simdutf) rev hash;
-        };
+    "src/third_party/dragonbox/src" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox";
+        inherit (sources.dragonbox) rev hash;
       };
+    };
 
-      "src/third_party/test_fonts" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://chromium.googlesource.com/chromium/src/third_party/test_fonts";
-          inherit (sources.testFonts) rev hash;
-        };
-      };
-    }
-    // lib.optionalAttrs canRunTests {
-      # PDFium's native test targets use Chromium's googletest wrapper targets.
-      "src/third_party/googletest/src" = {
-        fetcher = "fetchFromGitiles";
-        args = {
-          url = "https://chromium.googlesource.com/external/github.com/google/googletest";
-          inherit (sources.gtest) rev hash;
-        };
+    "src/third_party/test_fonts" = {
+      fetcher = "fetchFromGitiles";
+      args = {
+        url = "https://chromium.googlesource.com/chromium/src/third_party/test_fonts";
+        inherit (sources.testFonts) rev hash;
       };
-    }
-  );
+    };
+  };
 
   generateShimHeaders = fetchzip {
     url = "https://chromium.googlesource.com/chromium/src/+archive/${chromiumSrcRef}/tools/generate_shim_headers.tar.gz";
@@ -235,6 +203,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./use-system-libcxx-hardening.patch
     # Resolve JPEG headers through the target that supports system libjpeg.
     ./use-system-libjpeg-headers.patch
+    # Avoid compiling bundled Little CMS when using the system library.
+    ./use-system-lcms2.patch
     # Keep thin archives linkable when Linux Clang builds use the system linker.
     ./thin-archive-no-lld.patch
     # Fix Chromium's Linux unbundle cross toolchain on nixpkgs.
@@ -267,6 +237,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    abseil-cpp
+    fast-float
     freetype
     glib
     harfbuzz
@@ -278,6 +250,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtiff
     libyuv
     openjpeg
+    simdutf
     zlib
   ];
 
@@ -286,6 +259,8 @@ stdenv.mkDerivation (finalAttrs: {
     LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
   };
 
+  checkInputs = [ gtest ];
+
   postPatch = ''
     substituteInPlace .gn \
       --replace-fail 'script_executable = "//third_party/cpython3/host/bin/python3"' \
@@ -297,6 +272,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace public/fpdfview.h \
       --replace-fail '#if defined(COMPONENT_BUILD)' '#if defined(COMPONENT_BUILD) || defined(FPDF_IMPLEMENTATION)'
 
+    mkdir -p third_party/abseil-cpp
+    cp ${./system-abseil-cpp.gn} third_party/abseil-cpp/BUILD.gn
+    ln -s ${lib.getDev abseil-cpp}/include/absl third_party/abseil-cpp/absl
+
+    mkdir -p third_party/fast_float/src
+    ln -s ${lib.getDev fast-float}/include third_party/fast_float/src/include
+
     mkdir -p third_party/highway/src
     cp build/linux/unbundle/highway.gn third_party/highway/BUILD.gn
     cp ${libhwy.src}/hwy.gni third_party/highway/src/hwy.gni
@@ -307,6 +289,9 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p third_party/libyuv
     cp build/linux/unbundle/libyuv.gn third_party/libyuv/BUILD.gn
 
+    mkdir -p third_party/simdutf
+    cp build/linux/unbundle/simdutf.gn third_party/simdutf/BUILD.gn
+
     install -Dm644 ${generateShimHeaders}/generate_shim_headers.py \
       tools/generate_shim_headers/generate_shim_headers.py
 
@@ -322,6 +307,16 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r ${chromiumBuildtools}/. buildtools
   ''
   + lib.optionalString canRunTests ''
+    cp ${./system-googletest.gn} third_party/googletest/BUILD.gn
+
+    mkdir -p third_party/googletest/src/{googletest,googlemock}/include
+    ln -s ${lib.getDev gtest}/include/gtest third_party/googletest/src/googletest/include/gtest
+    ln -s ${lib.getDev gtest}/include/gmock third_party/googletest/src/googlemock/include/gmock
+
+    mkdir -p third_party/googletest/system/gtest/internal/custom
+    cp third_party/googletest/custom/gtest/internal/custom/gtest-printers.h \
+      third_party/googletest/system/gtest/internal/custom/gtest-printers.h
+
     tar -xzf ${testFontsBundle} -C third_party/test_fonts
   '';
 
diff --git a/pkgs/by-name/pd/pdfium/sources.json b/pkgs/by-name/pd/pdfium/sources.json
index f9ee0496d59a..be19e77c1ad8 100644
--- a/pkgs/by-name/pd/pdfium/sources.json
+++ b/pkgs/by-name/pd/pdfium/sources.json
@@ -15,22 +15,10 @@
   "chromiumBuildtools": {
     "hash": "sha256-Vtow8uVdeSMUVlV2o6bXrzHutzDEiGu0a3mTunw1reE="
   },
-  "abseil": {
-    "rev": "a00d74bb55b38f213a3c6110b4bcab5bb565bd56",
-    "hash": "sha256-g6Yiw9VB5wMNkm0PFVrk11qLQFFHtD5wZp+hEMOvNRE="
-  },
   "dragonbox": {
     "rev": "beeeef91cf6fef89a4d4ba5e95d47ca64ccb3a44",
     "hash": "sha256-j6swuGgYGfiFcK3iqd4EKTeU92rZHKTbF5T1fcak/ko="
   },
-  "fastFloat": {
-    "rev": "b0ab987b3dfdde13fa1915f65ef2a5c068d9208c",
-    "hash": "sha256-Hfnoet/FMCqm5Qx7A6/2NnSlmWgTFJrOqHvXh1TDd6U="
-  },
-  "gtest": {
-    "rev": "4fe3307fb2d9f86d19777c7eb0e4809e9694dde7",
-    "hash": "sha256-gJhv3DQQSP5BQ6GmDobq42/Gkx4AbOg/ZS80bM0WpEw="
-  },
   "generateShimHeaders": {
     "hash": "sha256-/ViuvxJjjJ4gixjoGu6GXxKX8iXSZuy3BL+Yi0GLVDQ="
   },
@@ -41,9 +29,5 @@
       "object": "cd96fc55dc243f6c6f4cb63ad117cad6cd48dceb",
       "hash": "sha256-7Jc+zNZp1Bf78tCk2scwdEoxdCaP8GLbVFG1XIK8NJI="
     }
-  },
-  "simdutf": {
-    "rev": "f7356eed293f8208c40b3c1b344a50bd70971983",
-    "hash": "sha256-l0VPVhfabaMx0oJphFjA9S1LVtavWFZ4w3btW7avCDY="
   }
 }
diff --git a/pkgs/by-name/pd/pdfium/system-abseil-cpp.gn b/pkgs/by-name/pd/pdfium/system-abseil-cpp.gn
new file mode 100644
index 000000000000..168b40cff38c
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/system-abseil-cpp.gn
@@ -0,0 +1,13 @@
+import("//build/config/linux/pkg_config.gni")
+
+pkg_config("system_absl") {
+  packages = [
+    "absl_cleanup",
+    "absl_flat_hash_set",
+    "absl_inlined_vector",
+  ]
+}
+
+group("absl") {
+  public_configs = [ ":system_absl" ]
+}
diff --git a/pkgs/by-name/pd/pdfium/system-googletest.gn b/pkgs/by-name/pd/pdfium/system-googletest.gn
new file mode 100644
index 000000000000..37d5828e167e
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/system-googletest.gn
@@ -0,0 +1,26 @@
+import("//build/config/linux/pkg_config.gni")
+
+config("pdfium_printers") {
+  # Preserve PDFium's ByteString diagnostics without its Android-specific hooks.
+  include_dirs = [ "system" ]
+}
+
+foreach(name,
+        [
+          "gtest",
+          "gmock",
+          "gtest_main",
+          "gmock_main",
+        ]) {
+  pkg_config("${name}_config") {
+    packages = [ name ]
+  }
+
+  group(name) {
+    testonly = true
+    public_configs = [
+      ":pdfium_printers",
+      ":${name}_config",
+    ]
+  }
+}
diff --git a/pkgs/by-name/pd/pdfium/update.sh b/pkgs/by-name/pd/pdfium/update.sh
index a93d5dc289e0..0feff08e99b6 100755
--- a/pkgs/by-name/pd/pdfium/update.sh
+++ b/pkgs/by-name/pd/pdfium/update.sh
@@ -72,14 +72,10 @@ pdfium_src=$(jq -er '.storePath' <<< "$pdfium_prefetch")
 
 deps_file="$pdfium_src/DEPS"
 build_rev=$(extract_deps_rev "$deps_file" build_revision)
-abseil_rev=$(extract_deps_rev "$deps_file" abseil_revision)
 dragonbox_rev=$(extract_deps_rev "$deps_file" dragonbox_revision)
-fast_float_rev=$(extract_deps_rev "$deps_file" fast_float_revision)
-gtest_rev=$(extract_deps_rev "$deps_file" gtest_revision)
 test_fonts_rev=$(extract_deps_rev "$deps_file" test_fonts_revision)
-simdutf_rev=$(extract_deps_rev "$deps_file" simdutf_revision)
 
-for dep_var in build_rev abseil_rev dragonbox_rev fast_float_rev gtest_rev test_fonts_rev simdutf_rev; do
+for dep_var in build_rev dragonbox_rev test_fonts_rev; do
   if [[ -z ${!dep_var} ]]; then
     echo "failed to extract $dep_var from $deps_file" >&2
     exit 1
@@ -104,10 +100,7 @@ done
 
 build_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/build.git/+archive/${build_rev}.tar.gz")
 chromium_buildtools_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/buildtools.tar.gz")
-abseil_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/abseil-cpp/+archive/${abseil_rev}.tar.gz")
 dragonbox_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/jk-jeon/dragonbox/+archive/${dragonbox_rev}.tar.gz")
-fast_float_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/fastfloat/fast_float/+archive/${fast_float_rev}.tar.gz")
-gtest_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/google/googletest/+archive/${gtest_rev}.tar.gz")
 generate_shim_headers_hash=$(prefetch_subdir_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/tools/generate_shim_headers.tar.gz")
 test_fonts_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/test_fonts/+archive/${test_fonts_rev}.tar.gz")
 test_fonts_bundle_object=$(
@@ -123,7 +116,6 @@ test_fonts_bundle_hash=$(
   prefetch file "https://storage.googleapis.com/chromium-fonts/${test_fonts_bundle_object}" \
     | jq -er '.hash'
 )
-simdutf_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/simdutf/+archive/${simdutf_rev}.tar.gz")
 
 tmp=$(mktemp "$script_dir/.sources.json.XXXXXX")
 trap 'rm -f "$tmp"' EXIT
@@ -137,21 +129,13 @@ jq -n \
   --arg build_rev "$build_rev" \
   --arg build_hash "$build_hash" \
   --arg chromium_buildtools_hash "$chromium_buildtools_hash" \
-  --arg abseil_rev "$abseil_rev" \
-  --arg abseil_hash "$abseil_hash" \
   --arg dragonbox_rev "$dragonbox_rev" \
   --arg dragonbox_hash "$dragonbox_hash" \
-  --arg fast_float_rev "$fast_float_rev" \
-  --arg fast_float_hash "$fast_float_hash" \
-  --arg gtest_rev "$gtest_rev" \
-  --arg gtest_hash "$gtest_hash" \
   --arg generate_shim_headers_hash "$generate_shim_headers_hash" \
   --arg test_fonts_rev "$test_fonts_rev" \
   --arg test_fonts_hash "$test_fonts_hash" \
   --arg test_fonts_bundle_object "$test_fonts_bundle_object" \
   --arg test_fonts_bundle_hash "$test_fonts_bundle_hash" \
-  --arg simdutf_rev "$simdutf_rev" \
-  --arg simdutf_hash "$simdutf_hash" \
   '{
     version: {
       major: $major,
@@ -165,22 +149,10 @@ jq -n \
       hash: $build_hash
     },
     chromiumBuildtools: { hash: $chromium_buildtools_hash },
-    abseil: {
-      rev: $abseil_rev,
-      hash: $abseil_hash
-    },
     dragonbox: {
       rev: $dragonbox_rev,
       hash: $dragonbox_hash
     },
-    fastFloat: {
-      rev: $fast_float_rev,
-      hash: $fast_float_hash
-    },
-    gtest: {
-      rev: $gtest_rev,
-      hash: $gtest_hash
-    },
     generateShimHeaders: { hash: $generate_shim_headers_hash },
     testFonts: {
       rev: $test_fonts_rev,
@@ -189,10 +161,6 @@ jq -n \
         object: $test_fonts_bundle_object,
         hash: $test_fonts_bundle_hash
       }
-    },
-    simdutf: {
-      rev: $simdutf_rev,
-      hash: $simdutf_hash
     }
   }' > "$tmp"
 
diff --git a/pkgs/by-name/pd/pdfium/use-system-lcms2.patch b/pkgs/by-name/pd/pdfium/use-system-lcms2.patch
new file mode 100644
index 000000000000..b6befe87f6b4
--- /dev/null
+++ b/pkgs/by-name/pd/pdfium/use-system-lcms2.patch
@@ -0,0 +1,15 @@
+--- a/core/fxcodec/BUILD.gn
++++ b/core/fxcodec/BUILD.gn
+@@ -129,11 +129,10 @@ source_set("fxcodec") {
+     "../../:pdfium_noshorten_config",
+   ]
+   public_deps = [
+-    "../../third_party:fx_lcms2",
++    "../../third_party:lcms2",
+     "../fxcrt",
+   ]
+   deps = [
+-    "../../third_party:lcms2",
+     "../../third_party:libopenjpeg2",
+     "../../third_party:zlib",
+     "../fxge",
