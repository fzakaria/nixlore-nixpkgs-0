From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.uhi: 0.5.0 -> 1.0.0
Date: Sat, 14 Feb 2026 19:06:53 +0000
Message-ID: <490474.patch.a8a172717e31@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/a8a172717e31fa4adbd374e0c435d666bc6f2d19
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 .../python-modules/uhi/default.nix            | 34 ++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/uhi/default.nix b/pkgs/development/python-modules/uhi/default.nix
index cea807af4ebc..5c19109236cd 100644
--- a/pkgs/development/python-modules/uhi/default.nix
+++ b/pkgs/development/python-modules/uhi/default.nix
@@ -1,22 +1,30 @@
 {
   lib,
   fetchPypi,
+  boost-histogram,
   buildPythonPackage,
+  h5py,
   hatchling,
   hatch-vcs,
+  hist,
   fastjsonschema,
   numpy,
+  packaging,
   pytestCheckHook,
+  pythonOlder,
+  tomli,
+  typing-extensions,
+  uhi,
 }:
 
 buildPythonPackage rec {
   pname = "uhi";
-  version = "0.5.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-lVm78vOPGKL8HY9zE5OWBo+I+JjWqa/IMyB+wP1Zoxw=";
+    hash = "sha256-MxGIlJsaScjbnvnVC3xNTfRgYRXRR97ZfE8FDagnDnQ=";
   };
 
   build-system = [
@@ -25,11 +33,29 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    fastjsonschema
     numpy
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [
+    typing-extensions
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    schema = [ fastjsonschema ];
+    hdf5 = [ h5py ];
+  };
+
+  doCheck = false; # Prevents infinite recursion; use passthru.tests instead
+
+  nativeCheckInputs = [
+    boost-histogram
+    hist
+    fastjsonschema
+    packaging
+    pytestCheckHook
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [ tomli ];
+
+  passthru.tests.uhi = uhi.overridePythonAttrs { doCheck = true; };
 
   meta = {
     description = "Universal Histogram Interface";
