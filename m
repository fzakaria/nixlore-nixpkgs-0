From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: pin ffmpeg to version 7
Date: Sun, 16 Nov 2025 23:45:15 +0000
Message-ID: <462417.patch.078e37996ad0@nixpkgs.nixlore.dev>
In-Reply-To: <462417@nixpkgs.nixlore.dev>
References: <462417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462417/commits/078e37996ad078a80810e8fff2376194382285d8
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removal of the deprecated `avcodec_close` function broke the
build of `rpcs3` in the latest version. As there's currently no newer
release available, I switched the package to using `ffmpeg_7` as
input for now.
---
 pkgs/by-name/rp/rpcs3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 109f71454fe2..4fea7834c994 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -14,7 +14,7 @@
   vulkan-loader,
   libpng,
   libSM,
-  ffmpeg,
+  ffmpeg_7,
   libevdev,
   libusb1,
   zlib,
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-headers
     vulkan-loader
     libpng
-    ffmpeg
+    ffmpeg_7
     libevdev
     zlib
     libusb1
