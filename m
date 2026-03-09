From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.datamodel-code-generator: update dependencies
Date: Mon, 09 Mar 2026 02:37:10 +0000
Message-ID: <498101.patch.a91aea24eff5@nixpkgs.nixlore.dev>
In-Reply-To: <498101@nixpkgs.nixlore.dev>
References: <498101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498101/commits/a91aea24eff5e3a4658568da0eae609edceaedd8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../datamodel-code-generator/default.nix      | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/datamodel-code-generator/default.nix b/pkgs/development/python-modules/datamodel-code-generator/default.nix
index 6c78f81659c8..1db26a8fd023 100644
--- a/pkgs/development/python-modules/datamodel-code-generator/default.nix
+++ b/pkgs/development/python-modules/datamodel-code-generator/default.nix
@@ -4,13 +4,13 @@
   black,
   buildPythonPackage,
   fetchFromGitHub,
-  freezegun,
   genson,
   graphql-core,
   hatch-vcs,
   hatchling,
   httpx,
   inflect,
+  inline-snapshot,
   isort,
   jinja2,
   openapi-spec-validator,
@@ -18,11 +18,12 @@
   prance,
   ruff,
   pydantic,
-  pytest-benchmark,
+  pysnooper,
   pytest-mock,
   pytestCheckHook,
   pyyaml,
-  toml,
+  time-machine,
+  watchfiles,
 }:
 
 buildPythonPackage rec {
@@ -57,10 +58,11 @@ buildPythonPackage rec {
     packaging
     pydantic
     pyyaml
-    toml
   ];
 
   optional-dependencies = {
+    all = lib.concatAttrValues (lib.removeAttrs optional-dependencies [ "all" ]);
+    debug = [ pysnooper ];
     graphql = [ graphql-core ];
     http = [ httpx ];
     ruff = [ ruff ];
@@ -68,15 +70,18 @@ buildPythonPackage rec {
       openapi-spec-validator
       prance
     ];
+    watch = [
+      watchfiles
+    ];
   };
 
   nativeCheckInputs = [
-    freezegun
-    pytest-benchmark
+    inline-snapshot
     pytest-mock
     pytestCheckHook
+    time-machine
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ optional-dependencies.all;
 
   pythonImportsCheck = [ "datamodel_code_generator" ];
 
