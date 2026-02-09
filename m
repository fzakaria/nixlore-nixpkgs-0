From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cmtk: fix build with cmake 4
Date: Mon, 09 Feb 2026 06:46:39 +0000
Message-ID: <488619.patch.99d24300386e@nixpkgs.nixlore.dev>
In-Reply-To: <488619@nixpkgs.nixlore.dev>
References: <488619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488619/commits/99d24300386e621b12b9a4182c39b95773c23a5a
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EXPORT_LIBRARY_DEPENDENCIES was removed in cmake 4 (CMP0033).
Remove the call and related install command since cmtk is a standalone
tool that is not consumed as a cmake dependency.

Also set CMAKE_POLICY_VERSION_MINIMUM=3.5 to handle
cmake_minimum_required(VERSION 2.8.12) in upstream CMakeLists.txt.

Fixes: https://github.com/NixOS/nixpkgs/issues/445447

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/cm/cmtk/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/cm/cmtk/package.nix b/pkgs/by-name/cm/cmtk/package.nix
index 2a9b116b0bd7..acee63f2fcec 100644
--- a/pkgs/by-name/cm/cmtk/package.nix
+++ b/pkgs/by-name/cm/cmtk/package.nix
@@ -23,6 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace apps/vtkxform.cxx --replace-fail \
       "float xyzFloat[3] = { xyz[0], xyz[1], xyz[2] };" \
       "float xyzFloat[3] = { (float)xyz[0], (float)xyz[1], (float)xyz[2] };"
+
+    # EXPORT_LIBRARY_DEPENDENCIES was removed in cmake 4 (CMP0033).
+    # Remove the call and related install since cmtk is a standalone tool.
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'EXPORT_LIBRARY_DEPENDENCIES(''${CMTK_BINARY_DIR}/CMTKLibraryDepends.cmake)' ""
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'INSTALL(FILES ''${CMTK_BINARY_DIR}/CMTKLibraryDepends.cmake DESTINATION ''${CMTK_INSTALL_LIB_DIR} COMPONENT libraries)' ""
   '';
 
   nativeBuildInputs = [ cmake ];
@@ -38,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeFeature "CMAKE_CXX_STANDARD" "14")
+    # Upstream is abandoned (last release 2016) and uses cmake features
+    # removed in cmake 4 (EXPORT_LIBRARY_DEPENDENCIES, cmake_minimum_required < 3.5).
+    # Use CMAKE_POLICY_VERSION_MINIMUM to maintain compatibility.
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Dfinite=isfinite")
