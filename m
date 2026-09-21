From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/44] ganttproject-bin: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:26 +0000
Message-ID: <565437.patch.bb2d04e20663@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/bb2d04e20663e1972fd5f2fe379ae241b5008453
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/ganttproject-bin/package.nix | 34 ++++++++++++--------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ga/ganttproject-bin/package.nix b/pkgs/by-name/ga/ganttproject-bin/package.nix
index 1dff9cf909b4..2678fe84884c 100644
--- a/pkgs/by-name/ga/ganttproject-bin/package.nix
+++ b/pkgs/by-name/ga/ganttproject-bin/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
   openjdk17,
 }:
@@ -21,28 +22,33 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-tiEq/xdC0gXiUInLS9xGR/vI/BpdSA+mSf5yukuejc4=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
   buildInputs = [ jre ];
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ganttproject";
+      exec = "ganttproject";
+      icon = "ganttproject";
+      desktopName = "GanttProject";
+      genericName = "Shedule and manage projects";
+      comment = finalAttrs.meta.description;
+      categories = [ "Office" ];
+    })
+  ];
+
   installPhase =
     let
-
-      desktopItem = makeDesktopItem {
-        name = "ganttproject";
-        exec = "ganttproject";
-        icon = "ganttproject";
-        desktopName = "GanttProject";
-        genericName = "Shedule and manage projects";
-        comment = finalAttrs.meta.description;
-        categories = [ "Office" ];
-      };
-
       javaOptions = [
         "-Dawt.useSystemAAFontSettings=gasp"
       ];
-
     in
     ''
+      runHook preInstall
+
       mkdir -pv "$out/share/ganttproject"
       cp -rv *  "$out/share/ganttproject"
 
@@ -53,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       mv -v "$out/share/ganttproject/ganttproject" "$out/bin"
 
-      cp -rv "${desktopItem}/share/applications" "$out/share"
+      runHook postInstall
     '';
 
   meta = {
