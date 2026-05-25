From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy-continuum: drop sqlalchemy-{i18n,utils} removed in 1.5.x
Date: Mon, 25 May 2026 19:02:30 +0000
Message-ID: <524155.patch.b7f6ae77f45f@nixpkgs.nixlore.dev>
In-Reply-To: <524155@nixpkgs.nixlore.dev>
References: <524155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524155/commits/b7f6ae77f45fadaa03bf414204355cdeb06839d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c5ae31676284e0299dc239cc4b1f05686d97eb8)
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
