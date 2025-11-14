From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-security: 5.6.2 -> 5.7.0
Date: Fri, 14 Nov 2025 07:48:55 +0000
Message-ID: <461494.patch.c92e5fbb71e8@nixpkgs.nixlore.dev>
In-Reply-To: <461494@nixpkgs.nixlore.dev>
References: <461494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461494/commits/c92e5fbb71e8a1e7246745b034865c1669df3a2f
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build failure due to bcrypt test failing

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/flask-security/default.nix      | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/flask-security/default.nix b/pkgs/development/python-modules/flask-security/default.nix
index 6d25642db6d1..d3f297a87a5f 100644
--- a/pkgs/development/python-modules/flask-security/default.nix
+++ b/pkgs/development/python-modules/flask-security/default.nix
@@ -13,7 +13,7 @@
   argon2-cffi,
   bcrypt,
   bleach,
-  flask-mailman,
+  flask-mail,
 
   # extras: fsqla
   flask-sqlalchemy,
@@ -52,16 +52,16 @@
 
 buildPythonPackage rec {
   pname = "flask-security";
-  version = "5.6.2";
+  version = "5.7.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-security";
     tag = version;
-    hash = "sha256-mEl98Yp4USKu+z636yAb5p5qPBzcdQraZ/XaPbDoGWU=";
+    hash = "sha256-y8qj9Ahb0J//15yWQ9iXkwTiuCTQlLFKriw9DUmEv/M=";
   };
 
   build-system = [ flit-core ];
@@ -73,8 +73,7 @@ buildPythonPackage rec {
     flask-principal
     flask-wtf
     markupsafe
-    (if pythonOlder "3.12" then passlib else libpass)
-    importlib-resources
+    libpass
     wtforms
   ];
 
@@ -87,12 +86,11 @@ buildPythonPackage rec {
       argon2-cffi
       bcrypt
       bleach
-      flask-mailman
+      flask-mail
     ];
     fsqla = [
       flask-sqlalchemy
       sqlalchemy
-      sqlalchemy-utils
     ];
     mfa = [
       cryptography
