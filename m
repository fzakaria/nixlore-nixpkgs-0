From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lager: enable checks
Date: Mon, 23 Feb 2026 15:23:11 +0000
Message-ID: <493363.patch.070b8d095f34@nixpkgs.nixlore.dev>
In-Reply-To: <493363@nixpkgs.nixlore.dev>
References: <493363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493363/commits/070b8d095f3404ab1bd283451dcf38f078a4d912
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lager/package.nix | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/lager/package.nix b/pkgs/by-name/la/lager/package.nix
index 93fe2eb9131d..d4444c1c0448 100644
--- a/pkgs/by-name/la/lager/package.nix
+++ b/pkgs/by-name/la/lager/package.nix
@@ -2,11 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   boost,
   cereal,
   immer,
   zug,
+  catch2,
+  qt5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ssGBQu8ba798MSTtJeCBE3WQ7AFfvSGLhZ7WBYHEgfw=";
   };
 
+  patches = lib.optionals finalAttrs.finalPackage.doCheck [
+    # https://github.com/arximboldi/lager/pull/233
+    (fetchpatch {
+      name = "Stop-using-Boost-system.patch";
+      url = "https://github.com/arximboldi/lager/commit/0eb1d3d3a6057723c5b57b3e0ee3e41924ff419a.patch";
+      hash = "sha256-peGpuyuCznCDqYo+9zk1FytLV+a6Um8fvjLmrm7Y2CI=";
+    })
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [ cmake ];
@@ -31,11 +43,16 @@ stdenv.mkDerivation (finalAttrs: {
     zug
   ];
 
+  checkInputs = [
+    catch2
+    qt5.qtdeclarative
+  ];
+
   cmakeFlags = [
     (lib.cmakeBool "lager_BUILD_DEBUGGER_EXAMPLES" false)
     (lib.cmakeBool "lager_BUILD_DOCS" false)
     (lib.cmakeBool "lager_BUILD_EXAMPLES" false)
-    (lib.cmakeBool "lager_BUILD_TESTS" false)
+    (lib.cmakeBool "lager_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   # remove BUILD file to avoid conflicts with the build directory
@@ -43,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
     rm BUILD
   '';
 
+  doCheck = true;
+
+  dontWrapQtApps = true;
+
   meta = {
     changelog = "https://github.com/arximboldi/lager/releases/tag/${finalAttrs.src.tag}";
     description = "C++ library for value-oriented design using the unidirectional data-flow architecture — Redux for C++";
