From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] slop: 7.6 -> 7.7
Date: Tue, 07 Oct 2025 17:43:58 +0000
Message-ID: <449581.patch.fdbeac218e60@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/fdbeac218e6049a7d19ae6168c46246d34527952
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/naelstrof/slop/compare/v7.6...v7.7
---
 pkgs/by-name/sl/slop/package.nix | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sl/slop/package.nix b/pkgs/by-name/sl/slop/package.nix
index 7bf6fc1f0779..da7536f4f2e0 100644
--- a/pkgs/by-name/sl/slop/package.nix
+++ b/pkgs/by-name/sl/slop/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   glew,
@@ -16,26 +15,17 @@
   libSM,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "slop";
-  version = "7.6";
+  version = "7.7";
 
   src = fetchFromGitHub {
     owner = "naelstrof";
     repo = "slop";
-    rev = "v${version}";
-    sha256 = "sha256-LdBQxw8K8WWSfm4E2QpK4GYTuYvI+FX5gLOouVFSU/U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oUvzkIGrUTLVLR9Jf//Wh7AmnaNS2JLC3vXWg+w5W6g=";
   };
 
-  patches = [
-    (fetchpatch {
-      # From Upstream PR#135: https://github.com/naelstrof/slop/pull/135
-      name = "Fix-linking-of-GLEW-library.patch";
-      url = "https://github.com/naelstrof/slop/commit/811b7e44648b9dd6c1da1554e70298cf4157e5fe.patch";
-      sha256 = "sha256-LNUrAeVZUJFNOt1csOaIid7gLBdtqRxp8AcC7f3cnIQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -53,12 +43,12 @@ stdenv.mkDerivation rec {
     libSM
   ];
 
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "Queries a selection from the user and prints to stdout";
+  meta = {
+    inherit (finalAttrs.src.meta) homepage;
+    description = "Queries for a selection from the user and prints the region to stdout";
     platforms = lib.platforms.linux;
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     mainProgram = "slop";
   };
-}
+})
