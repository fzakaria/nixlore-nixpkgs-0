From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] jellyfin-ffmpeg: import patch from mainline ffmpeg to fix build
Date: Sun, 21 Sep 2025 05:31:59 +0000
Message-ID: <444862.patch.c1445975790f@nixpkgs.nixlore.dev>
In-Reply-To: <444862@nixpkgs.nixlore.dev>
References: <444862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444862/commits/c1445975790f9dae762653334165fc524a88a90f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 2b57715cb68a..dda534d81406 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,6 +1,7 @@
 {
   ffmpeg_7-full,
   fetchFromGitHub,
+  fetchpatch2,
   lib,
 }:
 
@@ -26,7 +27,13 @@ in
     ];
 
     # Clobber upstream patches as they don't apply to the Jellyfin fork
-    patches = [ ];
+    patches = [
+      (fetchpatch2 {
+        name = "lcevcdec-4.0.0-compat.patch";
+        url = "https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/fa23202cc7baab899894e8d22d82851a84967848.patch";
+        hash = "sha256-Ixkf1xzuDGk5t8J/apXKtghY0X9cfqSj/q987zrUuLQ=";
+      })
+    ];
 
     postPatch = ''
       for file in $(cat debian/patches/series); do
