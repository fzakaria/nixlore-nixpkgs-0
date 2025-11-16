From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pianobar: Fix build/run-time
Date: Sun, 16 Nov 2025 17:12:31 +0000
Message-ID: <462300.patch.2595b15281d3@nixpkgs.nixlore.dev>
In-Reply-To: <462300@nixpkgs.nixlore.dev>
References: <462300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462300/commits/2595b15281d343c21abe23a753d9c2ec37dd19f3
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pianobar/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pianobar/package.nix b/pkgs/by-name/pi/pianobar/package.nix
index 3f4671250595..89539f29a016 100644
--- a/pkgs/by-name/pi/pianobar/package.nix
+++ b/pkgs/by-name/pi/pianobar/package.nix
@@ -6,7 +6,7 @@
   libao,
   json_c,
   libgcrypt,
-  ffmpeg,
+  ffmpeg_7,
   curl,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     libao
     json_c
     libgcrypt
-    ffmpeg
+    ffmpeg_7
     curl
   ];
 
@@ -42,5 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     license = lib.licenses.mit; # expat version
     mainProgram = "pianobar";
+    maintainers = with lib.maintainers; [ S0AndS0 ];
   };
 })
