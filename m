From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.casatools: 6.7.5.18 -> 6.7.6.14
Date: Mon, 16 Nov 2026 19:35:16 +0000
Message-ID: <589139.patch.afb0d7b1a976@nixpkgs.nixlore.dev>
In-Reply-To: <589139@nixpkgs.nixlore.dev>
References: <589139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589139/commits/afb0d7b1a97636cad417a8b2fba7728764acd2f6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/casatools/default.nix      | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/casatools/default.nix b/pkgs/development/python-modules/casatools/default.nix
index 80c57bf530b6..b80dd3181b47 100644
--- a/pkgs/development/python-modules/casatools/default.nix
+++ b/pkgs/development/python-modules/casatools/default.nix
@@ -27,31 +27,32 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "casatools";
-  version = "6.7.5.18";
+  version = "6.7.6.14";
+  pyproject = true;
 
   src = fetchgit {
     url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    hash = "sha256-ZMcowd7EqP5CO6JNbvbOZ3X9boPKKMUwRL2RBCHTo34=";
     fetchSubmodules = false;
   };
 
   sourceRoot = "${finalAttrs.src.name}/casatools";
 
-  format = "pyproject";
-
   nativeBuildInputs = [
     cmake
     pkg-config
     swig
-    flex
-    bison
-    gfortran
+    #flex
+    #bison
+    #gfortran
     jdk
-    grpc
+    #grpc
+  ];
+
+  build-system = [
+    numpy
     setuptools
-    wheel
-    build
   ];
 
   dontConfigure = true;
@@ -59,10 +60,10 @@ buildPythonPackage (finalAttrs: {
   buildInputs = [
     casacpp
     xercesc
-    readline
+    #readline
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     casaconfig
   ];
