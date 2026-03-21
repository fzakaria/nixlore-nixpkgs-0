From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr_2: Disable IlmImf test on powerpc64
Date: Sat, 21 Mar 2026 11:41:18 +0000
Message-ID: <501918.patch.cacc10837bb6@nixpkgs.nixlore.dev>
In-Reply-To: <501918@nixpkgs.nixlore.dev>
References: <501918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501918/commits/cacc10837bb6cd0293fb391c7e9c1abcc6b29f78
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/2.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/openexr/2.nix b/pkgs/development/libraries/openexr/2.nix
index aca401ee32c9..145cac6d717e 100644
--- a/pkgs/development/libraries/openexr/2.nix
+++ b/pkgs/development/libraries/openexr/2.nix
@@ -6,6 +6,7 @@
   ilmbase,
   fetchpatch,
   cmake,
+  ctestCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -61,6 +62,9 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";
 
   nativeBuildInputs = [ cmake ];
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
   propagatedBuildInputs = [
     ilmbase
     zlib
@@ -70,6 +74,11 @@ stdenv.mkDerivation rec {
   # https://github.com/AcademySoftwareFoundation/openexr/issues/1281
   doCheck = !stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isi686;
 
+  disabledTests = lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) [
+    # https://github.com/AcademySoftwareFoundation/openexr/issues/222
+    "OpenEXR.IlmImf"
+  ];
+
   meta = {
     description = "High dynamic-range (HDR) image file format";
     homepage = "https://www.openexr.com/";
