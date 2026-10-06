From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.lomiri: Always flip DE into light mode
Date: Tue, 06 Oct 2026 23:08:26 +0000
Message-ID: <571096.patch.786d49a8ae78@nixpkgs.nixlore.dev>
In-Reply-To: <571096@nixpkgs.nixlore.dev>
References: <571096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571096/commits/786d49a8ae78df15ecda4acc432fe50a4bedd1bf
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should *massively* improve worst OCR speeds. 0x111111 accent colour of dark mode resulted in massive noise once the image pre-processing
for OCR was done with it, which made tesseract spend dozens of minutes on scanning just the first frame.

Light mode's 0xF7F7F7 looks less pretty, but gives faster results most of the time.
---
 nixos/tests/lomiri.nix | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 43f6bc13f9db..592cfea4c627 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -78,9 +78,10 @@ let
         magick -size 640x480 canvas:black -pointsize 30 -fill white -annotate +100+100 '${wallpaperText}' $out
       '';
 
-  lomiriWallpaperDconfSettings = pkgs: {
+  lomiriTestingDconfSettings = pkgs: {
     settings = {
       "com/lomiri/shell" = {
+        light-mode = true;
         background-picture-uri = "file://${wallpaperFile pkgs}";
       };
       "com/lomiri/shell/greeter" = {
@@ -137,6 +138,11 @@ let
       systemd.tmpfiles.settings = {
         "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
       };
+
+      # Help with OCR
+      programs.dconf.profiles.user.databases = [
+        (lomiriTestingDconfSettings pkgs)
+      ];
     };
 
   sharedTestFunctions = lib: ''
@@ -321,11 +327,7 @@ let
 
         nodes.machine =
           { config, ... }:
-          lib.attrsets.recursiveUpdate (sharedMachineConfig { inherit config pkgs lib; }) {
-            programs.dconf.profiles.user.databases = [
-              (lomiriWallpaperDconfSettings pkgs)
-            ];
-          };
+          sharedMachineConfig { inherit config pkgs lib; };
 
         enableOCR = true;
 
@@ -415,10 +417,6 @@ in
             greeters.lomiri.enable = true;
           };
           services.displayManager.defaultSession = lib.mkForce "none+icewm";
-
-          programs.dconf.profiles.user.databases = [
-            (lomiriWallpaperDconfSettings pkgs)
-          ];
         };
 
       enableOCR = true;
@@ -495,10 +493,6 @@ in
               })
             ];
           };
-
-          programs.dconf.profiles.user.databases = [
-            (lomiriWallpaperDconfSettings pkgs)
-          ];
         };
 
       enableOCR = true;
@@ -592,10 +586,6 @@ in
               lomiri.lomiri-content-hub.examples
             ];
           };
-
-          programs.dconf.profiles.user.databases = [
-            (lomiriWallpaperDconfSettings pkgs)
-          ];
         };
 
       enableOCR = true;
@@ -724,10 +714,6 @@ in
               # Then a QWERTY one to test switching
               "us"
             ];
-
-            programs.dconf.profiles.user.databases = [
-              (lomiriWallpaperDconfSettings pkgs)
-            ];
           };
 
         enableOCR = true;
