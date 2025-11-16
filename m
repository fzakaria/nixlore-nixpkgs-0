From: "emilycares" <emilydoescare@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.droidcam-obs: fix build
Date: Sun, 16 Nov 2025 14:10:08 +0000
Message-ID: <462246.patch.4ddc327dbad9@nixpkgs.nixlore.dev>
In-Reply-To: <462246@nixpkgs.nixlore.dev>
References: <462246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462246/commits/4ddc327dbad937b5f70cc4bea3c7bafd5032ebbd
X-GitHub-Login: emilycares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/droidcam-obs/default.nix       | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
index 453dd880a92e..b536a92691d7 100644
--- a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   obs-studio,
-  ffmpeg,
+  ffmpeg_7,
   libjpeg,
   libimobiledevice,
   libusbmuxd,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libusbmuxd
     libplist
     obs-studio
-    ffmpeg
+    ffmpeg_7
   ];
 
   nativeBuildInputs = [
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     "IMOBILEDEV_DIR=${lib.getDev libimobiledevice}"
     "IMOBILEDEV_DIR=${lib.getLib libimobiledevice}"
     "LIBOBS_INCLUDES=${obs-studio}/include/obs"
-    "FFMPEG_INCLUDES=${lib.getLib ffmpeg}"
+    "FFMPEG_INCLUDES=${lib.getLib ffmpeg_7}"
     "LIBUSBMUXD=libusbmuxd-2.0"
     "LIBIMOBILEDEV=libimobiledevice-1.0"
   ];
