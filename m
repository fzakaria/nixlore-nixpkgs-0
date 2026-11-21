From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.sqlmodel: 0.0.42 -> 0.0.48
Date: Sat, 21 Nov 2026 22:07:58 +0000
Message-ID: <591501.patch.b8dafc139a57@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/b8dafc139a57be800bf42f18596ccdea96b077c9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fastapi/sqlmodel/releases/tag/0.0.48
---
 pkgs/development/python-modules/sqlmodel/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index a04b86f20fe0..4944e68aecc6 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   buildPythonPackage,
+  alembic,
+  aiosqlite,
   black,
   jinja2,
   dirty-equals,
@@ -15,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlmodel";
-  version = "0.0.42";
+  version = "0.0.48";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastapi";
     repo = "sqlmodel";
     tag = finalAttrs.version;
-    hash = "sha256-fhj3mWep7Wdw9AYu9ibIWY5plKe+w6F6PghiUsb6z5o=";
+    hash = "sha256-qvbU9gatlVNgkRTc3WESn+neD79nE+I8gw3+uKOJYo4=";
   };
 
   build-system = [ pdm-backend ];
@@ -33,6 +35,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    alembic
+    aiosqlite
     black
     jinja2
     dirty-equals
