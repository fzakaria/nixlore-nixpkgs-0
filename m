From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typed-argparse: disable tests broken by python 3.14
Date: Mon, 18 May 2026 10:34:18 +0000
Message-ID: <521521.patch.14b561e2a46d@nixpkgs.nixlore.dev>
In-Reply-To: <521521@nixpkgs.nixlore.dev>
References: <521521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521521/commits/14b561e2a46d32e1d66c014e70ec42b6d1b13528
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typed-argparse/default.nix       | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typed-argparse/default.nix b/pkgs/development/python-modules/typed-argparse/default.nix
index 4b15c9318a77..3f042cb8ea89 100644
--- a/pkgs/development/python-modules/typed-argparse/default.nix
+++ b/pkgs/development/python-modules/typed-argparse/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   setuptools,
   typing-extensions,
   pytestCheckHook,
@@ -24,13 +25,21 @@ buildPythonPackage {
 
   dependencies = [ typing-extensions ];
 
-  pythonImportsCheck = [ "typed_argparse" ];
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
   ];
 
+  # https://github.com/typed-argparse/typed-argparse/pull/82
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    "test_nargs_with_choices__literal_illegal_default"
+    "test_nargs_with_choices__enum_illegal_default"
+    "test_bindings_check"
+    "test_check_reserved_names"
+  ];
+
+  pythonImportsCheck = [ "typed_argparse" ];
+
   meta = {
     description = "Type-safe Python argument parsing";
     homepage = "https://typed-argparse.github.io/typed-argparse/";
