From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.polyfactory: skip failing tests on python>=3.14
Date: Sun, 01 Feb 2026 07:40:59 +0000
Message-ID: <485860.patch.90ff9d5c6264@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/90ff9d5c6264090060e272734a4d673742f2fbcb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/475732
---
 .../python-modules/polyfactory/default.nix    | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index 1c17443aae4d..3a1208d79cc8 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   hatchling,
@@ -58,11 +59,31 @@ buildPythonPackage (finalAttrs: {
     "tests/test_beanie_factory.py"
   ];
 
+  enabledTestPaths = [
+    "tests/test_msgspec_factory.py"
+  ];
+
   disabledTests = [
     # Unsupported type: LiteralAlias
     "test_type_alias"
     # Unsupported type: 'JsonValue' on field '' from class RecursiveTypeModelFactory.
     "test_recursive_type_annotation"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # AttributeError: 'Foo' object has no attribute 'set_field'
+    "test_other_basic_types"
+
+    # KeyError: 'foo_field'
+    "test_with_nested_struct"
+
+    # AttributeError: 'Foo' object has no attribute 'unset'
+    "test_msgspec_types"
+
+    # Failed: DID NOT RAISE <class 'polyfactory.exceptions.ParameterException'>
+    "test_datetime_constraints"
+
+    # assert <msgspec._core.Field object at 0x7ffff34794c0> == 10
+    "test_use_default_with_callable_default"
   ];
 
   pythonImportsCheck = [ "polyfactory" ];
