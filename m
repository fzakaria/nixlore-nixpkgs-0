From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix more icon by moving to valid path
Date: Thu, 16 Apr 2026 07:50:19 +0000
Message-ID: <510521.patch.ee7da28cd1f5@nixpkgs.nixlore.dev>
In-Reply-To: <510521@nixpkgs.nixlore.dev>
References: <510521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510521/commits/ee7da28cd1f5c8b2b4ac25481dbb093a850da324
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shipwright/package.nix        | 2 +-
 pkgs/by-name/so/solidtime-desktop/package.nix | 4 ++--
 pkgs/by-name/te/termius/package.nix           | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shipwright/package.nix b/pkgs/by-name/sh/shipwright/package.nix
index 36c9fcb39460..354e05f6beae 100644
--- a/pkgs/by-name/sh/shipwright/package.nix
+++ b/pkgs/by-name/sh/shipwright/package.nix
@@ -239,7 +239,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString stdenv.hostPlatform.isLinux ''
       mkdir -p $out/bin
       ln -s $out/lib/soh.elf $out/bin/soh
-      install -Dm644 ../soh/macosx/sohIcon.png $out/share/icons/hicolor/1024x1024/apps/soh.png
+      install -Dm644 ../soh/macosx/sohIcon.png $out/share/icons/soh.png
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       # Recreate the macOS bundle (without using cpack)
diff --git a/pkgs/by-name/so/solidtime-desktop/package.nix b/pkgs/by-name/so/solidtime-desktop/package.nix
index 5871d7ad6373..60a9964b93c2 100644
--- a/pkgs/by-name/so/solidtime-desktop/package.nix
+++ b/pkgs/by-name/so/solidtime-desktop/package.nix
@@ -34,8 +34,8 @@ buildNpmPackage (finalAttrs: {
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
 
   postInstall = ''
-    mkdir -p $out/share/icons/hicolor/1024x1024
-    cp -a build/icon.png $out/share/icons/hicolor/1024x1024/solidtime-desktop.png
+    mkdir -p $out/share/icons
+    cp -a build/icon.png $out/share/icons/solidtime-desktop.png
     cp -a . $out/share/solidtime-desktop
 
     makeWrapper ${lib.getExe electron} $out/bin/solidtime-desktop \
diff --git a/pkgs/by-name/te/termius/package.nix b/pkgs/by-name/te/termius/package.nix
index 185ef5e7660c..55030e84351a 100644
--- a/pkgs/by-name/te/termius/package.nix
+++ b/pkgs/by-name/te/termius/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/share/applications
     cp "${desktopItem}/share/applications/"* "$out/share/applications"
-    install -Dm644 meta/gui/icon.png $out/share/icons/hicolor/1024x1024/termius-app.png
+    install -Dm644 meta/gui/icon.png $out/share/icons/termius-app.png
 
     runHook postInstall
   '';
