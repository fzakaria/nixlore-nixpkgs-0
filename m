From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mlt: deduplicate opencv to fix darwin crash
Date: Sun, 02 Aug 2026 21:35:32 +0000
Message-ID: <548583.patch.3eff938e3cd7@nixpkgs.nixlore.dev>
In-Reply-To: <548583@nixpkgs.nixlore.dev>
References: <548583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548583/commits/3eff938e3cd79b32b0082acce34d97fabc62cb0e
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlt/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ml/mlt/package.nix b/pkgs/by-name/ml/mlt/package.nix
index c5addc0d80bd..ce23dccb8185 100644
--- a/pkgs/by-name/ml/mlt/package.nix
+++ b/pkgs/by-name/ml/mlt/package.nix
@@ -82,11 +82,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gdk-pixbuf
-    opencv4
+    (opencv4.override { ffmpeg-headless = ffmpeg; })
     ffmpeg
     fftw
     fontconfig
-    frei0r
+    (frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; })
     libdv
     libebur128
     libexif
@@ -145,7 +145,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     wrapProgram $out/bin/melt \
-      --prefix FREI0R_PATH : ${frei0r}/lib/frei0r-1 \
+      --prefix FREI0R_PATH : ${
+        (frei0r.override { opencv = opencv4.override { ffmpeg-headless = ffmpeg; }; })
+      }/lib/frei0r-1 \
       ${lib.optionalString enableJackrack "--prefix LADSPA_PATH : ${ladspaPlugins}/lib/ladspa"} \
       ${lib.optionalString (qtbase != null) "\${qtWrapperArgs[@]}"}
 
