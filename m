From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gst_all_1.gst-libav: remove ffmpeg pin
Date: Thu, 06 Aug 2026 15:04:37 +0000
Message-ID: <549902.patch.a9c473dbce8b@nixpkgs.nixlore.dev>
In-Reply-To: <549902@nixpkgs.nixlore.dev>
References: <549902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549902/commits/a9c473dbce8bfb1e2cdd9ecf5cebc3219323230a
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GStreamer 1.28.6 adds support for ffmpeg 9.
---
 pkgs/development/libraries/gstreamer/libav/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
index 6731f09fb1e9..0d637b250465 100644
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/libav/default.nix
@@ -9,8 +9,7 @@
   gstreamer,
   gst-plugins-base,
   gettext,
-  # FIXME: unpin when upstream supports ffmpeg 9
-  ffmpeg_8-headless,
+  ffmpeg-headless,
   # Checks meson.is_cross_build(), so even canExecute isn't enough.
   enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
   hotdoc,
@@ -51,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gstreamer
     gst-plugins-base
-    ffmpeg_8-headless
+    ffmpeg-headless
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_gstreamer
