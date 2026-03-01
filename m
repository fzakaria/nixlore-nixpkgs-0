From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.sphinx-autodoc-typehints: 3.6.2 -> 3.9.2
Date: Sun, 01 Mar 2026 22:21:34 +0000
Message-ID: <495632.patch.ae86c7a57d3a@nixpkgs.nixlore.dev>
In-Reply-To: <495632@nixpkgs.nixlore.dev>
References: <495632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495632/commits/ae86c7a57d3ad7ac32da95c7ea98c86c87222b40
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tox-dev/sphinx-autodoc-typehints/releases/tag/3.9.2

Convert to finalAttrs pattern.
---
 .../sphinx-autodoc-typehints/default.nix      | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
index cd5c63625d9c..18f5c0d5590c 100644
--- a/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
+++ b/pkgs/development/python-modules/sphinx-autodoc-typehints/default.nix
@@ -1,36 +1,25 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   hatch-vcs,
   hatchling,
   sphinx,
   pytestCheckHook,
 }:
 
-let
+buildPythonPackage (finalAttrs: {
   pname = "sphinx-autodoc-typehints";
-  version = "3.6.2";
-in
-
-buildPythonPackage {
-  inherit pname version;
+  version = "3.9.2";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "sphinx_autodoc_typehints";
-    inherit version;
-    hash = "sha256-PTdwmiG3t2WtbiCgTs78sim56wAHyyT266qKRXbqfwY=";
+  src = fetchFromGitHub {
+    owner = "tox-dev";
+    repo = "sphinx-autodoc-typehints";
+    tag = finalAttrs.version;
+    hash = "sha256-RfeY9i7M+5SoZtJzdORm/ZyCZ+RLyERJFK7I9L1B7ws=";
   };
 
-  postPatch = ''
-    # https://github.com/tox-dev/sphinx-autodoc-typehints/issues/586
-    substituteInPlace src/sphinx_autodoc_typehints/__init__.py \
-      --replace-fail "sphinx.ext.autodoc.mock" "sphinx.ext.autodoc._dynamic._mock"
-  '';
-
-  pythonRelaxDeps = [ "sphinx" ];
-
   build-system = [
     hatch-vcs
     hatchling
@@ -46,10 +35,10 @@ buildPythonPackage {
   pythonImportsCheck = [ "sphinx_autodoc_typehints" ];
 
   meta = {
-    changelog = "https://github.com/tox-dev/sphinx-autodoc-typehints/releases/tag/${version}";
+    changelog = "https://github.com/tox-dev/sphinx-autodoc-typehints/releases/tag/${finalAttrs.version}";
     description = "Type hints (PEP 484) support for the Sphinx autodoc extension";
     homepage = "https://github.com/tox-dev/sphinx-autodoc-typehints";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
-}
+})
