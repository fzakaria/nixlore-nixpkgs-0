From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] libaosd: unbreak on darwin
Date: Wed, 02 Dec 2026 07:37:29 +0000
Message-ID: <596464.patch.9092e5f0b285@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/9092e5f0b285b5cdd3f89e7529d437293accbfd7
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/li/libaosd/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libaosd/package.nix b/pkgs/by-name/li/libaosd/package.nix
index 30b7fa1fcdef..2972db791c28 100644
--- a/pkgs/by-name/li/libaosd/package.nix
+++ b/pkgs/by-name/li/libaosd/package.nix
@@ -9,6 +9,7 @@
   libxcomposite,
   autoconf,
   automake,
+  fixDarwinDylibNames,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     autoconf
     automake
     pkg-config
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   buildInputs = [
     cairo
     pango
@@ -39,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./autogen.sh
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -change libaosd.dylib "$out/lib/libaosd.2.dylib" "$out/lib/libaosd-text.2.0.dylib"
+    install_name_tool -change libaosd.dylib "$out/lib/libaosd.2.dylib" \
+      -change libaosd-text.dylib "$out/lib/libaosd-text.2.dylib" "$out/bin/aosd_cat"
+  '';
+
   meta = {
     longDescription = ''
       libaosd is an advanced on screen display library.
@@ -47,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
       composited rendering via XComposite, as well as support for
       rendering Cairo and Pango layouts.
     '';
-    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/atheme-legacy/libaosd";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ unode ];
