From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.datamodel-code-generator: 0.32.0 -> 0.33.0
Date: Sun, 21 Sep 2025 14:52:12 +0000
Message-ID: <444987.patch.01154d4b5d4a@nixpkgs.nixlore.dev>
In-Reply-To: <444987@nixpkgs.nixlore.dev>
References: <444987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444987/commits/01154d4b5d4a464e12f997fb862aa4eecf6e6f49
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/koxudaxi/datamodel-code-generator/releases/tag/0.33.0
---
 .../datamodel-code-generator/default.nix      | 37 ++++++++++++-------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 114c02db162a..1338520fdb30 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   argcomplete,
   black,
   buildPythonPackage,
@@ -6,33 +7,34 @@
   freezegun,
   genson,
   graphql-core,
+  hatch-vcs,
+  hatchling,
   httpx,
   inflect,
   isort,
   jinja2,
-  lib,
   openapi-spec-validator,
   packaging,
-  poetry-core,
-  poetry-dynamic-versioning,
   prance,
+  ruff,
+  pydantic,
+  pytest-benchmark,
   pytest-mock,
   pytestCheckHook,
-  pydantic,
   pyyaml,
   toml,
 }:
 
 buildPythonPackage rec {
   pname = "datamodel-code-generator";
-  version = "0.32.0";
+  version = "0.33.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "koxudaxi";
     repo = "datamodel-code-generator";
     tag = version;
-    hash = "sha256-sFMNs8wHRTxK1TU4IWfbKf/qUCb11bh2Td1/FngFavo=";
+    hash = "sha256-SyRF4Rn9LdcMTEH0xphDNIfEABknwvUoN2BYlNJFbrA=";
   };
 
   pythonRelaxDeps = [
@@ -41,32 +43,40 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    poetry-core
-    poetry-dynamic-versioning
+    hatchling
+    hatch-vcs
   ];
 
   dependencies = [
     argcomplete
     black
     genson
-    graphql-core
-    httpx
     inflect
     isort
     jinja2
-    openapi-spec-validator
     packaging
     pydantic
     pyyaml
     toml
   ];
 
+  optional-dependencies = {
+    graphql = [ graphql-core ];
+    http = [ httpx ];
+    ruff = [ ruff ];
+    validation = [
+      openapi-spec-validator
+      prance
+    ];
+  };
+
   nativeCheckInputs = [
     freezegun
-    prance
+    pytest-benchmark
     pytest-mock
     pytestCheckHook
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "datamodel_code_generator" ];
 
@@ -78,6 +88,7 @@ buildPythonPackage rec {
   meta = {
     description = "Pydantic model and dataclasses.dataclass generator for easy conversion of JSON, OpenAPI, JSON Schema, and YAML data sources";
     homepage = "https://github.com/koxudaxi/datamodel-code-generator";
+    changelog = "https://github.com/koxudaxi/datamodel-code-generator/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tochiaha ];
     mainProgram = "datamodel-code-generator";
