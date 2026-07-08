From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] pinocchio: use jrl-cmakemodules docs helper
Date: Wed, 08 Jul 2026 09:35:31 +0000
Message-ID: <539525.patch.88b3b32f4972@nixpkgs.nixlore.dev>
In-Reply-To: <539525@nixpkgs.nixlore.dev>
References: <539525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539525/commits/88b3b32f4972b3227114da1c4c44c168c4fab0c4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinocchio/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pi/pinocchio/package.nix b/pkgs/by-name/pi/pinocchio/package.nix
index 66de2a0d5466..842951d1f6a5 100644
--- a/pkgs/by-name/pi/pinocchio/package.nix
+++ b/pkgs/by-name/pi/pinocchio/package.nix
@@ -5,10 +5,8 @@
   nix-update-script,
   stdenv,
 
-  # nativeBuildInputs
-  cmake,
-  doxygen,
-  pkg-config,
+  # buildInputs
+  jrl-cmakemodules,
 
   # propagatedBuildInputs
   boost,
@@ -16,7 +14,6 @@
   coal,
   console-bridge,
   eigen,
-  jrl-cmakemodules,
   urdfdom,
 
   # nativeCheckInputs
@@ -52,10 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    pkg-config
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+
+  buildInputs = [
+    jrl-cmakemodules
   ];
 
   propagatedBuildInputs = [
@@ -63,7 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     coal
     console-bridge
     eigen
-    jrl-cmakemodules
     urdfdom
   ]
   ++ lib.optionals collisionSupport [ coal ]
@@ -88,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
       "test-cpp-algorithm-utils-force"
     ];
 
-  cmakeFlags = [
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
     (lib.cmakeBool "BUILD_WITH_CASADI_SUPPORT" casadiSupport)
     (lib.cmakeBool "BUILD_WITH_COLLISION_SUPPORT" collisionSupport)
