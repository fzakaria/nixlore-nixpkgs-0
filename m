From: "Lucy" <lucy@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wivrn: fix build with FFmpeg 7
Date: Fri, 14 Nov 2025 23:15:24 +0000
Message-ID: <461752.patch.4c8d1c08644a@nixpkgs.nixlore.dev>
In-Reply-To: <461752@nixpkgs.nixlore.dev>
References: <461752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461752/commits/4c8d1c08644a4e16af0f529e7c27ec007854787d
X-GitHub-Login: lesbianlucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wivrn/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
index 67d860ad43f5..b1f185407fe6 100644
--- a/pkgs/by-name/wi/wivrn/package.nix
+++ b/pkgs/by-name/wi/wivrn/package.nix
@@ -90,6 +90,15 @@ stdenv.mkDerivation (finalAttrs: {
     fi
   '';
 
+  postPatch = ''
+    # FFmpeg dropped the FF_PROFILE_* aliases, so switch to the AV_PROFILE_* names.
+    substituteInPlace server/encoder/ffmpeg/video_encoder_va.cpp \
+      --replace FF_PROFILE_H264_CONSTRAINED_BASELINE AV_PROFILE_H264_CONSTRAINED_BASELINE \
+      --replace FF_PROFILE_HEVC_MAIN_10 AV_PROFILE_HEVC_MAIN_10 \
+      --replace FF_PROFILE_HEVC_MAIN AV_PROFILE_HEVC_MAIN \
+      --replace FF_PROFILE_AV1_MAIN AV_PROFILE_AV1_MAIN
+  '';
+
   nativeBuildInputs = [
     cmake
     git
