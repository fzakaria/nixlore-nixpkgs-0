From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.py-deprecate: 0.7.0 -> 0.9.0
Date: Fri, 19 Jun 2026 06:42:02 +0000
Message-ID: <533201.patch.8b030d5105b0@nixpkgs.nixlore.dev>
In-Reply-To: <533201@nixpkgs.nixlore.dev>
References: <533201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533201/commits/8b030d5105b09997e79104b622750398aab9ff3b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Borda/pyDeprecate/compare/v0.7.0...v0.9.0

Changelog: https://github.com/Borda/pyDeprecate/releases/tag/v0.9.0
---
 .../python-modules/py-deprecate/default.nix   | 64 +++++++++++++++----
 1 file changed, 51 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/py-deprecate/default.nix b/pkgs/development/python-modules/py-deprecate/default.nix
index ada770119d57..93111eec9b62 100644
--- a/pkgs/development/python-modules/py-deprecate/default.nix
+++ b/pkgs/development/python-modules/py-deprecate/default.nix
@@ -2,36 +2,74 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  typing-extensions,
+
+  # optional-dependencies
+  # audit
+  packaging,
+  # cli
+  fire,
+  rich,
+
+  # tests
+  pytest-asyncio,
   pytestCheckHook,
   scikit-learn,
 }:
 
-let
+buildPythonPackage (finalAttrs: {
   pname = "py-deprecate";
-  version = "0.7.0";
-in
-buildPythonPackage {
-  inherit pname version;
-  format = "setuptools";
+  version = "0.9.0";
+  pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Borda";
     repo = "pyDeprecate";
-    tag = "v${version}";
-    hash = "sha256-agJTANU3WhmAxj8EjeewHtvPxF9Fr0cRHNTMZBtDFQA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-M3h5m+MqUYl8902YUqKqPfLpZXF3yQjlXP8f0ehnHds=";
   };
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    scikit-learn
+  build-system = [
+    setuptools
   ];
 
+  dependencies = lib.optionals (pythonOlder "3.13") [
+    typing-extensions
+  ];
+
+  optional-dependencies = {
+    audit = [
+      packaging
+    ];
+    cli = [
+      fire
+      rich
+    ];
+  };
+
   pythonImportsCheck = [ "deprecate" ];
 
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    scikit-learn
+    typing-extensions
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cli;
+
   meta = {
-    description = "Module for marking deprecated functions or classes and re-routing to the new successors' instance. Used by torchmetrics";
+    description = "Module for marking deprecated functions or classes and re-routing to the new successors' instance";
     homepage = "https://borda.github.io/pyDeprecate/";
+    downloadPage = "https://github.com/Borda/pyDeprecate";
+    changelog = "https://github.com/Borda/pyDeprecate/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ SomeoneSerge ];
   };
-}
+})
