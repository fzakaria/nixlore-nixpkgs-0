From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] tsid: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:33 +0000
Message-ID: <600304.patch.ed5f6bac5dc4@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/ed5f6bac5dc42f7578bd2575304b90bfea6c16aa
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsid/package.nix | 28 +++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ts/tsid/package.nix b/pkgs/by-name/ts/tsid/package.nix
index 94990693cd2c..bba1dd0be53c 100644
--- a/pkgs/by-name/ts/tsid/package.nix
+++ b/pkgs/by-name/ts/tsid/package.nix
@@ -1,14 +1,19 @@
 {
-  eiquadprog,
+  lib,
+
+  stdenv,
   fetchFromGitHub,
+
+  cmake,
+  eiquadprog,
   jrl-cmakemodules,
-  lib,
   daqp,
   llvmPackages,
   osqp-eigen,
   pinocchio,
   proxsuite,
-  stdenv,
+
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,20 +27,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-f/SecQfEmrlelVR5584KIHFwwrp5Cy2aBMKI/rxuPmc=";
   };
 
-  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+  cmakeFlags = [
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "BUILD_WITH_DAQP" true)
     (lib.cmakeBool "BUILD_WITH_OSQP" true)
     (lib.cmakeBool "BUILD_WITH_PROXQP" true)
-    (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
-  ];
+    (lib.cmakeBool "INSTALL_DOCUMENTATION" withDoc)
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags;
 
   outputs = [
     "out"
-    "doc"
-  ];
+  ]
+  ++ lib.optional withDoc "doc";
 
-  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs;
 
   buildInputs = [
     jrl-cmakemodules
