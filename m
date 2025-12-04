From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] drop catch2_3
Date: Thu, 04 Dec 2025 06:54:52 +0000
Message-ID: <467748.patch.efb99f0b3976@nixpkgs.nixlore.dev>
In-Reply-To: <467748@nixpkgs.nixlore.dev>
References: <467748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467748/commits/efb99f0b397689bca44e3f5308f06391aaba86b5
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/prusa-slicer/default.nix             |  4 +-
 pkgs/by-name/ca/catch2/package.nix            | 71 +++++++++++++----
 .../clang-20-disable-broken-test.patch        | 15 ----
 pkgs/by-name/ca/catch2_3/package.nix          | 77 -------------------
 pkgs/by-name/cr/crow/package.nix              |  4 +-
 pkgs/by-name/dc/dcgm/package.nix              |  4 +-
 pkgs/by-name/do/dolfinx/package.nix           |  4 +-
 pkgs/by-name/dy/dynarmic/package.nix          |  6 +-
 pkgs/by-name/fe/fex/package.nix               |  4 +-
 pkgs/by-name/fi/fire/package.nix              |  6 +-
 .../gn/gnome-system-monitor/package.nix       |  4 +-
 pkgs/by-name/in/influxdb-cxx/package.nix      |  4 +-
 pkgs/by-name/in/integratorxx/package.nix      |  4 +-
 pkgs/by-name/ja/jarowinkler-cpp/package.nix   |  4 +-
 pkgs/by-name/li/libbgcode/package.nix         |  4 +-
 pkgs/by-name/li/libkazv/package.nix           |  4 +-
 pkgs/by-name/li/libkeyfinder/package.nix      |  4 +-
 pkgs/by-name/li/libunicode/package.nix        |  4 +-
 pkgs/by-name/nu/nuspell/package.nix           |  4 +-
 pkgs/by-name/pr/progress-tracker/package.nix  |  4 +-
 pkgs/by-name/ra/rapidfuzz-cpp/package.nix     |  4 +-
 .../re/reaper-reapack-extension/linux.nix     |  4 +-
 pkgs/by-name/re/recastnavigation/package.nix  |  4 +-
 pkgs/by-name/re/restinio/package.nix          |  4 +-
 pkgs/by-name/so/sonic-pi/package.nix          |  4 +-
 pkgs/by-name/sp/spdlog/package.nix            |  4 +-
 pkgs/by-name/sv/sv-lang/package.nix           |  6 +-
 pkgs/by-name/ti/tiledb/package.nix            |  3 +-
 pkgs/by-name/vk/vk-bootstrap/package.nix      | 24 +++---
 pkgs/by-name/wa/waybar/package.nix            |  4 +-
 pkgs/by-name/xp/xpano/package.nix             |  4 +-
 .../packages/cudnn-frontend/package.nix       |  4 +-
 .../python-modules/rdkit/default.nix          |  4 +-
 pkgs/top-level/all-packages.nix               |  4 +-
 34 files changed, 132 insertions(+), 180 deletions(-)
 delete mode 100644 pkgs/by-name/ca/catch2_3/clang-20-disable-broken-test.patch
 delete mode 100644 pkgs/by-name/ca/catch2_3/package.nix

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 947500522390..9b3b46680c07 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -33,7 +33,7 @@
   xorg,
   libbgcode,
   heatshrink,
-  catch2_3,
+  catch2,
   webkitgtk_4_1,
   ctestCheckHook,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libX11
     libbgcode
     heatshrink
-    catch2_3
+    catch2
     webkitgtk_4_1
     z3
     nlohmann_json
