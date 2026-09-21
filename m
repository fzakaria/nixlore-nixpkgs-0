From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/44] stretchly: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:30 +0000
Message-ID: <565437.patch.775e424cab2c@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/775e424cab2c6ac6713f4310ec8f57cc5c0f0d00
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stretchly/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/st/stretchly/package.nix b/pkgs/by-name/st/stretchly/package.nix
index f30de9d30191..e77c6a94b128 100644
--- a/pkgs/by-name/st/stretchly/package.nix
+++ b/pkgs/by-name/st/stretchly/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   electron,
   makeDesktopItem,
+  copyDesktopItems,
   nix-update-script,
 }:
 
@@ -22,7 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tO0cNKopG/recQus7KDUTyGpApvR5/tpmF5C4V14DnI=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -30,23 +34,22 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin $out/share/stretchly/
     mv resources/app.asar* $out/share/stretchly/
 
-    mkdir -p $out/share/applications
-    ln -s ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
-
     makeWrapper ${electron}/bin/electron $out/bin/stretchly \
       --add-flags $out/share/stretchly/app.asar
 
     runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "stretchly";
-    exec = "stretchly";
-    icon = finalAttrs.icon;
-    desktopName = "Stretchly";
-    genericName = "Stretchly";
-    categories = [ "Utility" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "stretchly";
+      exec = "stretchly";
+      icon = finalAttrs.icon;
+      desktopName = "Stretchly";
+      genericName = "Stretchly";
+      categories = [ "Utility" ];
+    })
+  ];
 
   passthru = {
     updateScript = nix-update-script { };
