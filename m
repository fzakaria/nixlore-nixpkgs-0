From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pyflyby: modernise
Date: Fri, 30 Oct 2026 19:10:59 +0000
Message-ID: <581086.patch.3da96a4f7ea6@nixpkgs.nixlore.dev>
In-Reply-To: <581086@nixpkgs.nixlore.dev>
References: <581086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581086/commits/3da96a4f7ea63c1bc2d4c12105b44b077d72494c
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyflyby/package.nix | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
index 366ca2316fcb..ddf9cd72107a 100644
--- a/pkgs/by-name/py/pyflyby/package.nix
+++ b/pkgs/by-name/py/pyflyby/package.nix
@@ -1,34 +1,33 @@
 {
-  lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
+  lib,
 }:
-let
-  version = "1.9.11";
-in
-python3.pkgs.buildPythonApplication rec {
-  inherit version;
+
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyflyby";
+  version = "1.9.11";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deshaw";
     repo = "pyflyby";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-BBFLkojG0MeJ8Bj8cc10x/rUITqb4/UbLB+FQIVpYrw=";
   };
 
-  build-system = with python3.pkgs; [
+  build-system = with python3Packages; [
     setuptools
     wheel
   ];
 
-  dependencies = with python3.pkgs; [
-    six
-    toml
-    isort
+  dependencies = with python3Packages; [
     black
     ipython
+    isort
+    six
+    toml
   ];
 
   pythonImportsCheck = [ "pyflyby" ];
@@ -40,4 +39,4 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ jfvillablanca ];
     mainProgram = "py";
   };
-}
+})
