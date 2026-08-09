From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "alsa-plugins: pin ffmpeg_8"
Date: Sun, 09 Aug 2026 00:32:18 +0000
Message-ID: <550654.patch.3bcc2b1b2778@nixpkgs.nixlore.dev>
In-Reply-To: <550654@nixpkgs.nixlore.dev>
References: <550654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550654/commits/3bcc2b1b2778b62c59e30edc29bc78dbdeb67aa2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ecc6d7edeabbf88ec1c9b0e84470afdd14016be1.
---
 pkgs/by-name/al/alsa-plugins/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index cbc9b2a08a37..e86e24ba25f7 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -4,8 +4,7 @@
   lib,
   pkg-config,
   alsa-lib,
-  # FIXME: unpin when upstream supports ffmpeg 9
-  ffmpeg_8,
+  ffmpeg,
   libjack2,
   libogg,
   libpulseaudio,
@@ -26,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
-    ffmpeg_8
+    ffmpeg
     libjack2
     libogg
     libpulseaudio
