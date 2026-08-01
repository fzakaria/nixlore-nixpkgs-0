From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datamodel-code-generator: cleanup
Date: Sat, 01 Aug 2026 12:46:50 +0000
Message-ID: <548078.patch.6bd80a1daf66@nixpkgs.nixlore.dev>
In-Reply-To: <548078@nixpkgs.nixlore.dev>
References: <548078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548078/commits/6bd80a1daf66be4321984e1ada8fc2b36ec71da1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../datamodel-code-generator/default.nix      | 78 ++++++++++---------
 1 file changed, 42 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index e542fbc0acbb..f647ce995a86 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -1,59 +1,70 @@
 {
   lib,
-  argcomplete,
-  black,
   buildPythonPackage,
-  email-validator,
   fetchFromGitHub,
-  genson,
-  graphql-core,
-  grpcio-tools,
+
+  # build-system
   hatch-vcs,
   hatchling,
-  httpx,
-  hypothesis,
-  hypothesis-jsonschema,
+
+  # dependencies
+  argcomplete,
+  black,
+  genson,
   inflect,
-  inline-snapshot,
   isort,
-  jsonschema,
-  msgspec,
   jinja2,
-  openapi-spec-validator,
   packaging,
-  prance,
-  ruff,
   pydantic,
+  pyyaml,
+
+  # optional-dependencies
+  # debug:
   pysnooper,
+  # graphql:
+  graphql-core,
+  # http:
+  httpx,
+  # protobuf:
+  grpcio-tools,
+  # ruff:
+  ruff,
+  # validation:
+  openapi-spec-validator,
+  prance,
+  # watch:
+  watchfiles,
+
+  # tests
+  email-validator,
+  hypothesis,
+  hypothesis-jsonschema,
+  inline-snapshot,
+  jsonschema,
+  msgspec,
   pytest-mock,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
-  pyyaml,
   time-machine,
-  watchfiles,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "datamodel-code-generator";
   version = "0.71.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "koxudaxi";
     repo = "datamodel-code-generator";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-0vh/iynZzmMzvdUXNScb+JWANdSrzPLT1qt+jyKleg4=";
   };
 
-  pythonRelaxDeps = [
-    "inflect"
-    "isort"
-  ];
-
   build-system = [
-    hatchling
     hatch-vcs
+    hatchling
   ];
 
   dependencies = [
@@ -68,8 +79,7 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  optional-dependencies = {
-    all = lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
+  optional-dependencies = lib.fix (self: {
     debug = [ pysnooper ];
     graphql = [ graphql-core ];
     http = [ httpx ];
@@ -82,13 +92,13 @@ buildPythonPackage rec {
     watch = [
       watchfiles
     ];
-  };
+  });
 
   nativeCheckInputs = [
     email-validator
-    inline-snapshot
     hypothesis
     hypothesis-jsonschema
+    inline-snapshot
     jsonschema
     msgspec
     pytest-mock
@@ -97,11 +107,7 @@ buildPythonPackage rec {
     pytestCheckHook
     time-machine
   ]
-  ++ optional-dependencies.all;
-
-  pytestFlags = [
-    "--maxfail=2"
-  ];
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = [
     # remote testing, name resolution failure.
@@ -113,9 +119,9 @@ buildPythonPackage rec {
   meta = {
     description = "Pydantic model and dataclasses.dataclass generator for easy conversion of JSON, OpenAPI, JSON Schema, and YAML data sources";
     homepage = "https://github.com/koxudaxi/datamodel-code-generator";
-    changelog = "https://github.com/koxudaxi/datamodel-code-generator/releases/tag/${src.tag}";
+    changelog = "https://github.com/koxudaxi/datamodel-code-generator/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tochiaha ];
     mainProgram = "datamodel-code-generator";
   };
-}
+})
