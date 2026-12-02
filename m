From: "Daste" <stefankar1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ss14-launcher: Support aarch64-darwin
Date: Wed, 02 Dec 2026 22:52:35 +0000
Message-ID: <596841.patch.affa275f4d83@nixpkgs.nixlore.dev>
In-Reply-To: <596841@nixpkgs.nixlore.dev>
References: <596841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596841/commits/affa275f4d8325cdfd496d9000b81284e0f80115
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Coca <me@coca.codes>
---
 pkgs/by-name/ss/ss14-launcher/package.nix | 24 +++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
index 4080a199ceec..10fe8a1b7a1e 100644
--- a/pkgs/by-name/ss/ss14-launcher/package.nix
+++ b/pkgs/by-name/ss/ss14-launcher/package.nix
@@ -84,9 +84,9 @@ buildDotnetModule {
   '';
 
   runtimeDeps = [
-    libGL
     freetype
     glib
+    libGL
     libx11
     libice
     libsm
@@ -94,11 +94,13 @@ buildDotnetModule {
     libxcursor
     libxext
     libxrandr
+    libxkbcommon
+    fontconfig.lib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     at-spi2-atk
     at-spi2-core
-    libxkbcommon
     wayland
-    fontconfig.lib
     dbus
   ]
   ++ lib.optional alsaSupport alsa-lib
@@ -128,6 +130,17 @@ buildDotnetModule {
     cp -r SS14.Loader/bin/${buildType}/*/*/* $out/lib/SS14.Launcher/loader/
 
     icoFileToHiColorTheme SS14.Launcher/Assets/icon.ico SS14 $out
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/Applications"
+    cp -r "PublishFiles/Space Station 14 Launcher.app" $out/Applications
+    ln -fs $out/bin/SS14.Launcher "$out/Applications/Space Station 14 Launcher.app/Contents/MacOS/SS14"
+
+    ln -s "$out/Applications/Space Station 14 Launcher.app/Contents/Resources/Space Station 14.app" "$out/Space Station 14.app"
+
+    # "$out/Space Station 14.app/Contents/MacOS/SS14" loads "../Resources/arm64/bin/SS14.Loader.dll" as the main DLL
+    mkdir -p "$out/Space Station 14.app/Contents/Resources/arm64"
+    ln -s "$out/lib/SS14.Launcher" "$out/Space Station 14.app/Contents/Resources/arm64/bin"
   '';
 
   meta = {
@@ -135,7 +148,10 @@ buildDotnetModule {
     homepage = "https://spacestation14.com";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.coca ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "SS14.Launcher";
     teams = [ lib.teams.gaming ];
   };
