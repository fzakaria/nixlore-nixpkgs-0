From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.wtforms-sqlalchemy: 0.4.2 -> unstable-2026-10-22
Date: Sat, 24 Oct 2026 18:33:53 +0000
Message-ID: <578423.patch.4f2258687a66@nixpkgs.nixlore.dev>
In-Reply-To: <578423@nixpkgs.nixlore.dev>
References: <578423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578423/commits/4f2258687a6640fbff003088e60d898f28be91c6
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pallets-eco/wtforms-sqlalchemy/compare/0.4.2...main

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/wtforms-sqlalchemy/default.nix  | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix b/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
index fc5eb4e28362..6d5150317aa6 100644
--- a/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/wtforms-sqlalchemy/default.nix
@@ -8,16 +8,16 @@
   wtforms,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "wtforms-sqlalchemy";
-  version = "0.4.2";
+  version = "0.4.2-unstable-2026-10-22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "wtforms-sqlalchemy";
-    tag = version;
-    hash = "sha256-E2F8lOcgne2yGEyn6g8j3mHr045eOyKu77DFGwWTPkc=";
+    rev = "de4a20bc725fead457bb9834cfdcb68aa67b31d3";
+    hash = "sha256-TJx3r2mHa8pa+40K7he4mONH3iDajBSdY7YAf4DDLoo=";
   };
 
   build-system = [
@@ -33,12 +33,16 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
+
   pythonImportsCheck = [ "wtforms_sqlalchemy" ];
 
   meta = {
     description = "WTForms integration for SQLAlchemy";
     homepage = "https://github.com/pallets-eco/wtforms-sqlalchemy";
-    changelog = "https://github.com/pallets-eco/wtforms-sqlalchemy/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/pallets-eco/wtforms-sqlalchemy/blob/main/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
