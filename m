From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-security: 5.8.2 -> 5.9.4
Date: Wed, 09 Dec 2026 17:59:26 +0000
Message-ID: <599951.patch.92f0e4f0f926@nixpkgs.nixlore.dev>
In-Reply-To: <599951@nixpkgs.nixlore.dev>
References: <599951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599951/commits/92f0e4f0f926ddb295abb0797c1ad18517acdbcd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/flask-security/compare/5.8.2...5.9.4

Changelog: https://github.com/pallets-eco/flask-security/blob/5.9.4/CHANGES.rst
---
 .../python-modules/flask-security/default.nix       | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 70f7f543996c..404ecaa41b5f 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -11,8 +11,8 @@
   # extras: common
   argon2-cffi,
   bcrypt,
-  bleach,
   flask-mail,
+  nh3,
 
   # extras: fsqla
   flask-sqlalchemy,
@@ -31,7 +31,6 @@
   flask-login,
   flask-principal,
   flask-wtf,
-  libpass,
   markupsafe,
   passlib,
   importlib-resources,
@@ -51,14 +50,14 @@
 
 buildPythonPackage rec {
   pname = "flask-security";
-  version = "5.8.2";
+  version = "5.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-security";
     tag = version;
-    hash = "sha256-WRhQqSSlPKqY/NxqPCG3izYy782vCq6JGRzReL8Qwqw=";
+    hash = "sha256-rDUOVMgW56E8XS057RYH62EiZaEXQCn6JpGNqB0LZxs=";
   };
 
   build-system = [ flit-core ];
@@ -70,7 +69,7 @@ buildPythonPackage rec {
     flask-principal
     flask-wtf
     markupsafe
-    libpass
+    passlib
     wtforms
   ];
 
@@ -82,8 +81,8 @@ buildPythonPackage rec {
     common = [
       argon2-cffi
       bcrypt
-      bleach
       flask-mail
+      nh3
     ];
     fsqla = [
       flask-sqlalchemy
@@ -114,7 +113,7 @@ buildPythonPackage rec {
   ++ optional-dependencies.mfa;
 
   preCheck = ''
-    pybabel compile --domain flask_security -d flask_security/translations
+    pybabel compile --domain flask_security -d tests/translations
   '';
 
   disabledTests = [
