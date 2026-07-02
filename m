From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/39] python3Packages.libsass: fix build
Date: Thu, 02 Jul 2026 11:06:50 +0000
Message-ID: <537770.patch.c8e7ab2adcfb@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/c8e7ab2adcfb916a467760d73826a3a30a91d721
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libsass/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/libsass/default.nix b/pkgs/development/python-modules/libsass/default.nix
index 348014d5fca4..f26c4bcb09be 100644
--- a/pkgs/development/python-modules/libsass/default.nix
+++ b/pkgs/development/python-modules/libsass/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   libsass,
-  six,
+  setuptools_80,
   pytestCheckHook,
   werkzeug,
 }:
@@ -11,7 +11,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "libsass";
   version = "0.23.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sass";
@@ -20,13 +20,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-CiSr9/3EDwpDEzu6VcMBAlm3CtKTmGYbZMnMEjyZVxI=";
   };
 
-  buildInputs = [ libsass ];
+  build-system = [ setuptools_80 ];
 
-  propagatedBuildInputs = [ six ];
+  buildInputs = [ libsass ];
 
-  preBuild = ''
-    export SYSTEM_SASS=true;
-  '';
+  env.SYSTEM_SASS = "true";
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -41,6 +39,7 @@ buildPythonPackage (finalAttrs: {
     description = "Python binding for libsass to compile Sass/SCSS";
     mainProgram = "pysassc";
     homepage = "https://sass.github.io/libsass-python/";
+    downloadPage = "https://github.com/sass/libsass-python";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
