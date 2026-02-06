From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opentrack: provide v4l-utils on `PATH`
Date: Fri, 06 Feb 2026 16:04:16 +0000
Message-ID: <487671.patch.2c2cb1f49dc1@nixpkgs.nixlore.dev>
In-Reply-To: <487671@nixpkgs.nixlore.dev>
References: <487671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487671/commits/2c2cb1f49dc1398cc145a7d2212dad2b641c1497
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used to open webcam camera settings:
https://github.com/opentrack/opentrack/blob/2d3ab7a61d2514ce51c9656908d33465a788763e/video-opencv/video-property-page.cpp#L150-L160
---
 pkgs/by-name/op/opentrack/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 4de60523bedb..57cb9562ff9a 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -18,6 +18,7 @@
   wineWow64Packages,
   onnxruntime,
   nix-update-script,
+  v4l-utils,
   withWine ? stdenv.targetPlatform.isx86_64,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -90,7 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
   # manually wrap just the main binary
   dontWrapQtApps = true;
   preFixup = ''
-    wrapQtApp $out/bin/opentrack
+    wrapQtApp $out/bin/opentrack \
+      --prefix PATH : ${lib.makeBinPath [ v4l-utils ]}
   '';
 
   desktopItems = [
