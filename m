From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mysqlclient: 2.2.7 -> 2.3.0
Date: Wed, 14 Oct 2026 20:23:34 +0000
Message-ID: <574133.patch.1a9f7f5e4ef6@nixpkgs.nixlore.dev>
In-Reply-To: <574133@nixpkgs.nixlore.dev>
References: <574133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574133/commits/1a9f7f5e4ef68828a85141769d6fb2706e7de518
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyMySQL/mysqlclient/compare/v2.2.7...v2.3.0

Changelog: https://github.com/PyMySQL/mysqlclient/releases/tag/v2.3.0
---
 .../python-modules/mysqlclient/default.nix    | 35 ++++++++++++++-----
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/mysqlclient/default.nix b/pkgs/development/python-modules/mysqlclient/default.nix
index 231a702c3614..c4ff396e9eef 100644
--- a/pkgs/development/python-modules/mysqlclient/default.nix
+++ b/pkgs/development/python-modules/mysqlclient/default.nix
@@ -1,15 +1,25 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   libmysqlclient,
   pkg-config,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mysqlclient";
-  version = "2.2.7";
-  format = "setuptools";
+  version = "2.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PyMySQL";
+    repo = "mysqlclient";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-15FN6XY8dcw51YNBALD6JQD/nejLuMyDZx9uHK6NU1k=";
+  };
+
+  build-system = [ setuptools ];
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -18,14 +28,21 @@ buildPythonPackage rec {
   # Tests need a MySQL database
   doCheck = false;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-JK4itZQW1fzOfpnJ03VINQtFZbqsgvleFJysbOQWOEU=";
-  };
+  pythonImportsCheck = [
+    "MySQLdb"
+    "MySQLdb._mysql"
+    "MySQLdb._exceptions"
+    "MySQLdb.connections"
+    "MySQLdb.constants"
+    "MySQLdb.converters"
+    "MySQLdb.cursors"
+    "MySQLdb.times"
+  ];
 
   meta = {
+    changelog = "https://github.com/PyMySQL/mysqlclient/releases/tag/${finalAttrs.src.tag}";
     description = "Python interface to MySQL";
     homepage = "https://github.com/PyMySQL/mysqlclient-python";
     license = lib.licenses.gpl2Only;
   };
-}
+})
