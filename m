From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] proxsuite: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:27 +0000
Message-ID: <600304.patch.fb81a2472b78@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/fb81a2472b7823722d94ecb112542d4232be7d0d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxsuite/package.nix | 30 ++++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/proxsuite/package.nix b/pkgs/by-name/pr/proxsuite/package.nix
index 2d56b5042957..d42a173cd67a 100644
--- a/pkgs/by-name/pr/proxsuite/package.nix
+++ b/pkgs/by-name/pr/proxsuite/package.nix
@@ -7,6 +7,9 @@
   pythonSupport ? false,
   python3Packages,
 
+  # nativeBuildInputs
+  cmake,
+
   # buildInputs
   jrl-cmakemodules,
   llvmPackages,
@@ -23,6 +26,7 @@
   catch2_3,
   matio,
 
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "proxsuite";
@@ -36,28 +40,30 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   outputs = [
-    "doc"
     "out"
-  ];
+    "dev"
+  ]
+  ++ lib.optional withDoc "doc";
 
-  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
-    (lib.cmakeBool "BUILD_DOCUMENTATION" true)
+  cmakeFlags = [
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "BUILD_WITH_OPENMP_SUPPORT" true)
     (lib.cmakeBool "BUILD_WITH_VECTORIZATION_SUPPORT" true)
-    (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
     (lib.cmakeBool "GENERATE_PYTHON_STUBS" pythonSupport)
-  ];
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags;
 
   strictDeps = true;
 
-  nativeBuildInputs =
-    jrl-cmakemodules.docsNativeBuildInputs
-    ++ lib.optionals pythonSupport [
-      python3Packages.python
-      python3Packages.pythonImportsCheckHook
-    ];
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs
+  ++ lib.optionals pythonSupport [
+    python3Packages.python
+    python3Packages.pythonImportsCheckHook
+  ];
 
   buildInputs = [
     jrl-cmakemodules
