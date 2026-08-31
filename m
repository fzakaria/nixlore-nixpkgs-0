From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] musescore: 4.7.0 -> 4.7.2
Date: Mon, 31 Aug 2026 12:06:50 +0000
Message-ID: <558368.patch.1a1c2fb0a94b@nixpkgs.nixlore.dev>
In-Reply-To: <558368@nixpkgs.nixlore.dev>
References: <558368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558368/commits/1a1c2fb0a94bfa5237b9d54b6e546934c4433f58
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/musescore/MuseScore/compare/v4.7.0...v4.7.2
(cherry picked from commit 4772e10d2371b5a681a926a3792f69ba7d3c6fa6)
---
 pkgs/by-name/mu/musescore/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index a689240bf375..80d57dbef7e7 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -15,6 +15,7 @@
   flac,
   freetype,
   kdePackages,
+  lame,
   libjack2,
   libogg,
   libopus,
@@ -25,6 +26,8 @@
   mnxdom,
   portaudio,
   portmidi,
+  pugixml,
+  utf8cpp,
 
   # passthru tests
   nixosTests,
@@ -32,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "musescore";
-  version = "4.7.0";
+  version = "4.7.2";
 
   src = fetchFromGitHub {
     owner = "musescore";
     repo = "MuseScore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AEYZWkcjqB2pW+oBow2oMX1HQn4kRaTBBxhyxIbG0a4=";
+    hash = "sha256-7oA+cC5/nOEM2zpFgM13zlBIoc3AB//Ovc+dU1c1r6M=";
   };
 
   cmakeFlags = [
@@ -59,6 +62,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Implies also OPUS
     "OPUSENC"
     "FLAC"
+    "PUGIXML"
+    "LAME"
+    "UTF8CPP"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # https://github.com/musescore/MuseScore/issues/33467
@@ -108,6 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.qtnetworkauth
     kdePackages.qtscxml
     kdePackages.qtsvg
+    lame
     libjack2
     libogg
     libopus
@@ -118,6 +125,8 @@ stdenv.mkDerivation (finalAttrs: {
     mnxdom
     portaudio
     portmidi
+    pugixml
+    utf8cpp
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