diff --git a/pkgs/by-name/ca/catch2/package.nix b/pkgs/by-name/ca/catch2/package.nix
index 087ad0923f26..586fa9f3d9ed 100644
--- a/pkgs/by-name/ca/catch2/package.nix
+++ b/pkgs/by-name/ca/catch2/package.nix
@@ -3,30 +3,75 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  python3,
+  spdlog,
 }:
 
 stdenv.mkDerivation rec {
   pname = "catch2";
-  version = "2.13.10";
+  version = "3.11.0";
 
   src = fetchFromGitHub {
     owner = "catchorg";
     repo = "Catch2";
-    rev = "v${version}";
-    sha256 = "sha256-XnT2ziES94Y4uzWmaxSw7nWegJFQjAqFUG8PkwK5nLU=";
+    tag = "v${version}";
+    hash = "sha256-7Dx7PhtRwkbo8vHF57sAns2fQZ442D3cMyCt25RvzJc=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  patches = lib.optionals stdenv.cc.isClang [
+    # This test fails to compile with Clang 20
+    # See: https://github.com/catchorg/Catch2/issues/2991
+    ./clang-20-disable-broken-test.patch
+  ];
 
-  cmakeFlags = [ "-H.." ];
+  postPatch = ''
+    substituteInPlace CMake/*.pc.in \
+      --replace-fail "\''${prefix}/" ""
+  '';
 
-  meta = with lib; {
-    description = "Multi-paradigm automated test framework for C++ and Objective-C (and, maybe, C)";
-    homepage = "http://catch-lib.net";
-    license = licenses.boost;
-    maintainers = with maintainers; [
-      edwtjo
-    ];
-    platforms = with platforms; unix ++ windows;
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  hardeningDisable = [ "trivialautovarinit" ];
+
+  cmakeFlags = [
+    "-DCATCH_DEVELOPMENT_BUILD=ON"
+    "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
+    "-DCATCH_ENABLE_WERROR=OFF"
+  ]
+  ++ lib.optionals (stdenv.cc.isClang && doCheck) [
+    # test has a faulty path normalization technique that won't work in
+    # our darwin/LLVM build environment https://github.com/catchorg/Catch2/issues/1691
+    "-DCMAKE_CTEST_ARGUMENTS=-E;ApprovalTests"
+  ];
+
+  env =
+    lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
+      # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
+      NIX_CFLAGS_COMPILE = "-msse2 -mfpmath=sse";
+    }
+    // lib.optionalAttrs (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) {
+      # Build failure caused by -Werror: https://github.com/catchorg/Catch2/issues/2808
+      NIX_CFLAGS_COMPILE = "-Wno-error=cast-align";
+    };
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    python3
+  ];
+
+  passthru.tests = {
+    inherit spdlog;
+  };
+
+  meta = {
+    description = "Modern, C++-native, test framework for unit-tests";
+    homepage = "https://github.com/catchorg/Catch2";
+    changelog = "https://github.com/catchorg/Catch2/blob/${src.tag}/docs/release-notes.md";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ dotlambda ];
+    platforms = with lib.platforms; unix ++ windows;
   };
 }
diff --git a/pkgs/by-name/ca/catch2_3/clang-20-disable-broken-test.patch b/pkgs/by-name/ca/catch2_3/clang-20-disable-broken-test.patch
deleted file mode 100644
index 372243455aed..000000000000
--- a/pkgs/by-name/ca/catch2_3/clang-20-disable-broken-test.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/tests/SelfTest/UsageTests/Misc.tests.cpp b/tests/SelfTest/UsageTests/Misc.tests.cpp
-index 3697f0695c..8c10aace7b 100644
---- a/tests/SelfTest/UsageTests/Misc.tests.cpp
-+++ b/tests/SelfTest/UsageTests/Misc.tests.cpp
-@@ -384,10 +384,6 @@
-     REQUIRE(x.size() > 0);
- }
- 
--TEMPLATE_PRODUCT_TEST_CASE("Product with differing arities", "[template][product]", std::tuple, (int, (int, double), (int, double, float))) {
--    REQUIRE(std::tuple_size<TestType>::value >= 1);
--}
--
- using MyTypes = std::tuple<int, char, float>;
- TEMPLATE_LIST_TEST_CASE("Template test case with test types specified inside std::tuple", "[template][list]", MyTypes)
- {
diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
deleted file mode 100644
index 586fa9f3d9ed..000000000000
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python3,
-  spdlog,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "catch2";
-  version = "3.11.0";
-
-  src = fetchFromGitHub {
-    owner = "catchorg";
-    repo = "Catch2";
-    tag = "v${version}";
-    hash = "sha256-7Dx7PhtRwkbo8vHF57sAns2fQZ442D3cMyCt25RvzJc=";
-  };
-
-  patches = lib.optionals stdenv.cc.isClang [
-    # This test fails to compile with Clang 20
-    # See: https://github.com/catchorg/Catch2/issues/2991
-    ./clang-20-disable-broken-test.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace CMake/*.pc.in \
-      --replace-fail "\''${prefix}/" ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  hardeningDisable = [ "trivialautovarinit" ];
-
-  cmakeFlags = [
-    "-DCATCH_DEVELOPMENT_BUILD=ON"
-    "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
-    "-DCATCH_ENABLE_WERROR=OFF"
-  ]
-  ++ lib.optionals (stdenv.cc.isClang && doCheck) [
-    # test has a faulty path normalization technique that won't work in
-    # our darwin/LLVM build environment https://github.com/catchorg/Catch2/issues/1691
-    "-DCMAKE_CTEST_ARGUMENTS=-E;ApprovalTests"
-  ];
-
-  env =
-    lib.optionalAttrs stdenv.hostPlatform.isx86_32 {
-      # Tests fail on x86_32 if compiled with x87 floats: https://github.com/catchorg/Catch2/issues/2796
-      NIX_CFLAGS_COMPILE = "-msse2 -mfpmath=sse";
-    }
-    // lib.optionalAttrs (stdenv.hostPlatform.isRiscV || stdenv.hostPlatform.isAarch32) {
-      # Build failure caused by -Werror: https://github.com/catchorg/Catch2/issues/2808
-      NIX_CFLAGS_COMPILE = "-Wno-error=cast-align";
-    };
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    python3
-  ];
-
-  passthru.tests = {
-    inherit spdlog;
-  };
-
-  meta = {
-    description = "Modern, C++-native, test framework for unit-tests";
-    homepage = "https://github.com/catchorg/Catch2";
-    changelog = "https://github.com/catchorg/Catch2/blob/${src.tag}/docs/release-notes.md";
-    license = lib.licenses.boost;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    platforms = with lib.platforms; unix ++ windows;
-  };
-}
diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
index ec2898d65c10..7454492ddc20 100644
--- a/pkgs/by-name/cr/crow/package.nix
+++ b/pkgs/by-name/cr/crow/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  catch2_3,
+  catch2,
   asio,
   python3,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
   checkInputs = [
-    catch2_3
+    catch2
   ];
 
   meta = {
diff --git a/pkgs/by-name/dc/dcgm/package.nix b/pkgs/by-name/dc/dcgm/package.nix
index 0c43d7b3bbe1..6e9b09606476 100644
--- a/pkgs/by-name/dc/dcgm/package.nix
+++ b/pkgs/by-name/dc/dcgm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoAddDriverRunpath,
-  catch2_3,
+  catch2,
   cmake,
   ctestCheckHook,
   coreutils,
@@ -115,7 +115,7 @@ stdenv.mkDerivation {
   buildInputs = [
     # Header-only
     boost186
-    catch2_3
+    catch2
     plog.dev
     tclap_1_4
 
diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index a44c7e147ce6..4fa6893a59f7 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -12,7 +12,7 @@
   kahip,
   adios2,
   python3Packages,
-  catch2_3,
+  catch2,
   withParmetis ? false,
 }:
 let
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       buildInputs = [ finalAttrs.finalPackage ];
 
-      nativeCheckInputs = [ catch2_3 ];
+      nativeCheckInputs = [ catch2 ];
 
       doCheck = true;
 
diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 800e38b15588..3e6c76f16312 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -6,7 +6,7 @@
   ninja,
   boost,
   robin-map,
-  catch2_3,
+  catch2,
   fmt,
   xbyak,
   zydis,
@@ -53,7 +53,7 @@ let
     ];
 
     checkInputs = [
-      catch2_3
+      catch2
     ];
 
     doCheck = true;
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   checkInputs = [
-    catch2_3
+    catch2
     oaknut
   ];
 
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 62da7dd5f4b8..fef0761a2fa5 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -12,7 +12,7 @@
   libxml2,
   openssl,
   range-v3,
-  catch2_3,
+  catch2,
   nasm,
   buildEnv,
   writeText,
@@ -206,7 +206,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   nativeCheckInputs = [ nasm ];
-  checkInputs = [ catch2_3 ];
+  checkInputs = [ catch2 ];
 
   # List not exhaustive, e.g. because they depend on an x86 compiler or some
   # other difficult-to-build test binaries.
diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index 67ea01bc1c43..3cc6920490e3 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   runCommand,
   gitUpdater,
-  catch2_3,
+  catch2,
   cmake,
   fontconfig,
   pkg-config,
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    catch2_3
+    catch2
     fontconfig
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux (
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "CPM_SOURCE_CACHE" "${cpmSourceCache}")
     (lib.cmakeBool "CPM_LOCAL_PACKAGES_ONLY" true)
-    (lib.cmakeFeature "Catch2_SOURCE_DIR" "${catch2_3.src}")
+    (lib.cmakeFeature "Catch2_SOURCE_DIR" "${catch2.src}")
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/gn/gnome-system-monitor/package.nix b/pkgs/by-name/gn/gnome-system-monitor/package.nix
index 6a5ea9560478..6aa421917e87 100644
--- a/pkgs/by-name/gn/gnome-system-monitor/package.nix
+++ b/pkgs/by-name/gn/gnome-system-monitor/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   gtkmm4,
   bash,
-  catch2_3,
+  catch2,
   gtk4,
   libadwaita,
   glib,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bash
-    catch2_3
+    catch2
     gtk4
     libadwaita
     glib
diff --git a/pkgs/by-name/in/influxdb-cxx/package.nix b/pkgs/by-name/in/influxdb-cxx/package.nix
index 073934c53830..58f16cf975d0 100644
--- a/pkgs/by-name/in/influxdb-cxx/package.nix
+++ b/pkgs/by-name/in/influxdb-cxx/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   boost,
-  catch2_3,
+  catch2,
   libcpr_1_10_5,
   trompeloeil,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcpr_1_10_5
   ]
   ++ lib.optionals finalAttrs.finalPackage.doCheck [
-    catch2_3
+    catch2
     trompeloeil
   ];
 
diff --git a/pkgs/by-name/in/integratorxx/package.nix b/pkgs/by-name/in/integratorxx/package.nix
index 69d95306991b..175221d9d1ad 100644
--- a/pkgs/by-name/in/integratorxx/package.nix
+++ b/pkgs/by-name/in/integratorxx/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
-  catch2_3,
+  catch2,
 }:
 
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
-  checkInputs = [ catch2_3 ];
+  checkInputs = [ catch2 ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/ja/jarowinkler-cpp/package.nix b/pkgs/by-name/ja/jarowinkler-cpp/package.nix
index 80333b4dd390..64f51711eb2c 100644
--- a/pkgs/by-name/ja/jarowinkler-cpp/package.nix
+++ b/pkgs/by-name/ja/jarowinkler-cpp/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  catch2_3,
+  catch2,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeCheckInputs = [
-    catch2_3
+    catch2
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/li/libbgcode/package.nix b/pkgs/by-name/li/libbgcode/package.nix
index d6348bc29edd..a095b68a0063 100644
--- a/pkgs/by-name/li/libbgcode/package.nix
+++ b/pkgs/by-name/li/libbgcode/package.nix
@@ -7,7 +7,7 @@
   heatshrink,
   zlib,
   boost,
-  catch2_3,
+  catch2,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libbgcode";
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   checkInputs = [
-    catch2_3
+    catch2
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/li/libkazv/package.nix b/pkgs/by-name/li/libkazv/package.nix
index e4206da49575..00d28ee16077 100644
--- a/pkgs/by-name/li/libkazv/package.nix
+++ b/pkgs/by-name/li/libkazv/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   boost,
-  catch2_3,
+  catch2,
   cmake,
   cryptopp,
   immer,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  checkInputs = [ catch2_3 ];
+  checkInputs = [ catch2 ];
 
   meta = {
     description = "Matrix client sdk built upon lager and the value-oriented design it enables";
diff --git a/pkgs/by-name/li/libkeyfinder/package.nix b/pkgs/by-name/li/libkeyfinder/package.nix
index f25158df9913..cb4d90fbc018 100644
--- a/pkgs/by-name/li/libkeyfinder/package.nix
+++ b/pkgs/by-name/li/libkeyfinder/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   fftw,
-  catch2_3,
+  catch2,
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ fftw ];
 
-  nativeCheckInputs = [ catch2_3 ];
+  nativeCheckInputs = [ catch2 ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/li/libunicode/package.nix b/pkgs/by-name/li/libunicode/package.nix
index fdf88d026ab2..d1a0f6850d4c 100644
--- a/pkgs/by-name/li/libunicode/package.nix
+++ b/pkgs/by-name/li/libunicode/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchzip,
   cmake,
-  catch2_3,
+  catch2,
   fmt,
   python3,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (final: {
     python3
   ];
   buildInputs = [
-    catch2_3
+    catch2
     fmt
   ];
 
diff --git a/pkgs/by-name/nu/nuspell/package.nix b/pkgs/by-name/nu/nuspell/package.nix
index bff48444c8b8..e526fddf9f24 100644
--- a/pkgs/by-name/nu/nuspell/package.nix
+++ b/pkgs/by-name/nu/nuspell/package.nix
@@ -8,7 +8,7 @@
   buildPackages,
   pkg-config,
   icu,
-  catch2_3,
+  catch2,
   testers,
   enableManpages ? buildPackages.pandoc.compiler.bootstrapAvailable,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enableManpages buildPackages.pandoc;
 
   strictDeps = true;
-  buildInputs = [ catch2_3 ];
+  buildInputs = [ catch2 ];
 
   propagatedBuildInputs = [ icu ];
 
diff --git a/pkgs/by-name/pr/progress-tracker/package.nix b/pkgs/by-name/pr/progress-tracker/package.nix
index 424e1d4cf030..9e9845b1326d 100644
--- a/pkgs/by-name/pr/progress-tracker/package.nix
+++ b/pkgs/by-name/pr/progress-tracker/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  catch2_3,
+  catch2,
   cmake,
   fetchFromGitHub,
   gtkmm4,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    catch2_3
+    catch2
     gtkmm4
     libadwaita
     libuuid
diff --git a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
index 3df57342a13e..c5044d7f3fb2 100644
--- a/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
+++ b/pkgs/by-name/ra/rapidfuzz-cpp/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  catch2_3,
+  catch2,
   python3Packages,
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    catch2_3
+    catch2
   ];
 
   passthru = {
diff --git a/pkgs/by-name/re/reaper-reapack-extension/linux.nix b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
index 04fd22b25267..a18ec1da3034 100644
--- a/pkgs/by-name/re/reaper-reapack-extension/linux.nix
+++ b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
@@ -1,6 +1,6 @@
 {
   boost,
-  catch2_3,
+  catch2,
   cmake,
   curl,
   fetchFromGitHub,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    catch2_3
+    catch2
     curl
     libxml2
     openssl
diff --git a/pkgs/by-name/re/recastnavigation/package.nix b/pkgs/by-name/re/recastnavigation/package.nix
index 716c577b8b44..164ef7486a51 100644
--- a/pkgs/by-name/re/recastnavigation/package.nix
+++ b/pkgs/by-name/re/recastnavigation/package.nix
@@ -6,7 +6,7 @@
   libGL,
   SDL2,
   libGLU,
-  catch2_3,
+  catch2,
 }:
 
 stdenv.mkDerivation {
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   doCheck = true;
 
   nativeBuildInputs = [ cmake ];
-  checkInputs = [ catch2_3 ];
+  checkInputs = [ catch2 ];
 
   buildInputs = [
     libGL
diff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
index 4bf8302a89cf..defa1b5ca416 100644
--- a/pkgs/by-name/re/restinio/package.nix
+++ b/pkgs/by-name/re/restinio/package.nix
@@ -11,7 +11,7 @@
   openssl,
   pcre2,
   zlib,
-  catch2_3,
+  catch2,
   # Build with the asio library bundled in boost instead of the standalone asio package.
   with_boost_asio ? false,
 }:
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   buildInputs = [
-    catch2_3
+    catch2
     llhttp
   ];
 
diff --git a/pkgs/by-name/so/sonic-pi/package.nix b/pkgs/by-name/so/sonic-pi/package.nix
index caade728fd53..67045b03ddcb 100644
--- a/pkgs/by-name/so/sonic-pi/package.nix
+++ b/pkgs/by-name/so/sonic-pi/package.nix
@@ -7,7 +7,7 @@
   copyDesktopItems,
   cmake,
   pkg-config,
-  catch2_3,
+  catch2,
   ncurses,
   kdePackages,
   kissfftFloat,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qwt
     kdePackages.qscintilla
     kissfftFloat
-    catch2_3
+    catch2
     crossguid
     reproc
     platform-folders
diff --git a/pkgs/by-name/sp/spdlog/package.nix b/pkgs/by-name/sp/spdlog/package.nix
index d7a205d02b5c..6358cf596c4a 100644
--- a/pkgs/by-name/sp/spdlog/package.nix
+++ b/pkgs/by-name/sp/spdlog/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   fmt,
-  catch2_3,
+  catch2,
   staticBuild ? stdenv.hostPlatform.isStatic,
 
   # passthru
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   # Required to build tests, even if they aren't executed
-  buildInputs = [ catch2_3 ];
+  buildInputs = [ catch2 ];
   propagatedBuildInputs = [ fmt ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/sv/sv-lang/package.nix b/pkgs/by-name/sv/sv-lang/package.nix
index ee4ef1d3c843..61a392a3f467 100644
--- a/pkgs/by-name/sv/sv-lang/package.nix
+++ b/pkgs/by-name/sv/sv-lang/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   boost,
-  catch2_3,
+  catch2,
   cmake,
   ninja,
   fmt,
@@ -49,11 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     mimalloc
     # though only used in tests, cmake will complain its absence when configuring
-    catch2_3
+    catch2
   ];
 
   # TODO: a mysterious linker error occurs when building the unittests on darwin.
-  # The error occurs when using catch2_3 in nixpkgs, not when fetching catch2_3 using CMake
+  # The error occurs when using catch2 (2.3) in nixpkgs, not when fetching catch2 (2.3) using CMake
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = with lib; {
diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 1286d54fb83a..5ccfaa1dbdfe 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -14,7 +14,7 @@
   boost,
   libpqxx,
   clang-tools,
-  catch2_3,
+  catch2,
   python3,
   doxygen,
   fixDarwinDylibNames,
@@ -34,7 +34,6 @@ let
     chmod -R +w $out
     cp -r ${rapidcheck.dev}/* $out
   '';
-  catch2 = catch2_3;
 in
 stdenv.mkDerivation rec {
   pname = "tiledb";
diff --git a/pkgs/by-name/vk/vk-bootstrap/package.nix b/pkgs/by-name/vk/vk-bootstrap/package.nix
index 15ba18a3f10c..f0dc79c9cce2 100644
--- a/pkgs/by-name/vk/vk-bootstrap/package.nix
+++ b/pkgs/by-name/vk/vk-bootstrap/package.nix
@@ -10,17 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "vk-bootstrap";
-  version = "0.7";
-  outputs = [
-    "out"
-    "dev"
-  ];
+  version = "1.4.334";
 
   src = fetchFromGitHub {
     owner = "charles-lunarg";
     repo = "vk-bootstrap";
-    rev = "v${version}";
-    hash = "sha256-X3ANqfplrCF1R494+H5/plcwMH7rbW6zpLA4MZrYaoE=";
+    tag = "v${version}";
+    hash = "sha256-tUh6FTGdIye250Xk6iwsTGEGFh7PYIQPJgmAGxID+1U=";
   };
 
   postPatch = ''
@@ -30,7 +26,13 @@ stdenv.mkDerivation rec {
     sed -i 's=Catch2==g' tests/CMakeLists.txt
   '';
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [
     vulkan-headers
     glfw
@@ -41,11 +43,11 @@ stdenv.mkDerivation rec {
     "-DVK_BOOTSTRAP_VULKAN_HEADER_DIR=${vulkan-headers}/include"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Vulkan Bootstrapping Library";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/charles-lunarg/vk-bootstrap";
-    maintainers = with maintainers; [ shamilton ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ shamilton ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index d915092c3346..0cf3763121dc 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   SDL2,
   alsa-lib,
-  catch2_3,
+  catch2,
   fftw,
   glib,
   gobject-introspection,
@@ -144,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (cavaSupport || pipewireSupport) pipewire
   ++ lib.optional (!stdenv.hostPlatform.isLinux) libinotify-kqueue;
 
-  nativeCheckInputs = [ catch2_3 ];
+  nativeCheckInputs = [ catch2 ];
   doCheck = runTests;
 
   mesonFlags =
diff --git a/pkgs/by-name/xp/xpano/package.nix b/pkgs/by-name/xp/xpano/package.nix
index e07014097bc8..48e9797a809b 100644
--- a/pkgs/by-name/xp/xpano/package.nix
+++ b/pkgs/by-name/xp/xpano/package.nix
@@ -8,7 +8,7 @@
   opencv,
   SDL2,
   gtk3,
-  catch2_3,
+  catch2,
   spdlog,
   exiv2,
   wrapGAppsHook3,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   ];
 
   checkInputs = [
-    catch2_3
+    catch2
   ];
 
   doCheck = true;
diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 2f29c1beab9e..197f34913e84 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -1,7 +1,7 @@
 {
   autoAddDriverRunpath,
   backendStdenv,
-  catch2_3,
+  catch2,
   cmake,
   cuda_cccl,
   cuda_cudart,
@@ -88,7 +88,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   checkInputs = [
     cudnn
     cuda_nvrtc
-    catch2_3
+    catch2
     libcublas
   ];
 
diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
index 55d548fbdfab..26a1809847c9 100644
--- a/pkgs/development/python-modules/rdkit/default.nix
+++ b/pkgs/development/python-modules/rdkit/default.nix
@@ -8,7 +8,7 @@
   cmake,
   comic-neue,
   boost,
-  catch2_3,
+  catch2,
   cairo,
   eigen,
   python,
@@ -145,7 +145,7 @@ buildPythonPackage rec {
   buildInputs = [
     boost'
     cairo
-    catch2_3
+    catch2
     coordgenlibs
     eigen
     maeparser
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb80334a36b6..ec28f7fb85d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -360,9 +360,7 @@ with pkgs;
 
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
-  ebpf-verifier = callPackage ../tools/networking/ebpf-verifier {
-    catch2 = catch2_3;
-  };
+  ebpf-verifier = callPackage ../tools/networking/ebpf-verifier { };
 
   eff = callPackage ../by-name/ef/eff/package.nix { ocamlPackages = ocaml-ng.ocamlPackages_5_2; };
 
