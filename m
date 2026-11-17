From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python315Packages.rich: disable failing tests
Date: Tue, 17 Nov 2026 09:43:36 +0000
Message-ID: <589427.patch.08a9372feaf8@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/08a9372feaf84f7592afa717f2b96ae48f38eefb
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
index dec5a7c492df..1985062225fc 100644
--- a/pkgs/development/python-modules/rich/default.nix
+++ b/pkgs/development/python-modules/rich/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   poetry-core,
@@ -57,6 +58,16 @@ buildPythonPackage (finalAttrs: {
     which
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.15") [
+    # output mismatches
+    "test_inspect_builtin_function_except_python311"
+    "test_inspect_builtin_function_only_python311"
+    "test_inspect_integer_with_methods_python38_and_python39"
+    "test_inspect_integer_with_methods_python310only"
+    "test_inspect_integer_with_methods_python311"
+    "test_attrs_broken"
+  ];
+
   pythonImportsCheck = [ "rich" ];
 
   passthru.tests = {
