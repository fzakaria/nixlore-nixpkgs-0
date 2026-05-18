From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exfat: migrate to fuse3, set meta.hompeage explicitly
Date: Mon, 18 May 2026 22:15:51 +0000
Message-ID: <521739.patch.d1ea4b3b2f92@nixpkgs.nixlore.dev>
In-Reply-To: <521739@nixpkgs.nixlore.dev>
References: <521739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521739/commits/d1ea4b3b2f929193f52c57387f3820c9ff84f67f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exfat supports fuse3 already
https://github.com/relan/exfat/blob/v1.4.0/configure.ac#L40
---
 pkgs/by-name/ex/exfat/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ex/exfat/package.nix b/pkgs/by-name/ex/exfat/package.nix
index b940094c4b99..2ec3e9bac84f 100644
--- a/pkgs/by-name/ex/exfat/package.nix
+++ b/pkgs/by-name/ex/exfat/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  fuse,
+  fuse3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,15 +14,15 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "relan";
     repo = "exfat";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5m8fiItEOO6piR132Gxq6SHOPN1rAFTuTVE+UI0V00k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5m8fiItEOO6piR132Gxq6SHOPN1rAFTuTVE+UI0V00k=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
-  buildInputs = [ fuse ];
+  buildInputs = [ fuse3 ];
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Free exFAT file system implementation";
-    inherit (finalAttrs.src.meta) homepage;
+    homepage = "https://github.com/relan/exfat";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ dywedir ];
     platforms = lib.platforms.unix;
