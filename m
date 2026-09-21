From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-desktop: 1.112.0 -> 1.115.0
Date: Mon, 21 Sep 2026 20:42:22 +0000
Message-ID: <565643.patch.cb5b0613741b@nixpkgs.nixlore.dev>
In-Reply-To: <565643@nixpkgs.nixlore.dev>
References: <565643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565643/commits/cb5b0613741b91ecbc529be9e314ca48442757e9
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 15418372c9f6..3edbbf4a1c26 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -8,6 +8,7 @@
   ffmpeg_6-headless,
   lib,
   libdrm,
+  libdeflate,
   libedit,
   libgbm,
   libpulseaudio,
@@ -37,8 +38,8 @@
 }:
 let
   pname = "plex-desktop";
-  version = "1.112.0";
-  rev = "87";
+  version = "1.115.0";
+  rev = "88";
   meta = {
     homepage = "https://plex.tv/";
     description = "Streaming media player for Plex";
@@ -67,7 +68,7 @@ let
 
     src = fetchurl {
       url = "https://api.snapcraft.io/api/v1/snaps/download/qc6MFRM433ZhI1XjVzErdHivhSOhlpf0_${rev}.snap";
-      hash = "sha512-xDBnqPkYIpSsUe+X6oalecNz1bsX0O3pXUTI9GBZLAsT+4U4qdovn2ILPh4APJaqwNEswoIYepkjTSmm9pOI9A==";
+      hash = "sha512-ofqr1B31aVpymFD381zlB66Dh93G9WqqRZjTPDTlG7IV90BPiPNgDSxdbci60HARP0zD6XnZa5kuqERqbupwZw==";
     };
 
     nativeBuildInputs = [
@@ -79,6 +80,7 @@ let
     buildInputs = [
       elfutils
       ffmpeg_6-headless
+      libdeflate
       libedit
       libgbm
       libpulseaudio
@@ -126,19 +128,17 @@ let
       rm $out/lib/libswresample.so*
       rm $out/lib/libva-*.so*
       rm $out/lib/libva.so*
-      rm $out/lib/libEGL.so*
       rm $out/lib/libdrm.so*
-      rm $out/lib/libdrm*
 
       # Keep dependencies where the version from nixpkgs is higher.
       cp usr/lib/x86_64-linux-gnu/libasound.so.2 $out/lib/libasound.so.2
       cp usr/lib/x86_64-linux-gnu/libjbig.so.0 $out/lib/libjbig.so.0
       cp usr/lib/x86_64-linux-gnu/libjpeg.so.8 $out/lib/libjpeg.so.8
       cp usr/lib/x86_64-linux-gnu/liblcms2.so.2 $out/lib/liblcms2.so.2
-      cp usr/lib/x86_64-linux-gnu/libpci.so.3.6.4 $out/lib/libpci.so.3
+      cp usr/lib/x86_64-linux-gnu/libpci.so.3.7.0 $out/lib/libpci.so.3
       cp usr/lib/x86_64-linux-gnu/libsnappy.so.1.1.8 $out/lib/libsnappy.so.1
       cp usr/lib/x86_64-linux-gnu/libtiff.so.5 $out/lib/libtiff.so.5
-      cp usr/lib/x86_64-linux-gnu/libwebp.so.6 $out/lib/libwebp.so.6
+      cp usr/lib/x86_64-linux-gnu/libwebp.so.7 $out/lib/libwebp.so.7
       cp usr/lib/x86_64-linux-gnu/libxkbfile.so.1.0.2 $out/lib/libxkbfile.so.1
       cp usr/lib/x86_64-linux-gnu/libxslt.so.1.1.34 $out/lib/libxslt.so.1
 
