From: "WoutFontaine" <WoutFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fluxer-bin: install desktop entry and icon
Date: Sun, 15 Feb 2026 02:53:19 +0000
Message-ID: <490554.patch.5453fd164695@nixpkgs.nixlore.dev>
In-Reply-To: <490554@nixpkgs.nixlore.dev>
References: <490554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490554/commits/5453fd1646959e7a1e8f4d5437dee5523946550b
X-GitHub-Login: WoutFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  2 +-
 pkgs/by-name/fl/fluxer-bin/package.nix | 32 ++++++++++++++++++++++----
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 57e30905130a..6a7eb0e8d915 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28792,7 +28792,7 @@
   WoutFontaine = {
     name = "Wout Fontaine";
     github = "WoutFontaine";
-    githubId = 123456;
+    githubId = 231103959;
   };
   WoutSwinkels = {
     name = "Wout Swinkels";
diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
index 23c4b4909df3..0c290da2c1bc 100644
--- a/pkgs/by-name/fl/fluxer-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchurl,
   appimageTools,
+  makeDesktopItem,
 }:
 
 let
@@ -12,17 +13,40 @@ let
     url = "https://api.fluxer.app/dl/desktop/stable/linux/x64/fluxer-stable-${version}-x86_64.AppImage";
     hash = "sha256-GdoBK+Z/d2quEIY8INM4IQy5tzzIBBM+3CgJXQn0qAw=";
   };
+
+  appimageContents = appimageTools.extractType2 {
+    inherit pname version src;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "fluxer";
+    desktopName = "Fluxer";
+    comment = "Fluxer desktop client";
+    exec = "fluxer-bin %U";
+    icon = "fluxer";
+    terminal = false;
+    categories = [ "InstantMessaging" ];
+  };
 in
 
 appimageTools.wrapType2 {
   inherit pname version src;
 
-  meta = with lib; {
+  extraInstallCommands = ''
+    install -Dm444 ${desktopItem}/share/applications/*.desktop \
+      $out/share/applications/fluxer.desktop
+
+    install -Dm444 \
+      ${appimageContents}/usr/share/icons/hicolor/256x256/apps/fluxer.png \
+      $out/share/icons/hicolor/256x256/apps/fluxer.png
+  '';
+
+  meta = {
     description = "Fluxer desktop client";
     homepage = "https://fluxer.app";
-    license = licenses.agpl3Only;
-    platforms = platforms.linux;
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
     mainProgram = "fluxer-bin";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ WoutFontaine ];
   };
 }
