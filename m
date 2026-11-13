From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] betaflight-configurator: update metadata
Date: Fri, 13 Nov 2026 02:06:47 +0000
Message-ID: <587469.patch.6f47a9385e62@nixpkgs.nixlore.dev>
In-Reply-To: <587469@nixpkgs.nixlore.dev>
References: <587469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587469/commits/6f47a9385e62eba0da0b91e23b40b2f85f0beb27
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betaflight-configurator/package.nix      | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index c377f9e63a44..3fe8c5e2c8d9 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -11,6 +11,7 @@
   webkitgtk_4_1,
   glib-networking,
   udev,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -54,16 +55,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'child.execSync("git rev-parse --short HEAD").toString().trim()' '"${finalAttrs.src.rev}"'
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
-    description = "Betaflight flight control system configuration tool";
-    mainProgram = "betaflight-configurator";
+    description = "Cross platform configuration and management application for the Betaflight firmware";
+    mainProgram = "betaflight-app";
     longDescription = ''
-      A crossplatform configuration tool for the Betaflight flight control system.
-      Various types of aircraft are supported by the tool and by Betaflight, e.g.
-      quadcopters, hexacopters, octocopters and fixed-wing aircraft.
+      A crossplatform configuration and management application for the Betaflight flight control system.
+
+      Various types of aircraft are supported by the tool and by Betaflight, e.g. quadcopters, hexacopters, octocopters and fixed-wing aircraft.
     '';
-    homepage = "https://github.com/betaflight/betaflight/wiki";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    homepage = "https://github.com/betaflight/betaflight-configurator";
+    changelog = "https://betaflight.com/docs/category/release-notes";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       wucke13
