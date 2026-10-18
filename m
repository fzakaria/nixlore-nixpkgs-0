From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cdecl: use autoreconfHook
Date: Sun, 18 Oct 2026 05:51:44 +0000
Message-ID: <575496.patch.29c8a95657bf@nixpkgs.nixlore.dev>
In-Reply-To: <575496@nixpkgs.nixlore.dev>
References: <575496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575496/commits/29c8a95657bf6724b5d0c2110c6e57a9bb3315cd
X-GitHub-Login: zirancumin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdecl/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
index 6b81f241b636..0ea3650205cb 100644
--- a/pkgs/by-name/cd/cdecl/package.nix
+++ b/pkgs/by-name/cd/cdecl/package.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoconf,
-  automake,
+  autoreconfHook,
   bison,
   flex,
   readline,
@@ -21,7 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
-  preConfigure = "./bootstrap";
 
   # Manually generate lexer.c to avoid triggering the broken ylwrap logic
   preBuild = ''
@@ -29,8 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    autoconf
-    automake
+    autoreconfHook
     bison
     flex
   ];
