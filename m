From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocinferno: 0.6.2-unstable-2026-08-03 -> 0.7.0
Date: Sun, 15 Nov 2026 01:20:23 +0000
Message-ID: <588418.patch.734149f347dc@nixpkgs.nixlore.dev>
In-Reply-To: <588418@nixpkgs.nixlore.dev>
References: <588418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588418/commits/734149f347dc0b0793d8b9c45284490fcb89dbcc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NetSPI/OCInferno/releases/tag/0.7.0
---
 pkgs/by-name/oc/ocinferno/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oc/ocinferno/package.nix b/pkgs/by-name/oc/ocinferno/package.nix
index 0ee622ab5de1..321e1ebc006d 100644
--- a/pkgs/by-name/oc/ocinferno/package.nix
+++ b/pkgs/by-name/oc/ocinferno/package.nix
@@ -7,15 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ocinferno";
-  version = "0.6.2-unstable-2026-08-03";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NetSPI";
     repo = "OCInferno";
-    # https://github.com/NetSPI/OCInferno/issues/30
-    rev = "3cb32c783ad3a39ffc378005db8f0b30bb967be6";
-    hash = "sha256-dOemOE3+FOMQxQ7yseBbPjSLCoHQxl/3t7Y6mFfC3yI=";
+    tag = finalAttrs.version;
+    hash = "sha256-6CpyJxCiwM9bTX7VpsRdYXfJTIw7s24Aj0nWPbIcCo0=";
   };
 
   pythonRelaxDeps = [ "oci" ];
@@ -23,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
+    kubernetes
     oci
     oci-lexer-parser
     pandas
@@ -40,6 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Tool for enumeration/download/graphical analysis of OCI content";
     homepage = "https://github.com/NetSPI/OCInferno";
+    changelog = "https://github.com/NetSPI/OCInferno/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "ocinferno";
