From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gyroflow: pin to ffmpeg_7 to fix build
Date: Sun, 02 Aug 2026 14:24:14 +0000
Message-ID: <548433.patch.2fe4eb1f6171@nixpkgs.nixlore.dev>
In-Reply-To: <548433@nixpkgs.nixlore.dev>
References: <548433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548433/commits/2fe4eb1f61719c766a41e462eceb444e0e6a296d
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index f3db838c18c9..a3c2661c9da7 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -10,7 +10,7 @@
   qt6,
   alsa-lib,
   bash,
-  ffmpeg,
+  ffmpeg_7,
   mdk-sdk,
   ocl-icd,
   opencv,
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     alsa-lib
     bash
-    ffmpeg
+    ffmpeg_7
     mdk-sdk
     ocl-icd
     opencv
@@ -85,7 +85,7 @@ rustPlatform.buildRustPackage rec {
   # does not contain ffmpeg *headers*.  gyroflow assumes that it
   # contains ffmpeg *libraries*, but builds fine as long as it is set
   # with any value.
-  env.FFMPEG_DIR = ffmpeg.dev;
+  env.FFMPEG_DIR = ffmpeg_7.dev;
 
   # These variables are needed by gyroflow/build.rs.
   # OPENCV_LINK_LIBS is based on the value in gyroflow/_scripts/common.just, with opencv_dnn added to fix linking.
