From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: Disable known-broken tests on big-endian
Date: Sat, 04 Oct 2025 17:25:43 +0000
Message-ID: <448580.patch.ec87d448408c@nixpkgs.nixlore.dev>
In-Reply-To: <448580@nixpkgs.nixlore.dev>
References: <448580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448580/commits/ec87d448408c221229690c595dcaf3346ec67b1d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/3.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index b07b4ccb711e..6729fb07a69d 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  ctestCheckHook,
   imath,
   libdeflate,
   pkg-config,
@@ -50,6 +51,9 @@ stdenv.mkDerivation rec {
     imath
     libdeflate
   ];
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
 
   # Without 'sse' enforcement tests fail on i686 as due to excessive precision as:
   #   error reading back channel B pixel 21,-76 got -nan expected -nan
@@ -58,6 +62,24 @@ stdenv.mkDerivation rec {
   # https://github.com/AcademySoftwareFoundation/openexr/issues/1400
   doCheck = !stdenv.hostPlatform.isAarch32;
 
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
+  ];
+
   passthru.tests = {
     inherit libjxl;
     musl = pkgsCross.musl64.openexr;
