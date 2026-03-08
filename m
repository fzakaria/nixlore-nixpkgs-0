From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonargparse: cleanup, skip failing tests
Date: Sun, 08 Mar 2026 17:49:56 +0000
Message-ID: <497970.patch.25362189134d@nixpkgs.nixlore.dev>
In-Reply-To: <497970@nixpkgs.nixlore.dev>
References: <497970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497970/commits/25362189134d69a20719d14e07f458fae4edd492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonargparse/default.nix   | 50 ++++++++++++-------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
index a7d3b265d266..23c0581a9b45 100644
--- a/pkgs/development/python-modules/jsonargparse/default.nix
+++ b/pkgs/development/python-modules/jsonargparse/default.nix
@@ -1,19 +1,29 @@
 {
   lib,
-  argcomplete,
   buildPythonPackage,
-  docstring-parser,
   fetchFromGitHub,
+  pythonAtLeast,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  pyyaml,
+
+  # optional-dependencies
+
+  # tests
+
+  argcomplete,
+  docstring-parser,
   fsspec,
   jsonnet,
   jsonschema,
   omegaconf,
   pytestCheckHook,
-  pyyaml,
   reconplogger,
   requests,
   ruyaml,
-  setuptools,
   toml,
   types-pyyaml,
   types-requests,
@@ -36,18 +46,18 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ pyyaml ];
 
-  optional-dependencies = {
-    all = [
-      argcomplete
-      fsspec
-      jsonnet
-      jsonschema
-      omegaconf
-      ruyaml
-      docstring-parser
-      typeshed-client
-      requests
-    ];
+  optional-dependencies = lib.fix (self: {
+    all =
+      self.argcomplete
+      ++ self.fsspec
+      ++ self.jsonnet
+      ++ self.jsonschema
+      ++ self.omegaconf
+      ++ self.reconplogger
+      ++ self.ruyaml
+      ++ self.signatures
+      ++ self.toml
+      ++ self.urls;
     argcomplete = [ argcomplete ];
     fsspec = [ fsspec ];
     jsonnet = [
@@ -64,7 +74,7 @@ buildPythonPackage (finalAttrs: {
     ];
     toml = [ toml ];
     urls = [ requests ];
-  };
+  });
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -72,6 +82,12 @@ buildPythonPackage (finalAttrs: {
     types-requests
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # _pickle.PicklingError: Can't pickle local object ...
+    "test_get_argument_group_class_underscores_to_dashes"
+    "test_pickle_parser"
+  ];
+
   pythonImportsCheck = [ "jsonargparse" ];
 
   meta = {
