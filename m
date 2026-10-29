From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/44] python3Packages.oslo-db: build from source, use finalAttrs
Date: Thu, 29 Oct 2026 07:39:08 +0000
Message-ID: <580416.patch.dda2183bf824@nixpkgs.nixlore.dev>
In-Reply-To: <580416@nixpkgs.nixlore.dev>
References: <580416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580416/commits/dda2183bf8241047a52822077cbda00afafbf9f1
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/oslo-db/default.nix        | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-db/default.nix b/pkgs/development/python-modules/oslo-db/default.nix
index e5819a12714b..585ad370c342 100644
--- a/pkgs/development/python-modules/oslo-db/default.nix
+++ b/pkgs/development/python-modules/oslo-db/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   aiosqlite,
   alembic,
   debtcollector,
@@ -20,17 +20,26 @@
   testscenarios,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "oslo-db";
   version = "18.1.1";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "oslo_db";
-    inherit version;
-    hash = "sha256-Ujm6BZuUw4HGG1q+YHrc0V6u6N8RXerduKNtyzZuRPo=";
+  src = fetchFromGitHub {
+    owner = "openstack";
+    repo = "oslo.db";
+    tag = finalAttrs.version;
+    hash = "sha256-YBF0JeaS65NWkvsM0K0WB3TtYqsHEwCbLyi29v6+WTI=";
   };
 
+  # Manually set version since pbr wants to get it from git (not in a tarball)
+  env.PBR_VERSION = finalAttrs.version;
+
+  postPatch = ''
+    # pbr needs git to ship subpackages and package data
+    echo "recursive-include oslo_db *" > MANIFEST.in
+  '';
+
   build-system = [
     pbr
     setuptools
@@ -57,7 +66,11 @@ buildPythonPackage rec {
     testscenarios
   ];
 
-  pythonImportsCheck = [ "oslo_db" ];
+  pythonImportsCheck = [
+    "oslo_db"
+    "oslo_db.sqlalchemy"
+    "oslo_db.sqlalchemy.migration_cli"
+  ];
 
   meta = {
     description = "Oslo Database library";
@@ -65,4 +78,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     teams = [ lib.teams.openstack ];
   };
-}
+})
