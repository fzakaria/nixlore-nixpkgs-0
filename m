From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] or-tools: downgrade highs to 1.10.0 again
Date: Wed, 05 Nov 2025 10:54:17 +0000
Message-ID: <458786.patch.4a0ac9806f3a@nixpkgs.nixlore.dev>
In-Reply-To: <458786@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786/commits/4a0ac9806f3a25b3e656813b6b7aff74215bead6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a local revert of 58daf511687f191829238fc7f571e08dc9dedf56,
working around https://github.com/google/or-tools/issues/4911.
---
 pkgs/by-name/or/or-tools/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index 3d13cdf0b797..c8e9ba327ff1 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -35,6 +35,25 @@ let
   python-protobuf = python3.pkgs.protobuf5.override { inherit protobuf; };
   pybind11-protobuf = python3.pkgs.pybind11-protobuf.override { protobuf_29 = protobuf; };
 
+  # local revert of 58daf511687f191829238fc7f571e08dc9dedf56,
+  # working around https://github.com/google/or-tools/issues/4911
+  _highs = highs.overrideAttrs (old: rec {
+    version = "1.10.0";
+    src = fetchFromGitHub {
+      owner = "ERGO-Code";
+      repo = "HiGHS";
+      rev = "v${version}";
+      hash = "sha256-CzHE2d0CtScexdIw95zHKY1Ao8xFodtfSNNkM6dNCac=";
+    };
+    # CMake Error in CMakeLists.txt:
+    #   Imported target "highs::highs" includes non-existent path
+    #     "/include"
+    #   in its INTERFACE_INCLUDE_DIRECTORIES.
+    postPatch = ''
+      sed -i "/CMAKE_CUDA_PATH/d" src/CMakeLists.txt
+    '';
+  });
+
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "or-tools";
@@ -124,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     glpk
     gbenchmark
     gtest
-    highs
+    _highs
     python3.pkgs.absl-py
     python3.pkgs.pybind11
     python3.pkgs.pybind11-abseil
@@ -138,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildInputs = [
     abseil-cpp
-    highs
+    _highs
     protobuf
     python-protobuf
     python3.pkgs.immutabledict
