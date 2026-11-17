From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.deprecated: 1.3.1 -> 3.0.1
Date: Tue, 17 Nov 2026 09:42:19 +0000
Message-ID: <589427.patch.735ec938d6df@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/735ec938d6dfa7a6ec257c76c99228629ba43b0a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/laurent-laporte-pro/deprecated/releases/tag/v3.0.0
https://github.com/laurent-laporte-pro/deprecated/releases/tag/v3.0.1
---
 .../python-modules/deprecated/default.nix     | 23 ++++---------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index 75cee0e68284..3531d8371ce5 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -2,44 +2,29 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
-  pythonAtLeast,
-  setuptools_80,
+  hatchling,
   wrapt,
   pytestCheckHook,
-  sphinxHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "deprecated";
-  version = "1.3.1";
+  version = "3.0.1";
   pyproject = true;
 
-  outputs = [
-    "out"
-    "doc"
-  ];
-
   src = fetchFromGitHub {
     owner = "laurent-laporte-pro";
     repo = "deprecated";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1mB9aRZOsaW7Mqcu1SWIYTusQ7MlMvUucdTyfu++Nx8=";
+    hash = "sha256-cW2KHJ5MPyxWtZ792H/Whk0nIcUo1PDNkIzMMQ5d+ao=";
   };
 
-  build-system = [ setuptools_80 ];
-
-  nativeBuildInputs = [ sphinxHook ];
+  build-system = [ hatchling ];
 
   dependencies = [ wrapt ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.13") [
-    # assertion text mismatch
-    "test_classic_deprecated_class_method__warns"
-    "test_sphinx_deprecated_class_method__warns"
-  ];
-
   pythonImportsCheck = [ "deprecated" ];
 
   meta = {
