From: "Sejder" <mikkel.sejdelin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja-desktop: fix desktop integration
Date: Mon, 25 May 2026 19:14:24 +0000
Message-ID: <524158.patch.27ae83a0b4f9@nixpkgs.nixlore.dev>
In-Reply-To: <524158@nixpkgs.nixlore.dev>
References: <524158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524158/commits/27ae83a0b4f924c4e226598db75de1c89b2af589
X-GitHub-Login: Sejder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vikunja-desktop/package.nix | 35 ++++++++++++++-------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
index 6c23462109d4..803b00b09b41 100644
--- a/pkgs/by-name/vi/vikunja-desktop/package.nix
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   pnpm_10_29_2,
   pnpmConfigHook,
   nodejs,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    copyDesktopItems
     makeWrapper
     nodejs
     pnpm_10_29_2
@@ -59,6 +61,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     sed -i "s/\$${version}/${version}/g" package.json
     sed -i "s/\"version\": \".*\"/\"version\": \"${version}\"/" package.json
+    substituteInPlace main.js \
+      --replace-fail "path.join(__dirname, 'build', 'icon.png')" \
+      "path.join(__dirname, 'frontend', 'images', 'icons', 'favicon-32x32.png')"
+    substituteInPlace main.js \
+      --replace-fail $'\t// Rebuild tray menu to reflect the new accelerator\n\tif (tray) {\n\t\tsetupTray()\n\t}' \
+      $'\t// Do not recreate the tray item on Linux; Electron can leave duplicate\n\t// StatusNotifier DBus exports behind, which breaks tray activation.'
     ln -s '${vikunja.passthru.frontend}' frontend
     pnpm run pack -c.electronDist="${electron.dist}" -c.electronVersion="${electron.version}"
 
@@ -96,18 +104,21 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   # The desktop item properties should be kept in sync with data from upstream:
-  desktopItem = makeDesktopItem {
-    name = "vikunja-desktop";
-    exec = executableName;
-    icon = "vikunja";
-    desktopName = "Vikunja Desktop";
-    genericName = "To-Do list app";
-    comment = finalAttrs.meta.description;
-    categories = [
-      "ProjectManagement"
-      "Office"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "vikunja-desktop";
+      exec = "${executableName} %u";
+      icon = executableName;
+      desktopName = "Vikunja Desktop";
+      genericName = "To-Do list app";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "ProjectManagement"
+        "Office"
+      ];
+      mimeTypes = [ "x-scheme-handler/vikunja-desktop" ];
+    })
+  ];
 
   meta = {
     description = "Desktop App of the Vikunja to-do list app";
