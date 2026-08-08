From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 20:22:37 +0000
Message-ID: <550592.patch.4057105c1b1c@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/4057105c1b1c05ad9fafc0bc7538dc42a817f505
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdenlive/default.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index a03f01faa451..6f0656642c02 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -2,6 +2,8 @@
   mkKdeDerivation,
   replaceVars,
   mlt,
+  frei0r,
+  opencv4,
   glaxnimate,
   ffmpeg-full,
   ffmpegthumbs,
@@ -15,9 +17,18 @@
   libv4l,
   kio-extras,
   opentimelineio,
-  frei0r,
   qtimageformats,
+  lib,
+  stdenv,
 }:
+let
+  # Make sure only a single copy of opencv gets into the closure
+  # With multiple the application will crash
+  # Same issue as shotcut had
+  frei0r' = frei0r.override {
+    opencv = opencv4.override { ffmpeg-headless = mlt.ffmpeg; };
+  };
+in
 mkKdeDerivation {
   pname = "kdenlive";
 
@@ -49,14 +60,20 @@ mkKdeDerivation {
 
     ffmpeg-full
     ffmpegthumbs
-    libv4l
     mlt
     opentimelineio
+  ]
+  ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
+    libv4l
   ];
 
   qtWrapperArgs = [
-    "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
+    "--set FREI0R_PATH ${frei0r'}/lib/frei0r-1"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--set MLT_PREFIX ${mlt}"
   ];
 
   meta.mainProgram = "kdenlive";
+  meta.platforms = lib.platforms.unix;
 }
