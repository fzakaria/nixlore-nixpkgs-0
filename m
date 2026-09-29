From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.trailbase: build from trailbase source
Date: Tue, 29 Sep 2026 15:29:46 +0000
Message-ID: <568299.patch.f712f115b7e7@nixpkgs.nixlore.dev>
In-Reply-To: <568299@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299/commits/f712f115b7e70430b5f69593c05c10fede8cdcb7
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trailbase/default.nix      | 46 ++++++++-----------
 1 file changed, 20 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/trailbase/default.nix b/pkgs/development/python-modules/trailbase/default.nix
index b0c1ef17a86e..cb196c7628fe 100644
--- a/pkgs/development/python-modules/trailbase/default.nix
+++ b/pkgs/development/python-modules/trailbase/default.nix
@@ -1,9 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   poetry-core,
-  pythonOlder,
   httpx,
   pyjwt,
   cryptography,
@@ -11,26 +9,15 @@
   mintotp,
   trailbase,
   writableTmpDirAsHomeHook,
-  nix-update-script,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "trailbase";
-  version = "0.7.2";
+  version = "0.7.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.13";
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-iWdxMgjEPd5RkCRY3JnzuaJ1nW6LOESciTB6j2lzPzM=";
-  };
-
-  # Tests are not on PyPI.
-  prePatch = ''
-    cp -r ${trailbase.src}/client/python/tests tests
-    chmod -R u+w tests
-  '';
+  src = trailbase.src;
+  sourceRoot = "${finalAttrs.src.name}/client/python";
 
   patches = [ ./use-packaged-server.patch ];
 
@@ -57,7 +44,7 @@ buildPythonPackage (finalAttrs: {
   preCheck = ''
     export TRAILBASE_BIN=${lib.getExe trailbase}
     export TRAILBASE_TESTFIXTURE="$TMPDIR/testfixture"
-    cp -r ${trailbase.src}/client/testfixture "$TRAILBASE_TESTFIXTURE"
+    cp -r ${finalAttrs.src}/client/testfixture "$TRAILBASE_TESTFIXTURE"
     chmod -R u+w "$TRAILBASE_TESTFIXTURE"
 
     # promote_anonymous tries to send mail; the fixture has no SMTP.
@@ -69,17 +56,24 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "trailbase" ];
 
-  passthru.updateScript = nix-update-script { };
+  # nixpkgs-update: no auto update
+  #  (automatically sycned with trailbase package)
 
   meta = {
     description = "TrailBase client for Python";
-    homepage = "https://pypi.org/project/trailbase/";
-    changelog = "https://github.com/trailbaseio/trailbase/releases";
-    license = with lib.licenses; [
-      asl20
-      osl3
-    ];
-    maintainers = [ lib.maintainers.lucasew ];
-    teams = [ lib.teams.ngi ];
+
+    inherit (trailbase.meta)
+      homepage
+      changelog
+      maintainers
+      teams
+      ;
+
+    license =
+      with lib.licenses;
+      OR [
+        asl20
+        osl3
+      ];
   };
 })
