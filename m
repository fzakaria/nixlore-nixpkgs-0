From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffmpeg: add a few fixes for very minimal configs
Date: Tue, 29 Sep 2026 03:50:25 +0000
Message-ID: <568106.patch.aad8c052a211@nixpkgs.nixlore.dev>
In-Reply-To: <568106@nixpkgs.nixlore.dev>
References: <568106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568106/commits/aad8c052a211e20d2bc436a37ecc5c53fd0e5faf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6126123a43f0d80c1a1310aa7b19821be5c82fc)
---
 pkgs/development/libraries/ffmpeg/generic.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 20b20be026d9..f4b9eb7a1428 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -457,6 +457,18 @@ stdenv.mkDerivation (
         --replace-fail \
           'FATE_VCODEC_SCALE-$(call ENCDEC, FFVHUFF, AVI) += ffvhuff444 ffvhuff420p12 ffvhuff422p10left ffvhuff444p16' \
           'FATE_VCODEC_SCALE-$(call ENCDEC, FFVHUFF, AVI) += ffvhuff444 ffvhuff422p10left ffvhuff444p16'
+    ''
+    # upstream ffmpeg builds some tests/tools unconditionally
+    # while their dependencies are behind config flags
+    + lib.optionalString (lib.versionAtLeast version "9.0") ''
+      sed -i -E '/^[[:space:]]+pixelutils[[:space:]]+\\$/d' libavutil/Makefile
+      sed -i -E 's|^(TESTPROGS-\$\(HAVE_THREADS\))|TESTPROGS-$(CONFIG_PIXELUTILS)        += pixelutils\n\1|' libavutil/Makefile
+
+      substituteInPlace tools/Makefile \
+        --replace-fail \
+          'TOOLS = enc_recon_frame_test enum_options qt-faststart scale_slice_test trasher uncoded_frame' \
+          'TOOLS = enum_options qt-faststart trasher uncoded_frame
+      TOOLS-$(CONFIG_SWSCALE) += enc_recon_frame_test scale_slice_test'
     '';
 
     patches =
