From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] avro-cpp: support missing codecs and reenable tests
Date: Sun, 08 Nov 2026 03:22:07 +0000
Message-ID: <584817.patch.2fc7073219c1@nixpkgs.nixlore.dev>
In-Reply-To: <584817@nixpkgs.nixlore.dev>
References: <584817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584817/commits/2fc7073219c13ba12a69fe8e46ee34a8f3837f83
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avro-cpp/package.nix | 43 +++++++++++++++++++---------
 1 file changed, 30 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/av/avro-cpp/package.nix b/pkgs/by-name/av/avro-cpp/package.nix
index 4b4532be2673..a74a74c98f67 100644
--- a/pkgs/by-name/av/avro-cpp/package.nix
+++ b/pkgs/by-name/av/avro-cpp/package.nix
@@ -1,40 +1,51 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchurl,
+  fetchpatch,
   cmake,
   boost,
-  python3,
   fmt,
-  versionCheckHook,
+  python3,
+  snappy,
   zlib,
+  zstd,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "avro-c++";
   version = "1.12.2";
 
-  src = fetchFromGitHub {
-    owner = "apache";
-    repo = "avro";
-    tag = "release-${finalAttrs.version}";
-    hash = "sha256-hzUXgOcZbLDH9zqhtrCUQFWtYSE1ty4ucGZz23PMVSk=";
+  # Use the archive tarball as the share/test/data/schemas/*/ dirs need to be writable
+  src = fetchurl {
+    url = "mirror://apache/avro/avro-${finalAttrs.version}/avro-src-${finalAttrs.version}.tar.gz";
+    hash = "sha256-RJcixELslRTY5pM/nHzPLgVEy3XJUcJbgE6h2Oc9Ers=";
   };
 
-  preConfigure = "cd lang/c++";
-  cmakeFlags = [
-    (lib.cmakeFeature "AVRO_BUILD_TESTS" "OFF")
+  sourceRoot = "avro-src-${finalAttrs.version}/lang/c++";
+
+  patches = [
+    # Remove in next release
+    (fetchpatch {
+      name = "remove-boost-system-component.patch";
+      url = "https://github.com/apache/avro/commit/2b11dba4fb28c7bb6ff08b40509a6a71fcaf4c21.patch";
+      hash = "sha256-jqLB4EvFyAMbb/oRQEoVCXMdWEsqNuxV4KqbCMehXpU=";
+      stripLen = 2;
+    })
   ];
 
   nativeBuildInputs = [
     cmake
     python3
-    zlib
   ];
 
   propagatedBuildInputs = [
     boost
     fmt
+    snappy
+    zlib
+    zstd
   ];
 
   doCheck = true;
@@ -44,12 +55,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   doInstallCheck = true;
 
+  postPatch = ''
+    # Replace wrong include dir that makes clients fail (fmt::format is not in core)
+    # Remove in next release as they have switched to std::format
+    substituteInPlace include/avro/Exception.hh --replace-fail '<fmt/core.h>' '<fmt/format.h>'
+  '';
+
   meta = {
     description = "C++ library which implements parts of the Avro Specification";
     mainProgram = "avrogencpp";
     homepage = "https://avro.apache.org/";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ smancill ];
     platforms = lib.platforms.all;
   };
 })
