From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teapot: update src
Date: Thu, 18 Dec 2025 08:38:40 +0000
Message-ID: <471926.patch.05b607302f41@nixpkgs.nixlore.dev>
In-Reply-To: <471926@nixpkgs.nixlore.dev>
References: <471926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471926/commits/05b607302f4194f2bcb3b9d4b9507787f2df7cfb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: https://repology.org/project/teapot/information
Reference: https://github.com/NixOS/nixpkgs/issues/471645
(cherry picked from commit 173e1b6a1111d3359ef3feb20d1371d3c80cda5d)
---
 pkgs/by-name/te/teapot/package.nix | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/te/teapot/package.nix b/pkgs/by-name/te/teapot/package.nix
index 7bfa9a9f6f8e..89fdd6b4b214 100644
--- a/pkgs/by-name/te/teapot/package.nix
+++ b/pkgs/by-name/te/teapot/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchzip,
   cmake,
   libtirpc,
   ncurses,
@@ -11,17 +11,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "teapot";
   version = "2.3.0";
 
-  src = fetchFromGitHub {
-    owner = "museoa";
-    repo = "teapot";
-    tag = finalAttrs.version;
-    hash = "sha256-38XFjRzOGasr030f+mRYT+ptlabpnVJfa+1s7ZAjS+k=";
+  src = fetchzip {
+    url = "https://www.syntax-k.de/projekte/teapot/teapot-${finalAttrs.version}.tar.gz";
+    hash = "sha256-wzAwZwOMeTsuR5LhfjspGdejT6X1V8YJ8B7v9pcbxaY=";
   };
 
-  prePatch = ''
-    cd src
-  '';
-
   patches = [
     # include a local file in order to make cc happy
     ./001-fix-warning.patch
@@ -42,10 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString [ "-I${libtirpc.dev}/include/tirpc" ];
   NIX_LDFLAGS = [ "-ltirpc" ];
 
-  cmakeConfigureFlags = [
-    "-DENABLE_HELP=OFF"
-  ];
-
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
@@ -78,8 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "teapot";
-    homepage = "https://github.com/museoa/teapot";
-    changelog = "https://github.com/museoa/teapot/releases/tag/${finalAttrs.version}";
+    homepage = "https://www.syntax-k.de/projekte/teapot/";
+    changelog = "https://www.syntax-k.de/projekte/teapot/";
   };
 })
 # TODO: patch/fix FLTK building
