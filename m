From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify: update ffmpeg from 4 to 7
Date: Fri, 14 Aug 2026 13:48:58 +0000
Message-ID: <552655.patch.8ef92c2e370c@nixpkgs.nixlore.dev>
In-Reply-To: <552655@nixpkgs.nixlore.dev>
References: <552655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552655/commits/8ef92c2e370cd8f65615c76acc3a67430995bbcd
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/linux.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index c58552b91027..d2554c919b16 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -39,7 +39,7 @@
   fontconfig,
   dbus,
   expat,
-  ffmpeg_4,
+  ffmpeg_7-headless,
   curlWithGnuTls,
   zlib,
   zenity,
@@ -74,7 +74,7 @@ let
     curlWithGnuTls
     dbus
     expat
-    ffmpeg_4 # Requires libavcodec < 59 as of 1.2.9.743.g85d9593d
+    ffmpeg_7-headless # Requires libavcodec < 62
     fontconfig
     freetype
     gdk-pixbuf
@@ -200,8 +200,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${nspr.out}/lib/libnspr4.so $libdir/libnspr4.so
     ln -s ${nspr.out}/lib/libplc4.so $libdir/libplc4.so
 
-    ln -s ${ffmpeg_4.lib}/lib/libavcodec.so* $libdir
-    ln -s ${ffmpeg_4.lib}/lib/libavformat.so* $libdir
+    ln -s ${ffmpeg_7-headless.lib}/lib/libavcodec.so* $libdir
+    ln -s ${ffmpeg_7-headless.lib}/lib/libavformat.so* $libdir
 
     rpath="$out/share/spotify:$libdir"
 
