From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.eigenpy: add testers.hasCmakeConfigModules
Date: Fri, 04 Dec 2026 16:37:26 +0000
Message-ID: <597560.patch.87ae8922898b@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560/commits/87ae8922898b2c993fb5d61cc025affcaaef8078
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eigenpy/default.nix        | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index 827613d23f6c..3cbe1d254a82 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -6,9 +6,6 @@
   fontconfig,
   stdenv,
 
-  # nativeBuildInputs
-  scipy,
-
   # buildInputs
   boost,
   jrl-cmakemodules,
@@ -18,6 +15,10 @@
   eigen,
   numpy,
 
+  # checks
+  scipy,
+  testers,
+
   # options
   withCholmod ? false,
 }:
@@ -52,12 +53,12 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
 
   buildInputs = [
-    boost
     jrl-cmakemodules
   ]
   ++ lib.optional withCholmod suitesparse;
 
   propagatedBuildInputs = [
+    boost
     eigen
     numpy
   ];
@@ -68,7 +69,14 @@ buildPythonPackage (finalAttrs: {
     scipy
   ];
 
-  passthru = { inherit withCholmod; };
+  passthru = {
+    inherit withCholmod;
+    tests = {
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
 
   meta = {
     description = "Bindings between Numpy and Eigen using Boost.Python";
@@ -80,5 +88,6 @@ buildPythonPackage (finalAttrs: {
       wegank
     ];
     platforms = lib.platforms.unix;
+    cmakeConfigModules = [ "eigenpy" ];
   };
 })
