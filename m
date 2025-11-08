From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hxtools: wrap missing perl package for for man2html
Date: Sat, 08 Nov 2025 00:31:43 +0000
Message-ID: <459618.patch.be17ab1f6a72@nixpkgs.nixlore.dev>
In-Reply-To: <459618@nixpkgs.nixlore.dev>
References: <459618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459618/commits/be17ab1f6a72834618353f6efd1b499831cd61e0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hx/hxtools/package.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hx/hxtools/package.nix b/pkgs/by-name/hx/hxtools/package.nix
index 393ecbb93591..e5616a3db2bc 100644
--- a/pkgs/by-name/hx/hxtools/package.nix
+++ b/pkgs/by-name/hx/hxtools/package.nix
@@ -1,12 +1,14 @@
 {
   lib,
-  stdenv,
+  bash,
   fetchurl,
-  pkg-config,
-  zstd,
   libHX,
+  makeWrapper,
   perl,
-  bash,
+  perlPackages,
+  stdenv,
+  pkg-config,
+  zstd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    makeWrapper
     pkg-config
     zstd
   ];
@@ -30,6 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     libHX
   ];
 
+  postInstall = ''
+    wrapProgram $out/bin/man2html \
+      --prefix PERL5LIB : "${with perlPackages; makePerlPath [ TextCSV_XS ]}"
+  '';
+
   strictDeps = true;
 
   meta = {
