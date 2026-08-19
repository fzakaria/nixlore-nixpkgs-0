From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.atomman: 1.5.2 -> 1.5.3
Date: Wed, 19 Aug 2026 22:56:07 +0000
Message-ID: <554506.patch.5f5eba0c47a0@nixpkgs.nixlore.dev>
In-Reply-To: <554506@nixpkgs.nixlore.dev>
References: <554506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554506/commits/5f5eba0c47a04c2a51accd35e55011125e808cc9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/usnistgov/atomman/releases/tag/v1.5.3
---
 .../python-modules/atomman/default.nix        | 31 ++++++++++---------
 1 file changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
index 412eb22f84c8..16b2dde6ad3e 100644
--- a/pkgs/development/python-modules/atomman/default.nix
+++ b/pkgs/development/python-modules/atomman/default.nix
@@ -1,42 +1,42 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
   cython,
-  numpy,
-  setuptools,
-
-  # dependencies
   datamodeldict,
+  fetchFromGitHub,
   matplotlib,
   numericalunits,
+  numpy,
   pandas,
+  phonopy,
   potentials,
+  pytestCheckHook,
   requests,
   scipy,
+  setuptools,
   toolz,
+  writableTmpDirAsHomeHook,
   xmltodict,
-
-  # tests
-  phonopy,
-  pytestCheckHook,
-
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "atomman";
-  version = "1.5.2";
+  version = "1.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "atomman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UmvMYVM1YmLvSaVLzWHdxYpRU+Z3z65cy7mfmDZfDG0=";
+    hash = "sha256-9QDc4V1q179WupJEWYHyP8qs1afoB9OojjkGL1QlS5M=";
   };
 
+  postPatch = ''
+    # Upstream limits setuptools to top-level atomman only
+    substituteInPlace pyproject.toml \
+      --replace-fail "packages = ['atomman']" "packages = {find = {include = [\"atomman*\"]}}"
+  '';
+
   build-system = [
     cython
     numpy
@@ -69,6 +69,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     phonopy
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
@@ -79,9 +80,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "atomman" ];
 
   meta = {
-    changelog = "https://github.com/usnistgov/atomman/blob/${finalAttrs.src.tag}/UPDATES.rst";
     description = "Atomistic Manipulation Toolkit";
     homepage = "https://github.com/usnistgov/atomman/";
+    changelog = "https://github.com/usnistgov/atomman/blob/${finalAttrs.src.tag}/UPDATES.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
