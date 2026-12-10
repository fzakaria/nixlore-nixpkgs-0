From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] example-robot-data: dont build doc in cross
Date: Thu, 10 Dec 2026 11:41:30 +0000
Message-ID: <600304.patch.909419dd78a0@nixpkgs.nixlore.dev>
In-Reply-To: <600304@nixpkgs.nixlore.dev>
References: <600304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600304/commits/909419dd78a09fd8e34f4e2ecd17e3fdcd54fcaf
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ex/example-robot-data/package.nix | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ex/example-robot-data/package.nix b/pkgs/by-name/ex/example-robot-data/package.nix
index 85fab58e6132..163a58a62ac1 100644
--- a/pkgs/by-name/ex/example-robot-data/package.nix
+++ b/pkgs/by-name/ex/example-robot-data/package.nix
@@ -1,8 +1,13 @@
 {
-  fetchFromGitHub,
   lib,
-  jrl-cmakemodules,
+
+  fetchFromGitHub,
   stdenv,
+
+  cmake,
+  jrl-cmakemodules,
+
+  withDoc ? stdenv.hostPlatform == stdenv.buildPlatform,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,18 +23,24 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
-    "doc"
-  ];
+  ]
+  ++ lib.optional withDoc "doc";
 
   strictDeps = true;
 
-  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsNativeBuildInputs;
 
   buildInputs = [
     jrl-cmakemodules
   ];
 
-  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [ (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false) ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" false)
+  ]
+  ++ lib.optionals withDoc jrl-cmakemodules.docsCmakeFlags;
 
   doCheck = true;
 
