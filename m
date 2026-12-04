From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.eigenpy: add accelerate & suitesparse support, fix testing
Date: Fri, 04 Dec 2026 16:37:25 +0000
Message-ID: <597560.patch.78a9cab6ee25@nixpkgs.nixlore.dev>
In-Reply-To: <597560@nixpkgs.nixlore.dev>
References: <597560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597560/commits/78a9cab6ee25ac5e31c4c2746f6b3b7c3a847bb1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stack-of-tasks/eigenpy/compare/v3.13.0...v3.14.0

Changelog: https://github.com/stack-of-tasks/eigenpy/releases/tag/v3.14.0
---
 .../python-modules/eigenpy/default.nix        | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/eigenpy/default.nix b/pkgs/development/python-modules/eigenpy/default.nix
index a020a0048afc..827613d23f6c 100644
--- a/pkgs/development/python-modules/eigenpy/default.nix
+++ b/pkgs/development/python-modules/eigenpy/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fontconfig,
+  stdenv,
 
   # nativeBuildInputs
   scipy,
@@ -11,12 +12,15 @@
   # buildInputs
   boost,
   jrl-cmakemodules,
+  suitesparse,
 
   # propagatedBuildInputs
   eigen,
   numpy,
-}:
 
+  # options
+  withCholmod ? false,
+}:
 buildPythonPackage (finalAttrs: {
   pname = "eigenpy";
   version = "3.14.0";
@@ -36,34 +40,36 @@ buildPythonPackage (finalAttrs: {
   ];
 
   cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
-    "-DINSTALL_DOCUMENTATION=ON"
-    "-DBUILD_TESTING=ON"
-    "-DBUILD_TESTING_SCIPY=ON"
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
+    (lib.cmakeBool "BUILD_TESTING_SCIPY" finalAttrs.finalPackage.doInstallCheck)
+    (lib.cmakeBool "BUILD_WITH_CHOLMOD_SUPPORT" withCholmod)
+    (lib.cmakeBool "BUILD_WITH_ACCELERATE_SUPPORT" stdenv.hostPlatform.isDarwin)
   ];
 
   # Fontconfig error: Cannot load default config file: No such file: (null)
   env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
 
-  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs ++ [
-    scipy
-  ];
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
 
   buildInputs = [
     boost
     jrl-cmakemodules
-  ];
+  ]
+  ++ lib.optional withCholmod suitesparse;
 
   propagatedBuildInputs = [
     eigen
     numpy
   ];
 
-  preInstallCheck = ''
-    make test
-  '';
-
   pythonImportsCheck = [ "eigenpy" ];
 
+  checkInputs = [
+    scipy
+  ];
+
+  passthru = { inherit withCholmod; };
+
   meta = {
     description = "Bindings between Numpy and Eigen using Boost.Python";
     homepage = "https://github.com/stack-of-tasks/eigenpy";
