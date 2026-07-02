From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: enable AV1 hw decoder on aarch64
Date: Thu, 02 Jul 2026 08:45:20 +0000
Message-ID: <537726.patch.d0fb2399bb5d@nixpkgs.nixlore.dev>
In-Reply-To: <537726@nixpkgs.nixlore.dev>
References: <537726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537726/commits/d0fb2399bb5d502daf009c9b7ae2bc955fcd4c47
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch Linux ARM enables the same V4L2 decoder path in its Chromium PKGBUILD:

https://github.com/archlinuxarm/PKGBUILDs/commit/dd4db472e49c3b7a8b623cf6eb36052ba0575505
---
 pkgs/applications/networking/browsers/chromium/common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index dd4df835a93c..8cb93ad38b8f 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -964,9 +964,11 @@ let
         ffmpeg_branding = "Chrome";
       }
       // lib.optionalAttrs stdenv.hostPlatform.isAarch64 {
-        # Enable v4l2 video decoder for hardware acceleratation on aarch64:
+        # Enable v4l2 video decoder for hardware acceleration on aarch64:
         use_vaapi = false;
         use_v4l2_codec = true;
+        # Chromium's Linux default enables this via VA-API, but aarch64 uses V4L2 here.
+        use_av1_hw_decoder = true;
       }
       // lib.optionalAttrs pulseSupport {
         use_pulseaudio = true;
