From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] opencolorio_1: fix build with cmake4
Date: Fri, 24 Oct 2025 18:39:39 +0000
Message-ID: <455325.patch.06a49cbe69d7@nixpkgs.nixlore.dev>
In-Reply-To: <455325@nixpkgs.nixlore.dev>
References: <455325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455325/commits/06a49cbe69d7f94c2d422a35059d986d90b78ac7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencolorio/1.x.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
index 4dc42994f6b7..50db3734c4dd 100644
--- a/pkgs/development/libraries/opencolorio/1.x.nix
+++ b/pkgs/development/libraries/opencolorio/1.x.nix
@@ -8,6 +8,7 @@
   lcms2,
   tinyxml,
   boost,
+  yaml-cpp_0_3,
 }:
 
 stdenv.mkDerivation (finalAtts: {
@@ -37,19 +38,28 @@ stdenv.mkDerivation (finalAtts: {
   buildInputs = [
     lcms2
     tinyxml
+    yaml-cpp_0_3
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin boost;
 
   postPatch = ''
     substituteInPlace src/core/CMakeLists.txt --replace "-Werror" ""
     substituteInPlace src/pyglue/CMakeLists.txt --replace "-Werror" ""
+
+    substituteInPlace src/core/CMakeLists.txt \
+      --replace-fail "add_dependencies(OpenColorIO_STATIC TINYXML_LIB YAML_CPP_LIB)" ""
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace share/cmake/ParseArguments.cmake \
+      --replace-fail "cmake_minimum_required(VERSION 2.4.7)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   cmakeFlags = [
     "-DUSE_EXTERNAL_LCMS=ON"
     "-DUSE_EXTERNAL_TINYXML=ON"
     # External yaml-cpp 0.6.* not compatible: https://github.com/imageworks/OpenColorIO/issues/517
-    "-DUSE_EXTERNAL_YAML=OFF"
+    "-DUSE_EXTERNAL_YAML=ON"
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin "-DOCIO_USE_BOOST_PTR=ON"
   ++ lib.optional (!stdenv.hostPlatform.isx86) "-DOCIO_USE_SSE=OFF"
