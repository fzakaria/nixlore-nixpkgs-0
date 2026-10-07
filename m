From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.pathy: 0.10.0 -> 0.14.2
Date: Wed, 07 Oct 2026 18:12:16 +0000
Message-ID: <571450.patch.2898f4d8876b@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/2898f4d8876b60a1cc2f1b6dfb7c184eac6d7fe2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/justindujardin/pathy/releases/tag/v0.14.2
---
 .../python-modules/pathy/default.nix          | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pathy/default.nix b/pkgs/development/python-modules/pathy/default.nix
index 3caa08365335..90a6d06d6e21 100644
--- a/pkgs/development/python-modules/pathy/default.nix
+++ b/pkgs/development/python-modules/pathy/default.nix
@@ -2,38 +2,48 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  hatchling,
   mock,
+  google-cloud-storage,
   pathlib-abc,
+  azure-storage-blob,
+  boto3,
   pytestCheckHook,
-  setuptools,
   smart-open,
   typer,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pathy";
   version = "0.14.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-GOW+uudNalbgnq0a3JLYeUweejP0VBHAgPef8qTDH64=";
   };
 
   pythonRelaxDeps = [ "smart-open" ];
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     pathlib-abc
     smart-open
-    typer
   ];
 
+  optional-dependencies = {
+    cli = [ typer ];
+    gcs = [ google-cloud-storage ];
+    s3 = [ boto3 ];
+    azure = [ azure-storage-blob ];
+  };
+
   nativeCheckInputs = [
     mock
     pytestCheckHook
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   disabledTestPaths = [
     # Exclude tests that require provider credentials
@@ -45,12 +55,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pathy" ];
 
   meta = {
-    # Marked broken 2025-11-28 because it has failed on Hydra for at least one year.
-    broken = true;
-    # https://github.com/justindujardin/pathy/issues/113
     description = "Path interface for local and cloud bucket storage";
-    mainProgram = "pathy";
     homepage = "https://github.com/justindujardin/pathy";
+    changelog = "https://github.com/justindujardin/pathy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "pathy";
   };
-}
+})
