From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chiaki: Pin to ffmpeg_7 due to avcodec_close
Date: Sat, 15 Nov 2025 15:38:39 +0000
Message-ID: <461959.patch.f90f2fd42e4a@nixpkgs.nixlore.dev>
In-Reply-To: <461959@nixpkgs.nixlore.dev>
References: <461959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461959/commits/f90f2fd42e4ad31eda3399c82ffbe16f75cb408a
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ffmpeg 8 removes avcodec_close which chiaki uses.
---
 pkgs/by-name/ch/chiaki/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chiaki/package.nix b/pkgs/by-name/ch/chiaki/package.nix
index 76bba18cd7c4..39720c826f2e 100644
--- a/pkgs/by-name/ch/chiaki/package.nix
+++ b/pkgs/by-name/ch/chiaki/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
   cmake,
   pkg-config,
-  ffmpeg,
+  ffmpeg_7,
   libopus,
   SDL2,
   libevdev,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_7 # needs avcodec_close which was removed in ffmpeg 8
     libopus
     libsForQt5.qtbase
     libsForQt5.qtmultimedia
