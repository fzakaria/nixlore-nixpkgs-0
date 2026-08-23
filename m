From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.icamerasrc-ipu6: fix version, use finalAttrs
Date: Sun, 23 Aug 2026 02:05:25 +0000
Message-ID: <555584.patch.064d839c4df9@nixpkgs.nixlore.dev>
In-Reply-To: <555584@nixpkgs.nixlore.dev>
References: <555584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555584/commits/064d839c4df96520ebf956ac7dbfa748c4e25b2a
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/icamerasrc/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
index 9bd3f34d49da..e17ad896758f 100644
--- a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
+++ b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
@@ -11,14 +11,14 @@
   apple-sdk_gstreamer,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "icamerasrc-${ipu6-camera-hal.ipuVersion}";
-  version = "unstable-2025-12-26";
+  version = "20251226_1140_191_PTL_PV_IoT";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "icamerasrc";
-    tag = "20251226_1140_191_PTL_PV_IoT";
+    tag = finalAttrs.version;
     hash = "sha256-BYURJfNz4D8bXbSeuWyUYnoifozFOq6rSfG9GBKVoHo=";
   };
 
@@ -70,4 +70,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
