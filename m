From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cups-printers: 1.0.0 -> 1.1.0
Date: Wed, 08 Apr 2026 22:52:22 +0000
Message-ID: <508100.patch.cc1fe3e1247c@nixpkgs.nixlore.dev>
In-Reply-To: <508100@nixpkgs.nixlore.dev>
References: <508100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508100/commits/cc1fe3e1247c49831976f78ed9214b43b45276a6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/audiusGmbH/cups-printers/blob/1.1.0/CHANGELOG.md
---
 pkgs/by-name/cu/cups-printers/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/cups-printers/package.nix b/pkgs/by-name/cu/cups-printers/package.nix
index ac1c4c16a285..faa88bd80f28 100644
--- a/pkgs/by-name/cu/cups-printers/package.nix
+++ b/pkgs/by-name/cu/cups-printers/package.nix
@@ -6,17 +6,18 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cups-printers";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "audiusGmbH";
     repo = "cups-printers";
     tag = finalAttrs.version;
-    hash = "sha256-HTR9t9ElQmCzJfdWyu+JQ8xBfDNpXl8XtNsJxGSfBXk=";
+    hash = "sha256-Fne7V9dEZwdV6OsQPg2gzrz/wloAOOuwlx3CqXOyWBc=";
   };
 
   pythonRelaxDeps = [
+    "rich"
     "typer"
     "validators"
   ];
@@ -25,6 +26,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3.pkgs; [
     pycups
+    rich
     typer
     validators
   ];
@@ -37,7 +39,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Tool for interacting with a CUPS server";
     homepage = "https://github.com/audiusGmbH/cups-printers";
-    changelog = "https://github.com/audiusGmbH/cups-printers/blob/${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/audiusGmbH/cups-printers/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "cups-printers";
