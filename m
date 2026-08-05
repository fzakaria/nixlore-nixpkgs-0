From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.apache-tvm-ffi: 0.1.12 -> 0.1.13-post2
Date: Wed, 05 Aug 2026 11:40:28 +0000
Message-ID: <549501.patch.c3f448ab824b@nixpkgs.nixlore.dev>
In-Reply-To: <549501@nixpkgs.nixlore.dev>
References: <549501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549501/commits/c3f448ab824b9f02327e45705394a8a38f6e8427
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apache/tvm-ffi/compare/v0.1.12...v0.1.13-post2

Changelog: https://github.com/apache/tvm-ffi/releases/tag/v0.1.13-post2
---
 .../python-modules/apache-tvm-ffi/default.nix       | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apache-tvm-ffi/default.nix b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
index 7850d08d382d..4031ccff521b 100644
--- a/pkgs/development/python-modules/apache-tvm-ffi/default.nix
+++ b/pkgs/development/python-modules/apache-tvm-ffi/default.nix
@@ -15,13 +15,14 @@
 
   # tests
   numpy,
+  pytest-xdist,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "apache-tvm-ffi";
-  version = "0.1.12";
+  version = "0.1.13-post2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -30,9 +31,16 @@ buildPythonPackage (finalAttrs: {
     repo = "tvm-ffi";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ZFi7MKFiHK2lNoVkQbPhOc7NpIf24PLLP8SqGQiQ9Lw=";
+    hash = "sha256-TovUbVld/IcTuVYc2CGPcARDyKZ3XrQDEtQaTV1fT2k=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "cython>=3.2.8" \
+        "cython"
+  '';
+
   build-system = [
     cmake
     cython
@@ -56,6 +64,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     numpy
+    pytest-xdist
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
