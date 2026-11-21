From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: 4.7.5 -> 4.7.7
Date: Sat, 21 Nov 2026 15:41:00 +0000
Message-ID: <591364.patch.39a434066de2@nixpkgs.nixlore.dev>
In-Reply-To: <591364@nixpkgs.nixlore.dev>
References: <591364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591364/commits/39a434066de26bbecaa31885822f242073b346ec
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 2cb3a3abe7a0..54d4d065c1b0 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -13,8 +13,7 @@
   # buildInputs
   alsa-lib,
   alsa-plugins,
-  # MuseScore Studio v4.7.x does not support FFmpeg v9. Support for it is coming in v5.
-  ffmpeg_8,
+  ffmpeg,
   flac,
   freetype,
   qt6,
@@ -38,13 +37,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "musescore";
-  version = "4.7.5";
+  version = "4.7.7";
 
   src = fetchFromGitHub {
     owner = "musescore";
     repo = "MuseScore";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WzVsItF4cyhd99Ax0BWkiX3JoxPY9+xpag7fu8yORD0=";
+    hash = "sha256-kOKTkloBBW1sbR8JKM87KsSvCRGabOuKQwtbeq9JErI=";
   };
 
   patches = [
@@ -157,8 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
   # the /usr/lib/x86_64-linux-gnu location for any Linux (e.g aarch64 too).
   preConfigure = ''
     substituteInPlace src/framework/media/internal/ffmpegutils.cpp \
-      --replace-fail "/usr/lib/x86_64-linux-gnu" "${lib.getLib ffmpeg_8}/lib" \
-      --replace-fail "/opt/homebrew/lib" "${lib.getLib ffmpeg_8}/lib" \
+      --replace-fail "/usr/lib/x86_64-linux-gnu" "${lib.getLib ffmpeg}/lib" \
+      --replace-fail "/opt/homebrew/lib" "${lib.getLib ffmpeg}/lib" \
   '';
 
   strictDeps = true;
