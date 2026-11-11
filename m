From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] burpsuite: modernize desktopItem handling
Date: Wed, 11 Nov 2026 18:20:40 +0000
Message-ID: <586838.patch.2eca594568fa@nixpkgs.nixlore.dev>
In-Reply-To: <586838@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838/commits/2eca594568fa33323525641bd825f362c5b7489c
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 29 +++++++++++++++------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 5bee3b809fc6..85af2d507178 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   jre,
+  copyDesktopItems,
   makeBinaryWrapper,
   makeDesktopItem,
   unzip,
@@ -45,6 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   nativeBuildInputs = [
+    copyDesktopItems
     makeBinaryWrapper
     unzip
     zip
@@ -115,21 +117,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   postInstall = ''
     mkdir -p "$out/share/icons/hicolor/64x64/apps"
     unzip -p ${finalAttrs.src} resources/Media/icon64${iconName}.png > "$out/share/icons/hicolor/64x64/apps/burpsuite.png"
-    cp -r ${finalAttrs.desktopItem}/share/applications $out/share
   '';
 
-  desktopItem = makeDesktopItem {
-    name = finalAttrs.pname;
-    exec = finalAttrs.pname;
-    icon = finalAttrs.pname;
-    desktopName = "Burp Suite Desktop";
-    comment = finalAttrs.meta.description;
-    categories = [
-      "Development"
-      "Security"
-      "System"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      exec = "burpsuite";
+      icon = "burpsuite";
+      desktopName = "Burp Suite Desktop";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Development"
+        "Security"
+        "System"
+      ];
+    })
+  ];
 
   passthru.updateScript = ./update.sh;
 
