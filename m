From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shotcut: deduplicate opencv
Date: Sun, 02 Aug 2026 21:35:33 +0000
Message-ID: <548583.patch.c4ecf0e51d94@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583/commits/c4ecf0e51d942dcaef6ce0a5dcd8aa7054ba49f0
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index 1f09338bae25..572c4766cff9 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -5,6 +5,7 @@
   replaceVars,
   SDL2,
   frei0r,
+  opencv4,
   ladspaPlugins,
   gettext,
   jack1,
@@ -38,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    frei0r
+    (frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; })
     ladspaPlugins
     gettext
     qt6Packages.mlt
@@ -67,7 +68,9 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
 
   qtWrapperArgs = [
-    "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
+    "--set FREI0R_PATH ${
+      (frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; })
+    }/lib/frei0r-1"
     "--set LADSPA_PATH ${ladspaPlugins}/lib/ladspa"
     "--prefix LD_LIBRARY_PATH : ${
       lib.makeLibraryPath ([ SDL2 ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ jack1 ])
