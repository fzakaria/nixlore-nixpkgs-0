From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] openexr: move to by-name
Date: Fri, 28 Aug 2026 18:01:29 +0000
Message-ID: <557460.patch.8a810f1ac426@nixpkgs.nixlore.dev>
In-Reply-To: <557460@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460/commits/8a810f1ac426b33b2c6e437f67b7268942e6c5e3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now that openexr_2 is gone, there's no reason not to have this in
by-name, where the merge bot can be used.
---
 .../by-name/op/openexr/disable-iex-test.patch |  13 +++
 pkgs/by-name/op/openexr/package.nix           | 106 ++++++++++++++++++
 pkgs/development/libraries/openexr/3.nix      | 106 ------------------
 .../libraries/openexr/disable-iex-test.patch  |  13 ---
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 119 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/op/openexr/disable-iex-test.patch
 create mode 100644 pkgs/by-name/op/openexr/package.nix
 delete mode 100644 pkgs/development/libraries/openexr/3.nix
 delete mode 100644 pkgs/development/libraries/openexr/disable-iex-test.patch

diff --git a/pkgs/by-name/op/openexr/disable-iex-test.patch b/pkgs/by-name/op/openexr/disable-iex-test.patch
new file mode 100644
index 000000000000..f1ceb13d3a01
--- /dev/null
+++ b/pkgs/by-name/op/openexr/disable-iex-test.patch
@@ -0,0 +1,13 @@
+diff --git a/src/test/CMakeLists.txt b/src/test/CMakeLists.txt
+index 25f429da..918f56e9 100644
+--- a/src/test/CMakeLists.txt
++++ b/src/test/CMakeLists.txt
+@@ -5,7 +5,7 @@
+ # combined python 2 + 3 support
+ 
+ if (OPENEXR_TEST_LIBRARIES)
+-  add_subdirectory(IexTest)
++  #add_subdirectory(IexTest)
+   add_subdirectory(OpenEXRCoreTest)
+   add_subdirectory(OpenEXRTest)
+   add_subdirectory(OpenEXRUtilTest)
diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
new file mode 100644
index 000000000000..13ffc87832fd
--- /dev/null
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ctestCheckHook,
+  imath,
+  libdeflate,
+  pkg-config,
+  libjxl,
+  pkgsCross,
+  python3Packages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openexr";
+  version = "3.4.13";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "openexr";
+    rev = "v${version}";
+    hash = "sha256-uzeppRB8vpTjAuqlpvoTehdGL/ng1rTm7kbYdaQHKUw=";
+  };
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+    "doc"
+  ];
+
+  patches =
+    # Disable broken test on musl libc
+    # https://github.com/AcademySoftwareFoundation/openexr/issues/1556
+    lib.optional stdenv.hostPlatform.isMusl ./disable-iex-test.patch;
+
+  # tests are determined to use /var/tmp on unix
+  postPatch = ''
+    cat <(find . -name tmpDir.h) <(echo src/test/OpenEXRCoreTest/main.cpp) | while read -r f ; do
+      substituteInPlace $f --replace '/var/tmp' "$TMPDIR"
+    done
+  '';
+
+  cmakeFlags = lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  propagatedBuildInputs = [
+    imath
+    libdeflate
+  ];
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
+  # Without 'sse' enforcement tests fail on i686 as due to excessive precision as:
+  #   error reading back channel B pixel 21,-76 got -nan expected -nan
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";
+
+  # https://github.com/AcademySoftwareFoundation/openexr/issues/1400
+  doCheck = !stdenv.hostPlatform.isAarch32;
+
+  disabledTests = lib.optionals stdenv.hostPlatform.isBigEndian [
+    # https://github.com/AcademySoftwareFoundation/openexr/issues/1175
+    # Not sure if these issues are specific to the tests, or if openexr in general is borked on big-endian.
+    # Optimistically assuming the former here.
+    "OpenEXRCore.testReadDeep"
+    "OpenEXRCore.testDWATable"
+    "OpenEXRCore.testDWAACompression"
+    "OpenEXRCore.testDWABCompression"
+    "OpenEXR.testAttributes"
+    "OpenEXR.testCompression"
+    "OpenEXR.testRgba"
+    "OpenEXR.testCRgba"
+    "OpenEXR.testRgbaThreading"
+    "OpenEXR.testSampleImages"
+    "OpenEXR.testSharedFrameBuffer"
+    "OpenEXR.testTiledRgba"
+
+    # Lack of proper endianness handling in OpenJPH
+    # https://github.com/aous72/OpenJPH/issues/266
+    # "ojph error 0x00050041 at ojph_params.cpp:687: error reading SIZ marker", and similar errors
+    "OpenEXR.testConversion"
+    "OpenEXR.testExistingStreams"
+    "OpenEXR.testLargeDataWindowOffsets"
+    "OpenEXR.testTiledCompression"
+  ];
+
+  passthru.tests = {
+    inherit libjxl;
+    musl = pkgsCross.musl64.openexr;
+    python = python3Packages.openexr;
+  };
+
+  meta = {
+    description = "High dynamic-range (HDR) image file format";
+    homepage = "https://www.openexr.com";
+    changelog = "https://github.com/AcademySoftwareFoundation/OpenEXR/blob/v${version}/CHANGES.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ paperdigits ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
deleted file mode 100644
index 13ffc87832fd..000000000000
--- a/pkgs/development/libraries/openexr/3.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ctestCheckHook,
-  imath,
-  libdeflate,
-  pkg-config,
-  libjxl,
-  pkgsCross,
-  python3Packages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openexr";
-  version = "3.4.13";
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "openexr";
-    rev = "v${version}";
-    hash = "sha256-uzeppRB8vpTjAuqlpvoTehdGL/ng1rTm7kbYdaQHKUw=";
-  };
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-    "doc"
-  ];
-
-  patches =
-    # Disable broken test on musl libc
-    # https://github.com/AcademySoftwareFoundation/openexr/issues/1556
-    lib.optional stdenv.hostPlatform.isMusl ./disable-iex-test.patch;
-
-  # tests are determined to use /var/tmp on unix
-  postPatch = ''
-    cat <(find . -name tmpDir.h) <(echo src/test/OpenEXRCoreTest/main.cpp) | while read -r f ; do
-      substituteInPlace $f --replace '/var/tmp' "$TMPDIR"
-    done
-  '';
-
-  cmakeFlags = lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  propagatedBuildInputs = [
-    imath
-    libdeflate
-  ];
-  nativeCheckInputs = [
-    ctestCheckHook
-  ];
-
-  # Without 'sse' enforcement tests fail on i686 as due to excessive precision as:
-  #   error reading back channel B pixel 21,-76 got -nan expected -nan
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isi686 "-msse2 -mfpmath=sse";
-
-  # https://github.com/AcademySoftwareFoundation/openexr/issues/1400
-  doCheck = !stdenv.hostPlatform.isAarch32;
-
-  disabledTests = lib.optionals stdenv.hostPlatform.isBigEndian [
-    # https://github.com/AcademySoftwareFoundation/openexr/issues/1175
-    # Not sure if these issues are specific to the tests, or if openexr in general is borked on big-endian.
-    # Optimistically assuming the former here.
-    "OpenEXRCore.testReadDeep"
-    "OpenEXRCore.testDWATable"
-    "OpenEXRCore.testDWAACompression"
-    "OpenEXRCore.testDWABCompression"
-    "OpenEXR.testAttributes"
-    "OpenEXR.testCompression"
-    "OpenEXR.testRgba"
-    "OpenEXR.testCRgba"
-    "OpenEXR.testRgbaThreading"
-    "OpenEXR.testSampleImages"
-    "OpenEXR.testSharedFrameBuffer"
-    "OpenEXR.testTiledRgba"
-
-    # Lack of proper endianness handling in OpenJPH
-    # https://github.com/aous72/OpenJPH/issues/266
-    # "ojph error 0x00050041 at ojph_params.cpp:687: error reading SIZ marker", and similar errors
-    "OpenEXR.testConversion"
-    "OpenEXR.testExistingStreams"
-    "OpenEXR.testLargeDataWindowOffsets"
-    "OpenEXR.testTiledCompression"
-  ];
-
-  passthru.tests = {
-    inherit libjxl;
-    musl = pkgsCross.musl64.openexr;
-    python = python3Packages.openexr;
-  };
-
-  meta = {
-    description = "High dynamic-range (HDR) image file format";
-    homepage = "https://www.openexr.com";
-    changelog = "https://github.com/AcademySoftwareFoundation/OpenEXR/blob/v${version}/CHANGES.md";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ paperdigits ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/openexr/disable-iex-test.patch b/pkgs/development/libraries/openexr/disable-iex-test.patch
deleted file mode 100644
index f1ceb13d3a01..000000000000
--- a/pkgs/development/libraries/openexr/disable-iex-test.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/test/CMakeLists.txt b/src/test/CMakeLists.txt
-index 25f429da..918f56e9 100644
---- a/src/test/CMakeLists.txt
-+++ b/src/test/CMakeLists.txt
-@@ -5,7 +5,7 @@
- # combined python 2 + 3 support
- 
- if (OPENEXR_TEST_LIBRARIES)
--  add_subdirectory(IexTest)
-+  #add_subdirectory(IexTest)
-   add_subdirectory(OpenEXRCoreTest)
-   add_subdirectory(OpenEXRTest)
-   add_subdirectory(OpenEXRUtilTest)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 739f5a24cb2d..81a04c92f1fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6311,8 +6311,6 @@ with pkgs;
 
   opencv = opencv4;
 
-  openexr = callPackage ../development/libraries/openexr/3.nix { };
-
   openstackclient = with python313Packages; toPythonApplication python-openstackclient;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
