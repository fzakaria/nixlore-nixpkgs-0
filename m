From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pot: add to nativeCheckInputs
Date: Wed, 25 Nov 2026 08:16:11 +0000
Message-ID: <592921.patch.c06d572aacee@nixpkgs.nixlore.dev>
In-Reply-To: <592921@nixpkgs.nixlore.dev>
References: <592921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592921/commits/c06d572aacee0667dbe9271b1111b5e064cb8624
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pot/default.nix            | 37 ++++++++++++++++---
 1 file changed, 31 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pot/default.nix b/pkgs/development/python-modules/pot/default.nix
index 0c1cb7a1d5ae..c74d97dde7a9 100644
--- a/pkgs/development/python-modules/pot/default.nix
+++ b/pkgs/development/python-modules/pot/default.nix
@@ -15,11 +15,11 @@
   # optional-dependencies
   # backend-jax
   jax,
-  jaxlib,
   # backend-tf
   tensorflow,
   # backend-torch
   torch,
+  torch-geometric,
   # cvxopt
   cvxopt,
   # dr
@@ -32,6 +32,8 @@
   # tests
   pytestCheckHook,
   pytest-cov-stub,
+  python,
+  cvxpy,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -73,10 +75,7 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     backend-numpy = [ ];
-    backend-jax = [
-      jax
-      jaxlib
-    ];
+    backend-jax = [ jax ];
     backend-cupy = [ ];
     backend-tf = [ tensorflow ];
     backend-torch = [ torch ];
@@ -88,14 +87,40 @@ buildPythonPackage (finalAttrs: {
     ];
     gnn = [
       torch
-      # torch-geometric
+      torch-geometric
     ];
     plot = [ matplotlib ];
+    # geomloss = [ geomloss ];
+    all = [
+      jax
+      tensorflow
+      torch
+      cvxopt
+      scikit-learn
+      pymanopt
+      autograd
+      torch-geometric
+      matplotlib
+      # geomloss
+    ];
   };
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
+    jax
+    torch
+    cvxopt
+    scikit-learn
+    autograd
+    torch-geometric
+    matplotlib
+    cvxpy
+  ]
+  # tensorflow is broken on Python 3.14
+  ++ lib.optionals (lib.versionOlder python.version "3.14") [
+    tensorflow
+    pymanopt
   ];
 
   # need to run the tests with the built package next to the test directory
