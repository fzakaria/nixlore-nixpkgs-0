From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pianobooster: refactor meta section and switch to finalAttrs
Date: Thu, 24 Jul 2025 13:53:50 +0000
Message-ID: <428058.patch.2e5d7a15f9a6@nixpkgs.nixlore.dev>
In-Reply-To: <428058@nixpkgs.nixlore.dev>
References: <428058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428058/commits/2e5d7a15f9a60cd192c3db5bd2425c17320102a7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pianobooster/package.nix | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pi/pianobooster/package.nix b/pkgs/by-name/pi/pianobooster/package.nix
index 3ec19cf487dc..69336826e737 100644
--- a/pkgs/by-name/pi/pianobooster/package.nix
+++ b/pkgs/by-name/pi/pianobooster/package.nix
@@ -4,27 +4,25 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  qttools,
   alsa-lib,
   ftgl,
   libGLU,
-  qtbase,
   rtmidi,
   libjack2,
   fluidsynth,
   soundfont-fluid,
   unzip,
-  wrapQtAppsHook,
+  libsForQt5,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pianobooster";
   version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "pianobooster";
     repo = "PianoBooster";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1WOlAm/HXSL6QK0Kd1mnFEZxxpMseTG+6WzgMNWt+RA=";
   };
 
@@ -37,15 +35,17 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
+  ]
+  ++ (with libsForQt5; [
     qttools
     wrapQtAppsHook
-  ];
+  ]);
 
   buildInputs = [
     alsa-lib
     ftgl
     libGLU
-    qtbase
+    libsForQt5.qtbase
     rtmidi
     libjack2
     fluidsynth
@@ -62,12 +62,12 @@ stdenv.mkDerivation rec {
     )
   '';
 
-  meta = with lib; {
+  meta = {
     description = "MIDI file player that teaches you how to play the piano";
     mainProgram = "pianobooster";
     homepage = "https://github.com/pianobooster/PianoBooster";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ orivej ];
   };
-}
+})
