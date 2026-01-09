From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnx: 1.20.0 -> 1.20.1
Date: Fri, 09 Jan 2026 23:39:48 +0000
Message-ID: <478567.patch.ecaed02ea862@nixpkgs.nixlore.dev>
In-Reply-To: <478567@nixpkgs.nixlore.dev>
References: <478567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478567/commits/ecaed02ea8626c5ee85d305648297f4bf1a1ab10
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onnx/onnx/compare/v1.20.0...v1.20.1

Changelog: https://github.com/onnx/onnx/releases/tag/v1.20.1
---
 pkgs/by-name/on/onnx/package.nix | 32 +++++++++++++-------------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/on/onnx/package.nix b/pkgs/by-name/on/onnx/package.nix
index 4cc7471d7d67..106537c47162 100644
--- a/pkgs/by-name/on/onnx/package.nix
+++ b/pkgs/by-name/on/onnx/package.nix
@@ -1,12 +1,18 @@
 {
-  cmake,
-  fetchFromGitHub,
-  gtest,
   lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
   ninja,
+
+  # buildInputs
   protobuf,
-  python3Packages,
-  stdenv,
+
+  # checkInputs
+  gtest,
 }:
 let
   inherit (lib)
@@ -27,13 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "onnx";
-  version = "1.20.0";
+  version = "1.20.1";
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "onnx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oWbrBx1jWznzeT2N+VrFH8LIqdzY/aXH5N0kb/vbg2M=";
+    hash = "sha256-XZJXD6sBvVJ6cLPyDkKOW8oSkjqcw9whUqDWd7dxY3c=";
   };
 
   outputs = [
@@ -50,18 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     setuptools
   ];
 
-  # NOTE: Darwin requires a static build, so this patch is unnecessary on that platform.
-  prePatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    nixLog "patching $PWD/CMakeLists.txt to fix symbol visibility"
-    substituteInPlace "$PWD/CMakeLists.txt" \
-      --replace-fail \
-        'set_target_properties(onnx_object PROPERTIES CXX_VISIBILITY_PRESET hidden)' \
-        '# set_target_properties(onnx_object PROPERTIES CXX_VISIBILITY_PRESET hidden)' \
-      --replace-fail \
-        'set_target_properties(onnx_object PROPERTIES VISIBILITY_INLINES_HIDDEN ON)' \
-        '# set_target_properties(onnx_object PROPERTIES VISIBILITY_INLINES_HIDDEN ON)'
-  '';
-
   # NOTE: python3Packages.protobuf does not propagate a dependency on protobuf's dev output, so we must bring it in
   # for the CMake files.
   buildInputs = [
