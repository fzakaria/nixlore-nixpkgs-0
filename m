From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryninja-free: switch to libxml2_13 that has patches for 5 CVEs
Date: Sun, 17 Aug 2025 11:54:31 +0000
Message-ID: <434465.patch.b11ca990121a@nixpkgs.nixlore.dev>
In-Reply-To: <434465@nixpkgs.nixlore.dev>
References: <434465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434465/commits/b11ca990121ac2f867ea77ccd56a7ed421c98577
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binaryninja-free/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index 2dc8abf92679..81e13b008c4e 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -16,7 +16,7 @@
   xcbutilkeysyms,
   xcbutilrenderutil,
   xcbutilwm,
-  libxml2,
+  libxml2_13,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "binaryninja-free";
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libGLU
     libxkbcommon
+    libxml2_13
     stdenv.cc.cc.lib
     wayland
     xcbutilimage
@@ -67,12 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutilwm
   ];
 
-  preFixup = ''
-    # Fix libxml2 breakage. See https://github.com/NixOS/nixpkgs/pull/396195#issuecomment-2881757108
-    mkdir -p "$out/lib"
-    ln -s "${lib.getLib libxml2}/lib/libxml2.so" "$out/lib/libxml2.so.2"
-  '';
-
   installPhase = ''
     runHook preInstall
     mkdir -p $out/
