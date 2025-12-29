From: "Nathaniel Wesley Filardo" <nwfilardo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webrtc-audio-processing_1: does not support power
Date: Mon, 29 Dec 2025 18:59:08 +0000
Message-ID: <475123.patch.ad79dd563b00@nixpkgs.nixlore.dev>
In-Reply-To: <475123@nixpkgs.nixlore.dev>
References: <475123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475123/commits/ad79dd563b003c3a9349dcaf859853065af074c8
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Later versions added support, but v1 predates that addition and nobody has done
the requisite backporting.
---
 pkgs/by-name/we/webrtc-audio-processing_1/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
index a2033347597e..969f9eb373a0 100644
--- a/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
+++ b/pkgs/by-name/we/webrtc-audio-processing_1/package.nix
@@ -68,13 +68,12 @@ stdenv.mkDerivation (finalAttrs: {
       lib.intersectLists
         # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/meson.build
         (lib.platforms.darwin ++ lib.platforms.linux ++ lib.platforms.windows)
-        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/master/webrtc/rtc_base/system/arch.h
+        # https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/blob/v1.3/webrtc/rtc_base/system/arch.h
         (
           lib.platforms.arm
           ++ lib.platforms.aarch64
           ++ lib.platforms.loongarch64
           ++ lib.platforms.mips
-          ++ lib.platforms.power
           ++ lib.platforms.riscv
           ++ lib.platforms.x86
         );
