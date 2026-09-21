From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/44] tensor: use copyDesktopItems for desktop entry installation, use relative exec path
Date: Mon, 21 Sep 2026 07:20:33 +0000
Message-ID: <565437.patch.584b732bd75d@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/584b732bd75d8ddee15c42f3ab172bda80a61ba4
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tensor/package.nix | 35 +++++++++++++++---------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/te/tensor/package.nix b/pkgs/by-name/te/tensor/package.nix
index 3ffba6c2dce0..975bf700db1a 100644
--- a/pkgs/by-name/te/tensor/package.nix
+++ b/pkgs/by-name/te/tensor/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libsForQt5,
   makeDesktopItem,
+  copyDesktopItems,
 }:
 
 # we now have libqmatrixclient so a future version of tensor that supports it
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     libsForQt5.qmake
     libsForQt5.wrapQtAppsHook
+    copyDesktopItems
   ];
 
   buildInputs = [
@@ -31,19 +33,21 @@ stdenv.mkDerivation (finalAttrs: {
     libsForQt5.qtquickcontrols
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "tensor";
-    exec = "@bin@";
-    icon = "tensor.png";
-    comment = finalAttrs.meta.description;
-    desktopName = "Tensor Matrix Client";
-    genericName = finalAttrs.meta.description;
-    categories = [
-      "Chat"
-      "Utility"
-    ];
-    mimeTypes = [ "application/x-chat" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "tensor";
+      exec = "tensor";
+      icon = "tensor.png";
+      comment = finalAttrs.meta.description;
+      desktopName = "Tensor Matrix Client";
+      genericName = finalAttrs.meta.description;
+      categories = [
+        "Chat"
+        "Utility"
+      ];
+      mimeTypes = [ "application/x-chat" ];
+    })
+  ];
 
   installPhase =
     if stdenv.hostPlatform.isDarwin then
@@ -62,11 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
         install -Dm755 tensor $out/bin/tensor
         install -Dm644 client/logo.png \
                        $out/share/icons/hicolor/512x512/apps/tensor.png
-        install -Dm644 ${finalAttrs.desktopItem}/share/applications/tensor.desktop \
-                       $out/share/applications/tensor.desktop
-
-        substituteInPlace $out/share/applications/tensor.desktop \
-          --subst-var-by bin $out/bin/tensor
 
         runHook postInstall
       '';
