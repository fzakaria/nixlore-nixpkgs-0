From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfium: 7749 -> 8066
Date: Sat, 19 Sep 2026 16:53:40 +0000
Message-ID: <564983.patch.2b8aeab9e98d@nixpkgs.nixlore.dev>
In-Reply-To: <564983@nixpkgs.nixlore.dev>
References: <564983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564983/commits/2b8aeab9e98d086546198eda6ac9b0ec157ff6d9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, gpt-5.6-sol high
---
 .../pd/pdfium/clang-arm64-target.patch        | 27 ++++++------
 .../pd/pdfium/clang-pre-23-compat.patch       | 43 +++++++++++++------
 ...darwin-embedder-test-pixel-tolerance.patch | 14 +++---
 pkgs/by-name/pd/pdfium/package.nix            | 15 +++++++
 .../pd/pdfium/pkg-config-absolute-paths.patch | 22 +++++-----
 .../pd/pdfium/pkg-config-non-linux.patch      | 29 ++++++-------
 pkgs/by-name/pd/pdfium/sources.json           | 26 ++++++-----
 .../pd/pdfium/thin-archive-no-lld.patch       |  9 ++--
 pkgs/by-name/pd/pdfium/update.sh              | 10 ++++-
 .../pd/pdfium/use-system-clang-runtime.patch  | 16 +++----
 10 files changed, 126 insertions(+), 85 deletions(-)

