From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lincity: fix darwin
Date: Thu, 16 Oct 2025 20:12:14 +0000
Message-ID: <452710.patch.53bae333c58e@nixpkgs.nixlore.dev>
In-Reply-To: <452710@nixpkgs.nixlore.dev>
References: <452710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452710/commits/53bae333c58ef66b895b43f2efb0d2bcee3777d3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lincity/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index d24b615013c9..571a59053726 100644
--- a/pkgs/by-name/li/lincity/package.nix
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  gettext,
   libX11,
   libXext,
   xorgproto,
@@ -21,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-e0y9Ef/Uy+15oKrbJfKxw04lqCARgvuyWc4vRQ/lAV0=";
   };
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ gettext ];
+
   buildInputs = [
     libICE
     libpng12
@@ -66,6 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     sed -e 's@\[MPS_INFO_CHARS\]@[MPS_INFO_CHARS+8]@' -i mps.c -i mps.h
+
+    ${lib.optionalString stdenv.hostPlatform.isDarwin ''
+      sed -i '/\#include \"malloc.h\"/d' readpng.c
+    ''}
   '';
 
   meta = {
@@ -74,7 +81,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     homepage = "https://sourceforge.net/projects/lincity";
     maintainers = with lib.maintainers; [ iedame ];
-    # ../lcintl.h:14:10: fatal error: 'libintl.h' file not found
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
