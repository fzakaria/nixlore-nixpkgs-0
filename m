From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore: use FFmpeg v8
Date: Mon, 12 Oct 2026 19:04:47 +0000
Message-ID: <573316.patch.d9398f77aa58@nixpkgs.nixlore.dev>
In-Reply-To: <573316@nixpkgs.nixlore.dev>
References: <573316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573316/commits/d9398f77aa58d4f98aff43882b5a4c1303a24eeb
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 76e90f3b9c30..af3872a61c01 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -13,7 +13,8 @@
   # buildInputs
   alsa-lib,
   alsa-plugins,
-  ffmpeg,
+  # MuseScore Studio v4.7.x does not support FFmpeg v9. Support for it is coming in v5.
+  ffmpeg_8,
   flac,
   freetype,
   qt6,
@@ -155,8 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
   # the /usr/lib/x86_64-linux-gnu location for any Linux (e.g aarch64 too).
   preConfigure = ''
     substituteInPlace src/framework/media/internal/ffmpegutils.cpp \
-      --replace-fail "/usr/lib/x86_64-linux-gnu" "${lib.getLib ffmpeg}/lib" \
-      --replace-fail "/opt/homebrew/lib" "${lib.getLib ffmpeg}/lib" \
+      --replace-fail "/usr/lib/x86_64-linux-gnu" "${lib.getLib ffmpeg_8}/lib" \
+      --replace-fail "/opt/homebrew/lib" "${lib.getLib ffmpeg_8}/lib" \
   '';
 
   strictDeps = true;
