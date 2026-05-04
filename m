From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.griffe: 1.15.0 -> 2.0.2
Date: Mon, 04 May 2026 07:21:48 +0000
Message-ID: <516361.patch.85316773fb42@nixpkgs.nixlore.dev>
In-Reply-To: <516361@nixpkgs.nixlore.dev>
References: <516361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516361/commits/85316773fb42a8db89b14c752a9f1d20766f033d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mkdocstrings/griffe/releases/tag/2.0.2
---
 .../python-modules/griffe/default.nix         | 32 ++++++++++++-------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/griffe/default.nix b/pkgs/development/python-modules/griffe/default.nix
index f3167d44da1c..3d86e120a481 100644
--- a/pkgs/development/python-modules/griffe/default.nix
+++ b/pkgs/development/python-modules/griffe/default.nix
@@ -5,27 +5,39 @@
   colorama,
   fetchFromGitHub,
   git,
+  griffecli,
+  griffelib,
+  hatchling,
   jsonschema,
   pdm-backend,
   pytest-gitconfig,
   pytestCheckHook,
+  uv-dynamic-versioning,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "griffe";
-  version = "1.15.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "griffe";
-    tag = version;
-    hash = "sha256-AMMTAqsJfj2MltTgAxfvjUTVzi+ZFmx+J9pzhMp28Z4=";
+    tag = finalAttrs.version;
+    hash = "sha256-Fxa9lrBVQ/enVLiU7hUc0d5x9ItI19EGnbxa7MX6Plc=";
   };
 
-  build-system = [ pdm-backend ];
+  build-system = [
+    hatchling
+    pdm-backend
+    uv-dynamic-versioning
+  ];
 
-  dependencies = [ colorama ];
+  dependencies = [
+    colorama
+    griffecli
+    griffelib
+  ];
 
   nativeCheckInputs = [
     git
@@ -34,10 +46,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  optional-dependencies = {
-    async = [ aiofiles ];
-  };
-
   pythonImportsCheck = [ "griffe" ];
 
   disabledTestPaths = [
@@ -48,9 +56,9 @@ buildPythonPackage rec {
   meta = {
     description = "Signatures for entire Python programs";
     homepage = "https://github.com/mkdocstrings/griffe";
-    changelog = "https://github.com/mkdocstrings/griffe/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/mkdocstrings/griffe/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "griffe";
   };
-}
+})
