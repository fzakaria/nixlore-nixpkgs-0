From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: set ffmpeg to version 7
Date: Fri, 21 Nov 2025 09:18:28 +0000
Message-ID: <463692.patch.6be96c9b2dae@nixpkgs.nixlore.dev>
In-Reply-To: <463692@nixpkgs.nixlore.dev>
References: <463692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463692/commits/6be96c9b2dae497128bff19da09f0c363e98f9b0
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of tor-browser 15.0.2 ffmpeg 7 is needed over 8 to read mpeg4 videos

fixes: 130c99296179d0b3e2f6a6f7b0742659d32139ec
---
 pkgs/by-name/to/tor-browser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index d89ee04a9eba..89821aa54c71 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -40,7 +40,7 @@
   libGL,
 
   mediaSupport ? true,
-  ffmpeg,
+  ffmpeg_7,
 
   audioSupport ? mediaSupport,
 
@@ -99,7 +99,7 @@ let
     ++ lib.optionals pipewireSupport [ pipewire ]
     ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
     ++ lib.optionals libvaSupport [ libva ]
-    ++ lib.optionals mediaSupport [ ffmpeg ]
+    ++ lib.optionals mediaSupport [ ffmpeg_7 ]
   );
 
   version = "15.0.2";
