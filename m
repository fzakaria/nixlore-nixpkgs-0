From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.opensfm: remove unused dependencies
Date: Thu, 12 Feb 2026 00:36:51 +0000
Message-ID: <489592.patch.c898d54cf69b@nixpkgs.nixlore.dev>
In-Reply-To: <489592@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592/commits/c898d54cf69bee79951b99adca9350c5ed28561c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove suitesparse, metis, eigen, lapack, gflags, glog, sphinx,
repoze-lru, and distutils which are no longer needed.
---
 .../python-modules/opensfm/default.nix         | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 138980e18569..450acba3784a 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -6,19 +6,13 @@
   cmake,
   opencv-python,
   ceres-solver,
-  suitesparse,
-  metis,
-  eigen,
   scikit-build-core,
   ninja,
   pkg-config,
   pybind11,
   numpy,
   pyyaml,
-  lapack,
   gtest,
-  gflags,
-  glog,
   pytestCheckHook,
   networkx,
   pillow,
@@ -27,12 +21,9 @@
   pyproj,
   python-dateutil,
   joblib,
-  repoze-lru,
   xmltodict,
-  distutils,
   cloudpickle,
   scipy,
-  sphinx,
   matplotlib,
   flask,
   fpdf2,
@@ -78,18 +69,11 @@ buildPythonPackage (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    sphinx
   ];
 
   buildInputs = [
     ceres-solver
-    suitesparse
-    metis
-    eigen
-    lapack
-    gflags
     gtest
-    glog
     pybind11
   ];
 
@@ -108,14 +92,12 @@ buildPythonPackage (finalAttrs: {
     pyproj
     python-dateutil
     joblib
-    repoze-lru
     xmltodict
     cloudpickle
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    distutils
   ];
 
   dontUseCmakeConfigure = true;