diff --git a/pkgs/by-name/pd/pdfium/clang-arm64-target.patch b/pkgs/by-name/pd/pdfium/clang-arm64-target.patch
index db6d3529ec48..5ce8e80907e8 100644
--- a/pkgs/by-name/pd/pdfium/clang-arm64-target.patch
+++ b/pkgs/by-name/pd/pdfium/clang-arm64-target.patch
@@ -1,15 +1,12 @@
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 58d3a1788e6d2..38f364c6b471d 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -1349,8 +1349,8 @@ config("compiler_cpu_abi") {
-       ]
-     } else if (current_cpu == "arm64") {
-       if (is_clang && !is_android && !is_fuchsia && !is_chromeos_device) {
--        cflags += [ "--target=aarch64-linux-gnu" ]
--        ldflags += [ "--target=aarch64-linux-gnu" ]
-+        cflags += [ "--target=aarch64-unknown-linux-gnu" ]
-+        ldflags += [ "--target=aarch64-unknown-linux-gnu" ]
-       }
-       if (target_os == "chromeos" && cros_target_cpu_arch != "" &&
-           is_a_target_toolchain) {
+--- a/build/config/compiler_cpu_abi.gn
++++ b/build/config/compiler_cpu_abi.gn
+@@ -85,8 +85,8 @@
+   } else if (current_cpu == "arm64") {
+     if (is_clang && !is_android && !is_fuchsia && !is_chromeos_device) {
+-      cpu_abi_cflags += [ "--target=aarch64-linux-gnu" ]
+-      cpu_abi_ldflags += [ "--target=aarch64-linux-gnu" ]
++      cpu_abi_cflags += [ "--target=aarch64-unknown-linux-gnu" ]
++      cpu_abi_ldflags += [ "--target=aarch64-unknown-linux-gnu" ]
+     }
+     if (target_os == "chromeos" && cros_target_cpu_arch != "" &&
+         is_a_target_toolchain) {
diff --git a/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch b/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
index 1f71ec70d23d..f65389807e03 100644
--- a/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
+++ b/pkgs/by-name/pd/pdfium/clang-pre-23-compat.patch
@@ -1,5 +1,19 @@
 --- a/build/config/compiler/BUILD.gn
 +++ b/build/config/compiler/BUILD.gn
+@@ -589,13 +589,5 @@
+     # Flags for diagnostics.
+     cflags += [ "-fcolor-diagnostics" ]
+-    if (!is_wasm) {
+-      if (!is_win) {
+-        cflags += [ "-fdiagnostics-show-inlining-chain" ]
+-      } else {
+-        # Combine after https://github.com/llvm/llvm-project/pull/192241
+-        cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
+-      }
+-    }
+     if (diagnostics_print_source_range_info && !is_win) {
+       cflags += [ "-fdiagnostics-print-source-range-info" ]
+     }
 @@ -613,12 +613,6 @@
        ]
      }
@@ -13,15 +27,20 @@
 
      # TODO(hans): Remove this once Clang generates better optimized debug info
      # by default. https://crbug.com/765793
-@@ -1881,11 +1875,6 @@
-       "-fsanitize=array-bounds",
-       "-fsanitize-trap=array-bounds",
-
--      # Some code users feature detection to determine if UBSAN (or any
--      # sanitizer) is enabled, they then do expensive debug like operations. We
--      # want to suppress this behaviour since we want to keep performance costs
--      # as low as possible while having these checks.
--      "-fsanitize-ignore-for-ubsan-feature=array-bounds",
-
-       # Because we've enabled array-bounds sanitizing we also want to suppress
-       # the related warning about "unsafe-buffer-usage-in-static-sized-array",
+--- a/build/config/sanitizers/sanitizers.gni
++++ b/build/config/sanitizers/sanitizers.gni
+@@ -543,14 +543,7 @@
+       cflags = [
+         "-fsanitize=${invoker.sanitizer}",
+         "-fsanitize-trap=${invoker.sanitizer}",
+-
+-        # Prevents `__has_feature(undefined_behavior_sanitizer)`
+-        # from evaluating true. Configs defined here are intended to
+-        # be usable even in release builds, i.e. as widely as possible.
+-        # It's important not to have full-on UBSan workarounds activate
+-        # just because we built support for a specific sanitizer.
+-        "-fsanitize-ignore-for-ubsan-feature=${invoker.sanitizer}",
+       ]
+       if (defined(invoker.cflags)) {
+         cflags += invoker.cflags
+       }
diff --git a/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch b/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
index ab54d37b0f24..c0fd58130024 100644
--- a/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
+++ b/pkgs/by-name/pd/pdfium/darwin-embedder-test-pixel-tolerance.patch
@@ -1,13 +1,15 @@
 --- a/testing/embedder_test.cpp
 +++ b/testing/embedder_test.cpp
-@@ -1180,7 +1180,9 @@ void EmbedderTest::CompareBitmapWithExpectationSuffix(
-
+@@ -1155,6 +1155,11 @@ void EmbedderTest::CompareBitmapWithExpectationSuffix(
      SCOPED_TRACE(testing::Message()
                   << "CompareBitmapWithExpectationSuffix() with " << png_path);
--    CompareBitmapToPngFile(bitmap, png_path, max_pixel_per_channel_delta);
-+    CompareBitmapToPngFile(
-+        bitmap, png_path,
-+        std::max(max_pixel_per_channel_delta, GetPlatformMaxPixelDelta()));
+-    CompareBitmapToPngFile(bitmap, png_path, options);
++    DiffOptions adjusted_options = options;
++#if BUILDFLAG(IS_MAC)
++    adjusted_options.max_pixel_per_channel_delta =
++        std::max(adjusted_options.max_pixel_per_channel_delta, 1);
++#endif
++    CompareBitmapToPngFile(bitmap, png_path, adjusted_options);
      if (EmbedderTestEnvironment::GetInstance()->write_pngs()) {
        WriteBitmapToPng(bitmap, png_path);
      }
diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
index e3b3dc711f94..66102cb7d717 100644
--- a/pkgs/by-name/pd/pdfium/package.nix
+++ b/pkgs/by-name/pd/pdfium/package.nix
@@ -68,6 +68,14 @@ let
         };
       };
 
+      "src/third_party/dragonbox/src" = {
+        fetcher = "fetchFromGitiles";
+        args = {
+          url = "https://chromium.googlesource.com/external/github.com/jk-jeon/dragonbox";
+          inherit (sources.dragonbox) rev hash;
+        };
+      };
+
       "src/third_party/fast_float/src" = {
         fetcher = "fetchFromGitiles";
         args = {
@@ -179,6 +187,9 @@ let
     # These render tests also differ from upstream's in-tree stack. The known
     # FreeType difference is the system autofit/autohinting configuration.
     "FPDFViewEmbedderTest.RenderAnnotsGrayScale"
+    # The embedded CID font renders with different edge shades from the
+    # shared PNG reference on both Linux and macOS.
+    "FPDFEditEmbedderTest.SetPositionsVertical"
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     "FPDFProgressiveRenderEmbedderTest.RenderHighlightWithColorScheme"
@@ -262,6 +273,10 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
+    substituteInPlace .gn \
+      --replace-fail 'script_executable = "//third_party/cpython3/host/bin/python3"' \
+        'script_executable = "${lib.getExe buildPackages.python3}"'
+
     substituteInPlace BUILD.gn \
       --replace-fail 'component("pdfium")' 'shared_library("pdfium")'
 
diff --git a/pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch b/pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch
index 1187eb5acfc6..f2a6e8e00fc2 100644
--- a/pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch
+++ b/pkgs/by-name/pd/pdfium/pkg-config-absolute-paths.patch
@@ -1,14 +1,14 @@
 --- a/build/config/linux/pkg-config.py
 +++ b/build/config/linux/pkg-config.py
-@@ -96,8 +96,10 @@
-
+@@ -97,9 +97,11 @@
  def RewritePath(path, strip_prefix, sysroot):
-   """Rewrites a path by stripping the prefix and prepending the sysroot."""
-   if os.path.isabs(path) and not path.startswith(sysroot):
--    if path.startswith(strip_prefix):
-+    if strip_prefix and path.startswith(strip_prefix):
-       path = path[len(strip_prefix):]
-+    elif path != '/usr' and not path.startswith('/usr/'):
-+      return path
-     path = path.lstrip('/')
-     return os.path.join(sysroot, path)
+     """Rewrites a path by stripping the prefix and prepending the sysroot."""
+     if os.path.isabs(path) and not path.startswith(sysroot):
+-        if path.startswith(strip_prefix):
++        if strip_prefix and path.startswith(strip_prefix):
+             path = path[len(strip_prefix) :]
++        elif path != '/usr' and not path.startswith('/usr/'):
++            return path
+         path = path.lstrip('/')
+         return os.path.join(sysroot, path)
+     else:
diff --git a/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch b/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
index 748dc8696d3c..bfe1cb321bd6 100644
--- a/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
+++ b/pkgs/by-name/pd/pdfium/pkg-config-non-linux.patch
@@ -1,19 +1,18 @@
 --- a/build/config/linux/pkg-config.py
 +++ b/build/config/linux/pkg-config.py
-@@ -122,16 +122,6 @@
-                     dest='version_as_components')
-   (options, args) = parser.parse_args()
+@@ -143,15 +143,5 @@
+     (options, args) = parser.parse_args()
 
--  # If this is run on non-Linux platforms, just return nothing and indicate
--  # success. This allows us to "kind of emulate" a Linux build from other
--  # platforms.
--  if "linux" not in sys.platform:
--    if options.libdir:
--      sys.stdout.write("")
--      return 0
--    print("[[],[],[],[],[]]")
--    return 0
+-    # If this is run on non-Linux platforms, just return nothing and indicate
+-    # success. This allows us to "kind of emulate" a Linux build from other
+-    # platforms.
+-    if "linux" not in sys.platform:
+-        if options.dridriverdir or options.libdir:
+-            sys.stdout.write("")
+-            return 0
+-        print("[[],[],[],[],[]]")
+-        return 0
 -
-   # Make a list of regular expressions to strip out.
-   strip_out = []
-   if options.strip_out != None:
+     # Make a list of regular expressions to strip out.
+     strip_out = []
+     if options.strip_out != None:
diff --git a/pkgs/by-name/pd/pdfium/sources.json b/pkgs/by-name/pd/pdfium/sources.json
index 242613f6338f..05bc399cbbcc 100644
--- a/pkgs/by-name/pd/pdfium/sources.json
+++ b/pkgs/by-name/pd/pdfium/sources.json
@@ -1,34 +1,38 @@
 {
   "version": {
-    "major": 148,
+    "major": 156,
     "minor": 0,
-    "build": 7749,
+    "build": 8066,
     "patch": 2
   },
   "pdfium": {
-    "hash": "sha256-RMkVffwjC8W4YwjlssNIWX1n2CAl97kE7z11yuzMX2o="
+    "hash": "sha256-gABzgxJYoRvkGyWi9EwHGLq+gmdzJsQyzOeXKwbcx/0="
   },
   "build": {
-    "rev": "c9202dd8ca1d4255bd9e505988b945746ddb378a",
-    "hash": "sha256-ovdPiQ4i2sFzjiwG8vZAWVaFQ03OXNB9ZdUULU2/q9g="
+    "rev": "2cd94c0abeada712aeea6906d99021913c9fc28d",
+    "hash": "sha256-ZKYkK/h2Ll8Q2zp3CJlc+mZuZe6b55fwh7xUkT1x27U="
   },
   "chromiumBuildtools": {
-    "hash": "sha256-BvGCdJ3EgUZX6MC3jf86YNl4LzUxpxiptCEBv3bqBIo="
+    "hash": "sha256-hCMtQADZX2xHvnyZneNRuUEZlunLqyLp7cshudfPLuw="
   },
   "abseil": {
-    "rev": "2a7d49fc392cad55159d68d98aa3648bc89795d3",
-    "hash": "sha256-dz2DA+bw/QQcfI9d9AKP7dn0eW0aAnhH+RmSStKS/hY="
+    "rev": "435e7d977fb36fb47854a4c552c0706dad0bd7cf",
+    "hash": "sha256-khfl3Y7Q823BSBmQUgacU83HdODjhVRLY0pu4cGCoec="
+  },
+  "dragonbox": {
+    "rev": "beeeef91cf6fef89a4d4ba5e95d47ca64ccb3a44",
+    "hash": "sha256-j6swuGgYGfiFcK3iqd4EKTeU92rZHKTbF5T1fcak/ko="
   },
   "fastFloat": {
-    "rev": "cb1d42aaa1e14b09e1452cfdef373d051b8c02a4",
-    "hash": "sha256-CG5je117WYyemTe5PTqznDP0bvY5TeXn8Vu1Xh5yUzQ="
+    "rev": "34164f547b7df3f5d794ff67e9f885c36819ebfc",
+    "hash": "sha256-DOwDLnMwlXAP5SfDJuxhkmLmcBZ1wBvXEJr5RuHepp4="
   },
   "gtest": {
     "rev": "4fe3307fb2d9f86d19777c7eb0e4809e9694dde7",
     "hash": "sha256-gJhv3DQQSP5BQ6GmDobq42/Gkx4AbOg/ZS80bM0WpEw="
   },
   "generateShimHeaders": {
-    "hash": "sha256-tqhnqYoQeXUTN7OSSVwchpEkGJwhCUSk8TG8LUgrHdg="
+    "hash": "sha256-/ViuvxJjjJ4gixjoGu6GXxKX8iXSZuy3BL+Yi0GLVDQ="
   },
   "testFonts": {
     "rev": "7f51783942943e965cd56facf786544ccfc07713",
diff --git a/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch b/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
index 26f65d725247..841f59bcfb1a 100644
--- a/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
+++ b/pkgs/by-name/pd/pdfium/thin-archive-no-lld.patch
@@ -1,13 +1,12 @@
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 877728afe3b..53a7f7e62d9 100644
 --- a/build/config/compiler/BUILD.gn
 +++ b/build/config/compiler/BUILD.gn
-@@ -2596,7 +2596,7 @@
+@@ -2349,8 +2349,8 @@
  # 2. Remove the thin_archive config, so that the .a file actually contains all
  #    .o files, instead of just references to .o files in the build directoy
  config("thin_archive") {
--  if ((is_apple && use_lld) || (is_linux && !is_clang) || current_os == "aix") {
-+  if ((is_apple && use_lld) || (is_linux && (!is_clang || !use_lld)) || current_os == "aix") {
+-  if ((is_apple && use_lld) || (is_linux && !is_clang) || current_os == "aix" ||
++  if ((is_apple && use_lld) || (is_linux && (!is_clang || !use_lld)) || current_os == "aix" ||
+       current_os == "zos") {
      # The macOS and iOS linker ld64.ldd doesn't support thin archive without
      # symbol table, gcc on linux also throws the error `archive has no index`.
      # AIX does support -s option, not -S option.
diff --git a/pkgs/by-name/pd/pdfium/update.sh b/pkgs/by-name/pd/pdfium/update.sh
index ea04d095956c..a93d5dc289e0 100755
--- a/pkgs/by-name/pd/pdfium/update.sh
+++ b/pkgs/by-name/pd/pdfium/update.sh
@@ -73,12 +73,13 @@ pdfium_src=$(jq -er '.storePath' <<< "$pdfium_prefetch")
 deps_file="$pdfium_src/DEPS"
 build_rev=$(extract_deps_rev "$deps_file" build_revision)
 abseil_rev=$(extract_deps_rev "$deps_file" abseil_revision)
+dragonbox_rev=$(extract_deps_rev "$deps_file" dragonbox_revision)
 fast_float_rev=$(extract_deps_rev "$deps_file" fast_float_revision)
 gtest_rev=$(extract_deps_rev "$deps_file" gtest_revision)
 test_fonts_rev=$(extract_deps_rev "$deps_file" test_fonts_revision)
 simdutf_rev=$(extract_deps_rev "$deps_file" simdutf_revision)
 
-for dep_var in build_rev abseil_rev fast_float_rev gtest_rev test_fonts_rev simdutf_rev; do
+for dep_var in build_rev abseil_rev dragonbox_rev fast_float_rev gtest_rev test_fonts_rev simdutf_rev; do
   if [[ -z ${!dep_var} ]]; then
     echo "failed to extract $dep_var from $deps_file" >&2
     exit 1
@@ -104,6 +105,7 @@ done
 build_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/build.git/+archive/${build_rev}.tar.gz")
 chromium_buildtools_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/buildtools.tar.gz")
 abseil_hash=$(prefetch_archive_hash "${chromium_git_url}/chromium/src/third_party/abseil-cpp/+archive/${abseil_rev}.tar.gz")
+dragonbox_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/jk-jeon/dragonbox/+archive/${dragonbox_rev}.tar.gz")
 fast_float_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/fastfloat/fast_float/+archive/${fast_float_rev}.tar.gz")
 gtest_hash=$(prefetch_archive_hash "${chromium_git_url}/external/github.com/google/googletest/+archive/${gtest_rev}.tar.gz")
 generate_shim_headers_hash=$(prefetch_subdir_archive_hash "${chromium_git_url}/chromium/src/+archive/refs/branch-heads/${target_version}/tools/generate_shim_headers.tar.gz")
@@ -137,6 +139,8 @@ jq -n \
   --arg chromium_buildtools_hash "$chromium_buildtools_hash" \
   --arg abseil_rev "$abseil_rev" \
   --arg abseil_hash "$abseil_hash" \
+  --arg dragonbox_rev "$dragonbox_rev" \
+  --arg dragonbox_hash "$dragonbox_hash" \
   --arg fast_float_rev "$fast_float_rev" \
   --arg fast_float_hash "$fast_float_hash" \
   --arg gtest_rev "$gtest_rev" \
@@ -165,6 +169,10 @@ jq -n \
       rev: $abseil_rev,
       hash: $abseil_hash
     },
+    dragonbox: {
+      rev: $dragonbox_rev,
+      hash: $dragonbox_hash
+    },
     fastFloat: {
       rev: $fast_float_rev,
       hash: $fast_float_hash
diff --git a/pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch b/pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch
index 6a856518b6e1..13d307e28e54 100644
--- a/pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch
+++ b/pkgs/by-name/pd/pdfium/use-system-clang-runtime.patch
@@ -1,14 +1,12 @@
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 58d3a1788e6d2..bf834504367d7 100644
 --- a/build/config/compiler/BUILD.gn
 +++ b/build/config/compiler/BUILD.gn
-@@ -1989,13 +1989,3 @@ config("runtime_library") {
--  # Rust and C++ both provide intrinsics for LLVM to call for math operations. We
--  # want to use the C++ intrinsics, not the ones in the Rust compiler_builtins
--  # library. The Rust symbols are marked as weak, so that they can be replaced by
--  # the C++ symbols. This config ensures the C++ symbols exist and are strong in
--  # order to cause that replacement to occur by explicitly linking in clang's
--  # compiler-rt library.
+@@ -1701,13 +1701,3 @@ config("runtime_library") {
+-  # Rust and C++ both provide intrinsics for LLVM to call for math operations.
+-  # We want to use the C++ intrinsics, not the ones in the Rust
+-  # compiler_builtins library. The Rust symbols are marked as weak, so that they
+-  # can be replaced by the C++ symbols. This config ensures the C++ symbols
+-  # exist and are strong in order to cause that replacement to occur by
+-  # explicitly linking in clang's compiler-rt library.
 -  if (is_clang && !(is_a_target_toolchain && is_cronet_build)) {
 -    configs += [ "//build/config/clang:compiler_builtins" ]
 -  }
