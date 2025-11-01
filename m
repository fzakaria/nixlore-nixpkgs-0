From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.mim-solvers: make standalone optional
Date: Sat, 01 Nov 2025 13:27:14 +0000
Message-ID: <457543.patch.2b60613f8763@nixpkgs.nixlore.dev>
In-Reply-To: <457543@nixpkgs.nixlore.dev>
References: <457543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457543/commits/2b60613f8763ede13a1cff2ff533e8afe123f6dc
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mim-solvers/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mim-solvers/default.nix b/pkgs/development/python-modules/mim-solvers/default.nix
index ebb18af22dfd..ca90458c4476 100644
--- a/pkgs/development/python-modules/mim-solvers/default.nix
+++ b/pkgs/development/python-modules/mim-solvers/default.nix
@@ -19,6 +19,8 @@
 
   # nativeCheckInputs
   pytest,
+
+  buildStandalone ? true,
 }:
 toPythonModule (
   mim-solvers.overrideAttrs (super: {
@@ -26,7 +28,7 @@ toPythonModule (
 
     cmakeFlags = super.cmakeFlags ++ [
       (lib.cmakeBool "BUILD_PYTHON_INTERFACE" true)
-      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" true)
+      (lib.cmakeBool "BUILD_STANDALONE_PYTHON_INTERFACE" buildStandalone)
     ];
 
     # this is used by CMake at configure/build time
@@ -38,12 +40,12 @@ toPythonModule (
       boost
       crocoddyl
       eigenpy
-      mim-solvers
       osqp
       proxsuite
       scipy
     ]
-    ++ super.propagatedBuildInputs;
+    ++ super.propagatedBuildInputs
+    ++ lib.optional buildStandalone mim-solvers;
 
     nativeCheckInputs = super.nativeCheckInputs ++ [
       pythonImportsCheckHook
