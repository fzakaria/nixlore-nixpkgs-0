From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pysptk: migrate to pyproject
Date: Thu, 18 Jun 2026 13:41:03 +0000
Message-ID: <532986.patch.34f9858ab34b@nixpkgs.nixlore.dev>
In-Reply-To: <532986@nixpkgs.nixlore.dev>
References: <532986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532986/commits/34f9858ab34b0e79622f939465e7a6a0c4a70be9
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysptk/default.nix         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix
index c8d0b410e822..eca95a85c866 100644
--- a/pkgs/development/python-modules/pysptk/default.nix
+++ b/pkgs/development/python-modules/pysptk/default.nix
@@ -1,19 +1,19 @@
 {
   lib,
   buildPythonPackage,
+  fetchPypi,
   cython,
+  setuptools,
   decorator,
-  fetchPypi,
   numpy,
   scipy,
-  setuptools,
-  six,
+  standard-pkg-resources,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pysptk";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   __structuredAttrs = true;
 
@@ -23,16 +23,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-eLHJM4v3laQc3D/wP81GmcQBwyP1RjC7caGXEAeNCz8=";
   };
 
-  env.PYSPTK_BUILD_VERSION = 0;
-
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    cython
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     decorator
     numpy
     scipy
-    setuptools
-    six
+    standard-pkg-resources
   ];
 
   # Tests are not part of the PyPI releases
