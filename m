From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.capstone_4: add pkg-resources-backport
Date: Sat, 24 Oct 2026 09:27:15 +0000
Message-ID: <578227.patch.45f58fddf811@nixpkgs.nixlore.dev>
In-Reply-To: <578227@nixpkgs.nixlore.dev>
References: <578227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578227/commits/45f58fddf8110b9a01188400b1be84695411b24b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/capstone/4.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/capstone/4.nix b/pkgs/development/python-modules/capstone/4.nix
index e11c9ef69952..7d87a84526e5 100644
--- a/pkgs/development/python-modules/capstone/4.nix
+++ b/pkgs/development/python-modules/capstone/4.nix
@@ -2,15 +2,16 @@
   lib,
   buildPythonPackage,
   capstone_4,
-  stdenv,
-  setuptools,
   fetchpatch,
+  pkg-resources-backport,
+  setuptools,
+  stdenv,
 }:
 
 buildPythonPackage {
-  format = "setuptools";
   pname = "capstone";
   inherit (capstone_4) version src;
+  pyproject = true;
 
   sourceRoot = "${capstone_4.src.name}/bindings/python";
   patches = [
@@ -36,7 +37,12 @@ buildPythonPackage {
     "macosx_11_0"
   ];
 
-  propagatedBuildInputs = [ setuptools ];
+  build-system = [
+    setuptools
+    pkg-resources-backport
+  ];
+
+  dependencies = [ setuptools ];
 
   checkPhase = ''
     mv capstone capstone.hidden
@@ -45,9 +51,9 @@ buildPythonPackage {
   '';
 
   meta = {
+    description = "Python bindings for Capstone disassembly engine";
     homepage = "http://www.capstone-engine.org/";
     license = lib.licenses.bsdOriginal;
-    description = "Python bindings for Capstone disassembly engine";
     maintainers = with lib.maintainers; [
       bennofs
       ris
