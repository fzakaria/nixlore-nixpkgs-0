From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.flask-admin: 2.0.2 -> 2.1.0
Date: Fri, 01 May 2026 20:53:34 +0000
Message-ID: <515612.patch.2a451d7b9d11@nixpkgs.nixlore.dev>
In-Reply-To: <515612@nixpkgs.nixlore.dev>
References: <515612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515612/commits/2a451d7b9d118c0cba74e09b013ab69ac1a79ae7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/flask-admin/flask-admin/compare/v2.0.2...v2.1.0

Changelog: https://github.com/flask-admin/flask-admin/releases/tag/v2.1.0
---
 .../development/python-modules/flask-admin/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
index 0ce8626d7114..1cc2e1fbc908 100644
--- a/pkgs/development/python-modules/flask-admin/default.nix
+++ b/pkgs/development/python-modules/flask-admin/default.nix
@@ -13,6 +13,8 @@
   # sqlalchemy
   flask-sqlalchemy,
   sqlalchemy,
+  # sqlalchemy-lite
+  flask-sqlalchemy-lite,
   # sqlalchemy-with-utils
   arrow,
   colour,
@@ -50,14 +52,14 @@
 
 buildPythonPackage rec {
   pname = "flask-admin";
-  version = "2.0.2";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flask-admin";
     repo = "flask-admin";
     tag = "v${version}";
-    hash = "sha256-HjK+ddMtT8QJ/KSFj9v28jflf2f6M+Gx1rJjCdWUUFM=";
+    hash = "sha256-xEVsYYwpcHMyvlmUYDviM5MLVz8bWLShUW6GOpfAmro=";
   };
 
   build-system = [ flit-core ];
@@ -75,6 +77,9 @@ buildPythonPackage rec {
       flask-sqlalchemy
       sqlalchemy
     ];
+    sqlalchemy-lite = [
+      flask-sqlalchemy-lite
+    ];
     sqlalchemy-with-utils = optional-dependencies.sqlalchemy ++ [
       arrow
       colour
@@ -121,6 +126,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ]
   ++ lib.flatten [
+    optional-dependencies.sqlalchemy-lite
     optional-dependencies.sqlalchemy-with-utils
     optional-dependencies.mongoengine
     optional-dependencies.peewee
