From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] coal: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:28 +0000
Message-ID: <600304.patch.53b5a63d9012@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/53b5a63d901203a7f7f5da625b532a74d59f8258
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coal/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/coal/package.nix b/pkgs/by-name/co/coal/package.nix
index 98d764680a91..9fa90d0c11e8 100644
--- a/pkgs/by-name/co/coal/package.nix
+++ b/pkgs/by-name/co/coal/package.nix
@@ -3,12 +3,15 @@
   stdenv,
   fetchFromGitHub,
   boost,
+  cmake,
   eigen,
   jrl-cmakemodules,
   assimp,
   octomap,
   qhull,
   zlib,
+
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,7 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs;
 
   buildInputs = [
     jrl-cmakemodules
@@ -39,20 +45,22 @@ stdenv.mkDerivation (finalAttrs: {
     eigen
   ];
 
-  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+  cmakeFlags = [
     (lib.cmakeBool "COAL_BACKWARD_COMPATIBILITY_WITH_HPP_FCL" true)
     (lib.cmakeBool "COAL_HAS_QHULL" true)
-    (lib.cmakeBool "INSTALL_DOCUMENTATION" true)
+    (lib.cmakeBool "INSTALL_DOCUMENTATION" withDoc)
     (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
-  ];
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags;
 
   doCheck = true;
 
   outputs = [
     "dev"
     "out"
-    "doc"
-  ];
+  ]
+  ++ lib.optional withDoc "doc";
+
   postFixup = ''
     moveToOutput share/ament_index "$dev"
     moveToOutput share/coal "$dev"
