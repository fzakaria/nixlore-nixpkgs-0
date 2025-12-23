From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad-browser: set ffmpeg to version 7
Date: Tue, 23 Dec 2025 01:55:18 +0000
Message-ID: <473471.patch.f24b3b944a2d@nixpkgs.nixlore.dev>
In-Reply-To: <473471@nixpkgs.nixlore.dev>
References: <473471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473471/commits/f24b3b944a2d801d357065d2b60d30ae7d34efbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of mullvad-browser 15.0.2 ffmpeg 7 is needed over 8 to read mpeg4 videos

See equivalent change for tor-browser: 6be96c9b2dae497128bff19da09f0c363e98f9b0

(cherry picked from commit 85e2ced76894d1db5c7ca21416d4088f804630d2)
---
 pkgs/by-name/mu/mullvad-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index 4972aba704ca..bb2d16724804 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -40,7 +40,7 @@
   libGL,
 
   mediaSupport ? true,
-  ffmpeg,
+  ffmpeg_7,
 
   audioSupport ? mediaSupport,
 
@@ -94,7 +94,7 @@ let
     ++ lib.optionals pipewireSupport [ pipewire ]
     ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ lib.optionals libvaSupport [ libva ]
-    ++ lib.optionals mediaSupport [ ffmpeg ]
+    ++ lib.optionals mediaSupport [ ffmpeg_7 ]
   );
 
   version = "15.0.3";
