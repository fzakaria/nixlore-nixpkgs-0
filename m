From: "Henry Senanian" <henry@sinabi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-ozone: add udev to lib path
Date: Fri, 03 Apr 2026 20:38:10 +0000
Message-ID: <506394.patch.17d0dd8a78aa@nixpkgs.nixlore.dev>
In-Reply-To: <506394@nixpkgs.nixlore.dev>
References: <506394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506394/commits/17d0dd8a78aa956bdd7eb58067c247697dbfc8c5
X-GitHub-Login: henryDNth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/segger-ozone/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index 915985444cbe..42b39d5225ba 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -14,6 +14,8 @@
   libxrandr,
   libxrender,
   makeDesktopItem,
+  makeWrapper,
+  udev,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoPatchelfHook
     copyDesktopItems
+    makeWrapper
   ];
 
   buildInputs = [
@@ -43,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxrender
     (lib.getLib stdenv.cc.cc)
+    udev
   ];
 
   desktopItems = [
@@ -72,7 +76,13 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/libexec $out/bin
     cp --recursive . $out/libexec/segger-ozone
-    ln -s $out/libexec/segger-ozone/Ozone $out/bin/Ozone
+    # Enables package in non-nixos platforms
+    makeWrapper $out/libexec/segger-ozone/Ozone $out/bin/Ozone \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          udev
+        ]
+      }"
     install -D --mode=0644 Ozone.png $out/share/icons/hicolor/256x256/apps/Ozone.png
 
     runHook postInstall
