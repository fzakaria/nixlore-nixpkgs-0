From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tensor: migrate to finalAttrs pattern
Date: Sat, 04 Apr 2026 13:45:26 +0000
Message-ID: <506627.patch.58f95d290314@nixpkgs.nixlore.dev>
In-Reply-To: <506627@nixpkgs.nixlore.dev>
References: <506627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506627/commits/58f95d290314d75fdf5b468b66393d9df3ada3f9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tensor/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/tensor/package.nix b/pkgs/by-name/te/tensor/package.nix
index 4d5fbaead3b9..58554d914b34 100644
--- a/pkgs/by-name/te/tensor/package.nix
+++ b/pkgs/by-name/te/tensor/package.nix
@@ -9,7 +9,7 @@
 # we now have libqmatrixclient so a future version of tensor that supports it
 # should use that
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tensor";
   version = "unstable-2017-02-21";
 
@@ -35,9 +35,9 @@ stdenv.mkDerivation rec {
     name = "tensor";
     exec = "@bin@";
     icon = "tensor.png";
-    comment = meta.description;
+    comment = finalAttrs.meta.description;
     desktopName = "Tensor Matrix Client";
-    genericName = meta.description;
+    genericName = finalAttrs.meta.description;
     categories = [
       "Chat"
       "Utility"
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
         install -Dm755 tensor $out/bin/tensor
         install -Dm644 client/logo.png \
                        $out/share/icons/hicolor/512x512/apps/tensor.png
-        install -Dm644 ${desktopItem}/share/applications/tensor.desktop \
+        install -Dm644 ${finalAttrs.desktopItem}/share/applications/tensor.desktop \
                        $out/share/applications/tensor.desktop
 
         substituteInPlace $out/share/applications/tensor.desktop \
@@ -79,4 +79,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ peterhoeg ];
     platforms = libsForQt5.qtbase.meta.platforms;
   };
-}
+})
