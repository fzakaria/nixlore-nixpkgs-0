From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/30] libmng: propagate lcms2 for MinGW
Date: Thu, 08 Jan 2026 16:06:59 +0000
Message-ID: <478115.patch.539f7cf33f45@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/539f7cf33f45564dddeb44b9541b81e36cfbb943
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Propagate lcms2.dev for downstream link symbols on MinGW
- Allow Windows in meta.platforms
- Needed for Qt6 qtimageformats on MinGW
Refs: MSYS2 mingw-w64-libmng.
---
 pkgs/by-name/li/libmng/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libmng/package.nix b/pkgs/by-name/li/libmng/package.nix
index f8f9b87080fe..2537521ceec7 100644
--- a/pkgs/by-name/li/libmng/package.nix
+++ b/pkgs/by-name/li/libmng/package.nix
@@ -1,5 +1,8 @@
 {
   lib,
+  cmake,
+  ninja,
+  pkg-config,
   stdenv,
   fetchurl,
   zlib,
@@ -20,17 +23,30 @@ stdenv.mkDerivation rec {
   outputs = [
     "out"
     "dev"
-    "devdoc"
   ];
-  outputMan = "devdoc";
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
     zlib
     libpng
     libjpeg
     lcms2
   ];
 
+  cmakeFlags = [
+    # libmng's CMakeLists uses an old cmake_minimum_required(VERSION ...) which
+    # CMake 4 rejects. This opts into a compatible policy floor.
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DBUILD_STATIC_LIBS=OFF"
+    "-DCMAKE_DLL_NAME_WITH_SOVERSION=ON"
+  ];
+
   meta = {
     description = "Reference library for reading, displaying, writing and examining Multiple-Image Network Graphics";
     homepage = "http://www.libmng.com";
