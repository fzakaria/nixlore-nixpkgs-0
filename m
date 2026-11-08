From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.schema-salad: 8.10.20260825112551 -> 8.10.20261106141337
Date: Sun, 08 Nov 2026 23:50:20 +0000
Message-ID: <585185.patch.13dcdd80fb30@nixpkgs.nixlore.dev>
In-Reply-To: <585185@nixpkgs.nixlore.dev>
References: <585185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585185/commits/13dcdd80fb3045625af2a25fce89a08591c97153
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/common-workflow-language/schema_salad/releases/tag/8.10.20261106141337
---
 .../python-modules/schema-salad/default.nix   | 47 ++++++-------------
 1 file changed, 15 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index 5cb7e088095c..f812053e3a59 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -1,51 +1,40 @@
 {
   lib,
-  ast-serialize,
-  black,
   buildPythonPackage,
+  black,
   cachecontrol,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   mistune,
   mypy-extensions,
   mypy,
+  pytest-xdist,
   pytestCheckHook,
   rdflib,
   requests,
   rich-argparse,
   ruamel-yaml,
-  setuptools-scm,
-  types-dataclasses,
-  types-requests,
-  types-setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "schema-salad";
-  version = "8.10.20260825112551";
+  version = "8.10.20261106141337";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "schema_salad";
     tag = finalAttrs.version;
-    hash = "sha256-KQfrJd/TbW3LQzJ5Bm65srpyjhouZ9iohwYCMM8TCVg=";
+    hash = "sha256-dd1ZmD0BsJhRkNfdYr2B5ifkHwJH8Heq5umvjzqLFjg=";
   };
 
-  pythonRelaxDeps = [ "mistune" ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail 'pytest_runner + ["setuptools_scm>=8.0.4,<11"]' '["setuptools_scm"]'
-    substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools_scm[toml]>=8.0.4,<11"' '"setuptools_scm[toml]"' \
-      --replace-fail "mypy[mypyc]==2.3.1" "mypy"
-    sed -i "/black>=/d" pyproject.toml
-  '';
-
-  build-system = [ setuptools-scm ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   dependencies = [
-    ast-serialize
     cachecontrol
     mistune
     mypy
@@ -54,21 +43,19 @@ buildPythonPackage (finalAttrs: {
     requests
     rich-argparse
     ruamel-yaml
-    types-dataclasses
-    types-requests
-    types-setuptools
   ]
   ++ cachecontrol.optional-dependencies.filecache;
 
+  optional-dependencies = {
+    pycodegen = [ black ];
+  };
+
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
-  preCheck = ''
-    rm tox.ini
-  '';
-
   disabledTests = [
     "test_load_by_yaml_metaschema"
     "test_detect_changes_in_html"
@@ -82,10 +69,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "schema_salad" ];
 
-  optional-dependencies = {
-    pycodegen = [ black ];
-  };
-
   meta = {
     description = "Semantic Annotations for Linked Avro Data";
     homepage = "https://github.com/common-workflow-language/schema_salad";
