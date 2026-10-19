From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.floret: fix build; cleanup
Date: Mon, 19 Oct 2026 15:47:25 +0000
Message-ID: <576032.patch.f3723cc193f5@nixpkgs.nixlore.dev>
In-Reply-To: <576032@nixpkgs.nixlore.dev>
References: <576032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576032/commits/f3723cc193f5358cf98bac163dd536646df52111
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/floret/default.nix         | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/floret/default.nix b/pkgs/development/python-modules/floret/default.nix
index 7c9c87febb76..fe1d493927e9 100644
--- a/pkgs/development/python-modules/floret/default.nix
+++ b/pkgs/development/python-modules/floret/default.nix
@@ -2,46 +2,57 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   pybind11,
   setuptools,
-  wheel,
+
+  # dependencies
   numpy,
+
+  # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "floret";
   version = "0.10.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "floret";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7vkw6H0ZQoHEwNusY6QWh/vPbSCdP1ZaaqABHsZH6hQ=";
   };
 
   patches = [ ./cstdint.patch ];
 
-  nativeBuildInputs = [
+  build-system = [
     pybind11
     setuptools
-    wheel
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
-    pybind11
   ];
 
   pythonImportsCheck = [ "floret" ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # Compares trained vectors against hardcoded values (toolchain-dependent)
+    # AssertionError: Arrays are not almost equal to 7 decimals
+    "test_train_unsupervised_fasttext"
+  ];
+
   meta = {
     description = "FastText + Bloom embeddings for compact, full-coverage vectors with spaCy";
     homepage = "https://github.com/explosion/floret";
+    changelog = "https://github.com/explosion/floret/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
