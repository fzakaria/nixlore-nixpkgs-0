From: "kivuno" <kivuno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] youtube-music: sort
Date: Fri, 22 Aug 2025 13:09:05 +0000
Message-ID: <435879.patch.e55053a5851a@nixpkgs.nixlore.dev>
In-Reply-To: <435879@nixpkgs.nixlore.dev>
References: <435879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435879/commits/e55053a5851af00b90819bc67915c212dc7cf0e2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/youtube-music/default.nix           | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/audio/youtube-music/default.nix b/pkgs/applications/audio/youtube-music/default.nix
index bb1099f554ee..2db52d565c68 100644
--- a/pkgs/applications/audio/youtube-music/default.nix
+++ b/pkgs/applications/audio/youtube-music/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   makeWrapper,
   electron,
   python3,
-  stdenv,
   copyDesktopItems,
   nodejs,
   pnpm,
@@ -22,6 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-+PCDA7lHaUQw9DhODRsEScyJC+9v8UPiZ1W8w2h/Ljg=";
   };
 
+  patches = [
+    # MPRIS's DesktopEntry property needs to match the desktop entry basename
+    ./fix-mpris-desktop-entry.patch
+  ];
+
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 2;
@@ -36,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ copyDesktopItems ];
 
-  ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
 
   postBuild =
     lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -51,6 +56,17 @@ stdenv.mkDerivation (finalAttrs: {
         -c.electronVersion=${electron.version}
     '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "com.github.th_ch.youtube_music";
+      exec = "youtube-music %u";
+      icon = "youtube-music";
+      desktopName = "YouTube Music";
+      startupWMClass = "com.github.th_ch.youtube_music";
+      categories = [ "AudioVideo" ];
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 
@@ -84,22 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
       --inherit-argv0
   '';
 
-  patches = [
-    # MPRIS's DesktopEntry property needs to match the desktop entry basename
-    ./fix-mpris-desktop-entry.patch
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "com.github.th_ch.youtube_music";
-      exec = "youtube-music %u";
-      icon = "youtube-music";
-      desktopName = "YouTube Music";
-      startupWMClass = "com.github.th_ch.youtube_music";
-      categories = [ "AudioVideo" ];
-    })
-  ];
-
   meta = {
     description = "Electron wrapper around YouTube Music";
     homepage = "https://th-ch.github.io/youtube-music/";
