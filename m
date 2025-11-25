From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/24] added necessary packages and links
Date: Tue, 25 Nov 2025 18:48:52 +0000
Message-ID: <465019.patch.3bb2b6a7b995@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/3bb2b6a7b9957fe468b08ca908698c71b306a250
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 30 +++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 7d4ba17e10a1..975cfb2f7c40 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -6,11 +6,16 @@
   fetchurl,
   copyDesktopItems,
   makeDesktopItem,
-  mpv-unwrapped,
+  makeBinaryWrapper,
+  mpv,
   sqlite,
   alsa-lib,
   libepoxy,
   libpulseaudio,
+  libGL,
+  libx11,
+  libgbm,
+  libdrm,
 }:
 let
   # MDK SDK required by fvp plugin
@@ -40,14 +45,19 @@ flutter335.buildFlutterApplication {
 
   nativeBuildInputs = [
     copyDesktopItems
+    makeBinaryWrapper # Required for wrapProgram
   ];
 
   buildInputs = [
-    mpv-unwrapped
+    mpv
     sqlite
     alsa-lib
     libepoxy
     libpulseaudio
+    libGL
+    libx11
+    libgbm
+    libdrm
   ];
 
   # Git dependencies from pubspec.lock.json
@@ -150,6 +160,22 @@ flutter335.buildFlutterApplication {
       $out/share/icons/hicolor/scalable/apps/fladder.svg
   '';
 
+  # Wrap the executable to find libraries loaded at runtime (dlopen)
+  postFixup = ''
+    wrapProgram $out/bin/Fladder \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
+        libpulseaudio
+        libepoxy
+        alsa-lib
+        mpv
+        sqlite
+        libGL
+        libx11
+        libgbm
+        libdrm
+      ]}
+  '';
+
   desktopItems = [
     (makeDesktopItem {
       name = "fladder";
