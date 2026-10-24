From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlmodel: 0.0.42 -> 0.0.48
Date: Sat, 24 Oct 2026 19:55:49 +0000
Message-ID: <578478.patch.8810d61b95de@nixpkgs.nixlore.dev>
In-Reply-To: <578478@nixpkgs.nixlore.dev>
References: <578478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578478/commits/8810d61b95dec18cf4aa31176cbd96c46a1b5450
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fastapi/sqlmodel/releases/tag/0.0.48
---
 pkgs/development/python-modules/sqlmodel/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sqlmodel/default.nix b/pkgs/development/python-modules/sqlmodel/default.nix
index 1defc002ef01..c2c4036a8d33 100644
--- a/pkgs/development/python-modules/sqlmodel/default.nix
+++ b/pkgs/development/python-modules/sqlmodel/default.nix
@@ -1,5 +1,7 @@
 {
   lib,
+  alembic,
+  aiosqlite,
   buildPythonPackage,
   black,
   jinja2,
@@ -11,18 +13,19 @@
   pytestCheckHook,
   sqlalchemy,
   typer,
+  typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sqlmodel";
-  version = "0.0.42";
+  version = "0.0.48";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tiangolo";
     repo = "sqlmodel";
     tag = finalAttrs.version;
-    hash = "sha256-fhj3mWep7Wdw9AYu9ibIWY5plKe+w6F6PghiUsb6z5o=";
+    hash = "sha256-qvbU9gatlVNgkRTc3WESn+neD79nE+I8gw3+uKOJYo4=";
   };
 
   build-system = [ pdm-backend ];
@@ -30,9 +33,12 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     pydantic
     sqlalchemy
+    typing-extensions
   ];
 
   nativeCheckInputs = [
+    alembic
+    aiosqlite
     black
     jinja2
     dirty-equals
