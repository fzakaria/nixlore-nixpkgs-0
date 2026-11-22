From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffmpeg: add withLv2 option
Date: Sun, 22 Nov 2026 18:17:58 +0000
Message-ID: <591804.patch.7460aedd92fc@nixpkgs.nixlore.dev>
In-Reply-To: <591804@nixpkgs.nixlore.dev>
References: <591804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591804/commits/7460aedd92fcdef345bf7535172b06e6a842ceab
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (claude.ai) model Claude Sonnet 5.5
---
 pkgs/development/libraries/ffmpeg/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index e8c066905032..2b9a25acfa2a 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -108,6 +108,7 @@
     && lib.versionAtLeast version "7.1"
     && lib.meta.availableOn stdenv.hostPlatform lcevcdec, # LCEVC decoding
   withLcms2 ? withFullDeps, # ICC profile support via lcms2
+  withLv2 ? withFullDeps, # LV2 audio filtering
   withLzma ? withHeadlessDeps, # xz-utils
   withMetal ? false, # Unfree and requires manual downloading of files
   withMfx ? false, # Hardware acceleration via intel-media-sdk/libmfx
@@ -328,6 +329,7 @@
   libxext,
   libxml2,
   libxv,
+  lilv,
   mpeghdec,
   nv-codec-headers,
   nv-codec-headers-12,
@@ -693,6 +695,7 @@ stdenv.mkDerivation (
       (enableFeature withLcms2 "lcms2")
     ]
     ++ [
+      (enableFeature withLv2 "lv2")
       (enableFeature withLzma "lzma")
     ]
     ++ optionals (versionAtLeast version "5.0") [
@@ -938,6 +941,7 @@ stdenv.mkDerivation (
       ++ optionals withLc3 [ liblc3 ]
       ++ optionals withLcevcdec [ lcevcdec ]
       ++ optionals withLcms2 [ lcms2 ]
+      ++ optionals withLv2 [ lilv ]
       ++ optionals withLzma [ xz ]
       ++ optionals withMfx [ intel-media-sdk ]
       ++ optionals withModplug [ libmodplug ]
