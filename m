From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmms: 1.2.2-unstable-2026-04-21 -> 1.3.0-alpha.2
Date: Tue, 24 Nov 2026 15:51:02 +0000
Message-ID: <592628.patch.5733c79d5809@nixpkgs.nixlore.dev>
In-Reply-To: <592628@nixpkgs.nixlore.dev>
References: <592628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592628/commits/5733c79d5809c47cd18528d2764f66d28b04b137
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/LMMS/lmms/releases/tag/v1.3.0-alpha.2
Assisted-by: Pi (OpenAI gpt-6.2-sol)
---
 pkgs/by-name/lm/lmms/package.nix | 36 +++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
index 431fd5835278..3620d3f5ba5a 100644
--- a/pkgs/by-name/lm/lmms/package.nix
+++ b/pkgs/by-name/lm/lmms/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   replaceVars,
-  unstableGitUpdater,
+  nix-update-script,
   cmake,
   pkg-config,
   alsa-lib,
@@ -26,14 +26,17 @@
   libxft,
   lilv,
   lv2,
-  perl5,
-  perl5Packages,
+  perl,
   portaudio,
   qt5,
   sndio,
   SDL2,
+  serd,
+  sord,
+  sratom,
   suil,
   wineWow64Packages,
+  zix,
   withALSA ? true,
   withPulseAudio ? true,
   withSoundio ? false,
@@ -60,13 +63,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lmms";
-  version = "1.2.2-unstable-2026-04-21";
+  version = "1.3.0-alpha.2";
 
   src = fetchFromGitHub {
     owner = "LMMS";
     repo = "lmms";
-    rev = "fc3dfda961a7923326d2b0d5747e5d8fd941af98";
-    hash = "sha256-q8w1CgM2QnkCIOUJlv8r+2zMKl+brbNKoAkhDJEhaN0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oCZGvyXtW4gA9MZ10eDeATri8rDP98ZFOBVIVj4kD/Y=";
     fetchSubmodules = true;
   };
 
@@ -81,6 +84,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withZyn [
     fltk
+  ]
+  ++ lib.optionals (withSWH || withSID) [
+    (perl.withPackages (ps: [
+      ps.ListMoreUtils
+      ps.XMLParser
+    ]))
   ];
 
   buildInputs = [
@@ -123,18 +132,18 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withSoundFont [
     fluidsynth
   ]
-  ++ lib.optionals (withSWH || withSID) [
-    perl5
-    perl5Packages.ListMoreUtils
-    perl5Packages.XMLParser
-  ]
   ++ lib.optionals withGIG [
     libgig
   ]
   ++ lib.optionals withLV2 [
     lilv
     lv2
+    # LMMS's FindLilv.cmake discovers these libraries individually.
+    serd
+    sord
+    sratom
     suil
+    zix
   ]
   ++ lib.optionals withCarla [
     carla
@@ -182,12 +191,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WANT_CARLA" withCarla)
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=unstable" ];
+  };
 
   meta = {
     description = "DAW similar to FL Studio (music production software)";
     mainProgram = "lmms";
     homepage = "https://lmms.io";
+    changelog = "https://github.com/LMMS/lmms/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
