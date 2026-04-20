From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] kinect-audio-setup: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:23 +0000
Message-ID: <511832.patch.853bc2124dd1@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/853bc2124dd19036e0078a5e80dcf13e75789c7f
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kinect-audio-setup/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kinect-audio-setup/package.nix b/pkgs/by-name/ki/kinect-audio-setup/package.nix
index 7c72cb2a5d84..de4ca6d0e87b 100644
--- a/pkgs/by-name/ki/kinect-audio-setup/package.nix
+++ b/pkgs/by-name/ki/kinect-audio-setup/package.nix
@@ -5,7 +5,7 @@
   requireFile,
   pkg-config,
   libusb1,
-  p7zip,
+  _7zz,
 }:
 
 let
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
-    p7zip
+    _7zz
     libusb1
     pkg-config
   ];
@@ -76,8 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm755 kinect_upload_fw/kinect_upload_fw $out/libexec/
 
-    # 7z extract "assume yes on all queries" "only extract/keep files/directories matching UACFIRMWARE.* recursively"
-    7z e -y -r "${finalAttrs.env.FIRMWARE}" "UACFirmware.*" >/dev/null
+    # 7zz extract "assume yes on all queries" "only extract/keep files/directories matching UACFIRMWARE.* recursively"
+    7zz e -y -r "${finalAttrs.env.FIRMWARE}" "UACFirmware.*" >/dev/null
     # The filename is bound to change with the Firmware SDK
     mv UACFirmware.* $out/lib/firmware/UACFirmware
 
