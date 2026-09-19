From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: Adjust disabled tests on big-endian
Date: Sat, 19 Sep 2026 12:50:42 +0000
Message-ID: <564910.patch.6e39ef11aaaa@nixpkgs.nixlore.dev>
In-Reply-To: <564910@nixpkgs.nixlore.dev>
References: <564910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564910/commits/6e39ef11aaaac67c1a5f954239a9d2048ab16e3e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some got fixed, some more popped up.
---
 pkgs/by-name/op/openexr/package.nix | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/op/openexr/package.nix b/pkgs/by-name/op/openexr/package.nix
index 1b39a5c662ca..9b27dc05d9a1 100644
--- a/pkgs/by-name/op/openexr/package.nix
+++ b/pkgs/by-name/op/openexr/package.nix
@@ -67,26 +67,23 @@ stdenv.mkDerivation rec {
     # https://github.com/AcademySoftwareFoundation/openexr/issues/1175
     # Not sure if these issues are specific to the tests, or if openexr in general is borked on big-endian.
     # Optimistically assuming the former here.
-    "OpenEXRCore.testReadDeep"
-    "OpenEXRCore.testDWATable"
     "OpenEXRCore.testDWAACompression"
     "OpenEXRCore.testDWABCompression"
-    "OpenEXR.testAttributes"
+    "OpenEXR.testCompositeDeepScanLine"
     "OpenEXR.testCompression"
-    "OpenEXR.testRgba"
     "OpenEXR.testCRgba"
+    "OpenEXR.testDeepScanLineBasic"
+    "OpenEXR.testDeepScanLineMultipleRead"
+    "OpenEXR.testDeepTiledBasic"
+    "OpenEXR.testFutureProofing"
+    "OpenEXR.testMultiPartFileMixingBasic"
+    "OpenEXR.testRgba"
     "OpenEXR.testRgbaThreading"
     "OpenEXR.testSampleImages"
     "OpenEXR.testSharedFrameBuffer"
     "OpenEXR.testTiledRgba"
-
-    # Lack of proper endianness handling in OpenJPH
-    # https://github.com/aous72/OpenJPH/issues/266
-    # "ojph error 0x00050041 at ojph_params.cpp:687: error reading SIZ marker", and similar errors
-    "OpenEXR.testConversion"
-    "OpenEXR.testExistingStreams"
-    "OpenEXR.testLargeDataWindowOffsets"
-    "OpenEXR.testTiledCompression"
+    "OpenEXRUtil.testDeepImage"
+    "OpenEXRUtil.testIO"
   ];
 
   passthru.tests = {
