From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.onnx: 1.18.0 -> 1.19.0
Date: Tue, 26 Aug 2025 22:14:04 +0000
Message-ID: <437307.patch.62b9d54f7824@nixpkgs.nixlore.dev>
In-Reply-To: <437307@nixpkgs.nixlore.dev>
References: <437307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437307/commits/62b9d54f7824824c2681b924eef07b6718b464ff
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onnx/onnx/compare/v1.18.0...v1.19.0

Changelog: https://github.com/onnx/onnx/releases/tag/v1.19.0
---
 pkgs/development/python-modules/onnx/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
index 9fa84ce792c5..31875a10ca97 100644
--- a/pkgs/development/python-modules/onnx/default.nix
+++ b/pkgs/development/python-modules/onnx/default.nix
@@ -14,12 +14,12 @@
   gtest,
 
   # dependencies
+  ml-dtypes,
   numpy,
   typing-extensions,
 
   # tests
   google-re2,
-  ml-dtypes,
   nbval,
   parameterized,
   pillow,
@@ -33,14 +33,14 @@ let
 in
 buildPythonPackage rec {
   pname = "onnx";
-  version = "1.18.0";
+  version = "1.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "onnx";
     tag = "v${version}";
-    hash = "sha256-UhtF+CWuyv5/Pq/5agLL4Y95YNP63W2BraprhRqJOag=";
+    hash = "sha256-dDc7ugzQHcArf9TRcF9Ofv16jc3gqhMWCZrYKJ7Udfw=";
   };
 
   build-system = [
@@ -56,8 +56,9 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    protobuf
+    ml-dtypes
     numpy
+    protobuf
     typing-extensions
   ];
 
@@ -72,13 +73,6 @@ buildPythonPackage rec {
     writableTmpDirAsHomeHook
   ];
 
-  postPatch = ''
-    rm -r third_party
-
-    chmod +x tools/protoc-gen-mypy.sh.in
-    patchShebangs tools/protoc-gen-mypy.sh.in
-  '';
-
   preConfigure = ''
     # Set CMAKE_INSTALL_LIBDIR to lib explicitly, because otherwise it gets set
     # to lib64 and cmake incorrectly looks for the protobuf library in lib64
