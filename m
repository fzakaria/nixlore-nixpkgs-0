From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy-continuum: drop sqlalchemy-{i18n,utils} removed in 1.5.x
Date: Sat, 23 May 2026 13:54:14 +0000
Message-ID: <523368.patch.0c5ae3167628@nixpkgs.nixlore.dev>
In-Reply-To: <523368@nixpkgs.nixlore.dev>
References: <523368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523368/commits/0c5ae31676284e0299dc239cc4b1f05686d97eb8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlalchemy-continuum/default.nix   | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-continuum/default.nix b/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
index b168e4752788..bdb39bd50153 100644
--- a/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-continuum/default.nix
@@ -6,12 +6,11 @@
   flask,
   flask-login,
   flask-sqlalchemy,
+  packaging,
   psycopg2,
   pymysql,
   pytestCheckHook,
   sqlalchemy,
-  sqlalchemy-i18n,
-  sqlalchemy-utils,
 }:
 
 buildPythonPackage rec {
@@ -29,17 +28,16 @@ buildPythonPackage rec {
 
   dependencies = [
     sqlalchemy
-    sqlalchemy-utils
   ];
 
   optional-dependencies = {
     flask = [ flask ];
     flask-login = [ flask-login ];
     flask-sqlalchemy = [ flask-sqlalchemy ];
-    i18n = [ sqlalchemy-i18n ];
   };
 
   nativeCheckInputs = [
+    packaging
     psycopg2
     pymysql
     pytestCheckHook
@@ -48,11 +46,6 @@ buildPythonPackage rec {
   ++ optional-dependencies.flask-login
   ++ optional-dependencies.flask-sqlalchemy;
 
-  disabledTestPaths = [
-    # requires sqlalchemy-i18n, which is incompatible with sqlalchemy>=2
-    "tests/test_i18n.py"
-  ];
-
   preCheck = ''
     # Indicate tests that we don't have a database server at hand
     export DB=sqlite
