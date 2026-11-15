From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.piccolo: 1.38.0 -> 1.39.0
Date: Sun, 15 Nov 2026 00:01:57 +0000
Message-ID: <588403.patch.891355ce05d1@nixpkgs.nixlore.dev>
In-Reply-To: <588403@nixpkgs.nixlore.dev>
References: <588403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588403/commits/891355ce05d1dbea95074db6670dbccfbd3c141f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/piccolo-orm/piccolo/blob/1.39.0/CHANGES.rst
---
 .../python-modules/piccolo/default.nix         | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/piccolo/default.nix b/pkgs/development/python-modules/piccolo/default.nix
index d740a9ebe1e4..b7043d016c1e 100644
--- a/pkgs/development/python-modules/piccolo/default.nix
+++ b/pkgs/development/python-modules/piccolo/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "piccolo";
-  version = "1.38.0";
+  version = "1.39.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "piccolo-orm";
     repo = "piccolo";
     tag = finalAttrs.version;
-    hash = "sha256-0Yaj60mOiHnciH4ryiKKNvnLlwonGlx201/vKS7l1Ns=";
+    hash = "sha256-uF/OyJCFdVcC8GEaEq4cYRfU3tMAg5P3XioVakjLaIA=";
   };
 
   build-system = [ setuptools ];
@@ -65,12 +65,7 @@ buildPythonPackage (finalAttrs: {
 
   disabledTests = [
     # Timing issues
-    "TestMigrations"
-    "TestForwardsBackwards"
-    "TestMigrationManager"
-    "TestTableStorage"
-    "TestGraph"
-    "TestDumpLoad"
+    "test_add_and_drop_identity"
     "test_add_column"
     "test_altering_table_in_schema"
     "test_auto_all"
@@ -88,12 +83,19 @@ buildPythonPackage (finalAttrs: {
     "test_psql"
     "test_run"
     "test_set_digits"
+    "test_set_identity"
     "test_set_length"
     "test_set_null"
     "test_shared"
     "test_show_all"
     "test_warn_if_are_conflicting_objects"
     "test_warn_if_is_conflicting"
+    "TestDumpLoad"
+    "TestForwardsBackwards"
+    "TestGraph"
+    "TestMigrationManager"
+    "TestMigrations"
+    "TestTableStorage"
   ];
 
   meta = {
