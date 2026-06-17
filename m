From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.clang: enable tests
Date: Wed, 17 Jun 2026 20:51:42 +0000
Message-ID: <532778.patch.d7951b35db51@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/d7951b35db5169e1e830ee6f03230555ff219d70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clang/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/clang/default.nix b/pkgs/development/python-modules/clang/default.nix
index 1f6e2103034f..58f054c893e3 100644
--- a/pkgs/development/python-modules/clang/default.nix
+++ b/pkgs/development/python-modules/clang/default.nix
@@ -4,6 +4,7 @@
   llvmPackages,
   setuptools,
   writeText,
+  pytestCheckHook,
 }:
 
 let
@@ -51,6 +52,10 @@ buildPythonPackage {
     echo 'Config.set_library_path("${lib.getLib libclang}/lib")' >>./clang/cindex.py
   '';
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
   meta = libclang.meta // {
     description = "Python bindings for the C language family frontend for LLVM";
     maintainers = [ ];
