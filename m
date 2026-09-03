From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmms: zynaddsubfx plugin missing
Date: Thu, 03 Sep 2026 13:34:17 +0000
Message-ID: <559533.patch.46dd7d64501c@nixpkgs.nixlore.dev>
In-Reply-To: <559533@nixpkgs.nixlore.dev>
References: <559533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559533/commits/46dd7d64501c3255dcdfd7db79cdab4354dc966d
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lmms: zynaddsubfx plugin missing
---
 pkgs/by-name/lm/lmms/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
index e06dd8124469..431fd5835278 100644
--- a/pkgs/by-name/lm/lmms/package.nix
+++ b/pkgs/by-name/lm/lmms/package.nix
@@ -21,6 +21,9 @@
   libsoundio,
   libsndfile,
   libvorbis,
+  libxinerama,
+  libxcursor,
+  libxft,
   lilv,
   lv2,
   perl5,
@@ -75,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qttools
     pkg-config
     qt5.wrapQtAppsHook
+  ]
+  ++ lib.optionals withZyn [
+    fltk
   ];
 
   buildInputs = [
@@ -117,9 +123,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withSoundFont [
     fluidsynth
   ]
-  ++ lib.optionals withZyn [
-    fltk
-  ]
   ++ lib.optionals (withSWH || withSID) [
     perl5
     perl5Packages.ListMoreUtils
@@ -139,6 +142,11 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withWine [
     glibc_multi
     winePackages
+  ]
+  ++ lib.optionals withZyn [
+    libxinerama
+    libxcursor
+    libxft
   ];
 
   patches = [
