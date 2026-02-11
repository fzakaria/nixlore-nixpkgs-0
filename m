From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] tclint: override python3Packages
Date: Wed, 11 Feb 2026 11:10:00 +0000
Message-ID: <489386.patch.477d5d119132@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/477d5d11913210b839f00d2b833a442957685cb1
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tclint/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tc/tclint/package.nix b/pkgs/by-name/tc/tclint/package.nix
index 7e1735efcb6b..19f29c445656 100644
--- a/pkgs/by-name/tc/tclint/package.nix
+++ b/pkgs/by-name/tc/tclint/package.nix
@@ -6,7 +6,15 @@
   versionCheckHook,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      lsprotocol = self.lsprotocol_2023;
+      pygls = self.pygls_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication rec {
   pname = "tclint";
   version = "0.7.0";
   pyproject = true;
@@ -18,7 +26,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-GkWQlOmPh/IpkdcNKkaHJoVDD2r5wCSFeMZA96dxiXM=";
   };
 
-  build-system = with python3Packages; [
+  build-system = with pythonPackages; [
     setuptools
     setuptools-scm
   ];
@@ -27,12 +35,12 @@ python3Packages.buildPythonApplication rec {
     "importlib-metadata"
     "pathspec"
   ];
-  dependencies = with python3Packages; [
+  dependencies = with pythonPackages; [
     importlib-metadata
     pathspec
     ply
-    pygls_1
-    lsprotocol_2023
+    pygls
+    lsprotocol
     tomli
     voluptuous
   ];
@@ -41,7 +49,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = [
     addBinToPathHook
-    python3Packages.pytestCheckHook
+    pythonPackages.pytestCheckHook
     versionCheckHook
   ];
   versionCheckProgramArg = "--version";
