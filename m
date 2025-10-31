From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] libxlsxwriter: build using CMake
Date: Fri, 31 Oct 2025 14:29:33 +0000
Message-ID: <457259.patch.fefbc4225898@nixpkgs.nixlore.dev>
In-Reply-To: <457259@nixpkgs.nixlore.dev>
References: <457259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457259/commits/fefbc4225898cdf4fd194faa9ea6ddca3bd48da9
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxlsxwriter/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libxlsxwriter/package.nix b/pkgs/by-name/li/libxlsxwriter/package.nix
index 0b3d89957357..36caf558c685 100644
--- a/pkgs/by-name/li/libxlsxwriter/package.nix
+++ b/pkgs/by-name/li/libxlsxwriter/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cmake,
+  pkg-config,
   minizip,
   python3,
   zlib,
@@ -18,14 +20,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mbi2jxxlXVyBTXkmSraZn6vMQAJ61PX2vwG10q2Ixos=";
   };
 
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
   buildInputs = [
     minizip
     zlib
   ];
 
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "USE_SYSTEM_MINIZIP=1"
+  cmakeFlags = [
+    "-DUSE_SYSTEM_MINIZIP=ON"
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)
   ];
 
   # TEST 428/429 worksheet:worksheet_table15 *** buffer overflow detected ***: terminated
@@ -37,8 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.pytest
   ];
 
-  checkTarget = "test";
-
   meta = {
     description = "C library for creating Excel XLSX files";
     homepage = "https://libxlsxwriter.github.io/";
