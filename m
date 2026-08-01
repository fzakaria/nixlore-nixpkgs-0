From: "Duncan Dean" <git@dunxen.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librevna: fix missing launcher and taskbar icons
Date: Sat, 01 Aug 2026 13:20:26 +0000
Message-ID: <548088.patch.a4794fc468c0@nixpkgs.nixlore.dev>
In-Reply-To: <548088@nixpkgs.nixlore.dev>
References: <548088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548088/commits/a4794fc468c0aefb0caf1fa1df1a5fdae08a55c5
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librevna/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
index ff4074a56285..f63b3903ac2e 100644
--- a/pkgs/by-name/li/librevna/package.nix
+++ b/pkgs/by-name/li/librevna/package.nix
@@ -26,7 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace resources/librevna.desktop \
-      --replace-fail Exec=/opt/LibreVNA-GUI Exec=$out/bin/LibreVNA-GUI
+      --replace-fail Exec=/opt/LibreVNA-GUI Exec=$out/bin/LibreVNA-GUI \
+      --replace-fail Icon=librevna.png Icon=librevna
+
+    substituteInPlace main.cpp \
+      --replace-fail 'QCoreApplication::setApplicationName("LibreVNA-GUI");' \
+        'QCoreApplication::setApplicationName("LibreVNA-GUI"); QGuiApplication::setDesktopFileName("librevna");'
   '';
 
   nativeBuildInputs = [
@@ -64,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
         install -Dm755 LibreVNA-GUI -t $out/bin
         install -Dm644 ../51-vna.rules -t $out/etc/udev/rules.d
         install -Dm644 resources/librevna.desktop -t $out/share/applications
+        install -Dm644 resources/librevna.png $out/share/icons/hicolor/256x256/apps/librevna.png
         install -Dm644 resources/librevna.png -t $out/share/pixmaps
 
         runHook postInstall
