From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.lomiri: Combine shared config bits
Date: Wed, 23 Sep 2026 13:38:01 +0000
Message-ID: <566204.patch.c0cd86267e23@nixpkgs.nixlore.dev>
In-Reply-To: <566204@nixpkgs.nixlore.dev>
References: <566204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566204/commits/c0cd86267e230d62a5c7d8352751f544f3ce3dd9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri.nix | 209 ++++++++++++-----------------------------
 1 file changed, 60 insertions(+), 149 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index d0a132936cfd..3fd869c24cfa 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -93,6 +93,52 @@ let
     };
   };
 
+  sharedMachineConfig =
+    {
+      config,
+      pkgs,
+      lib,
+      ...
+    }:
+    {
+      imports = [
+        ./common/auto.nix
+        ./common/user-account.nix
+      ];
+
+      virtualisation.memorySize = 2047;
+
+      users.users.${user} = {
+        inherit description password;
+      };
+
+      test-support.displayManager.auto = {
+        enable = true;
+        inherit user;
+      };
+
+      # Help with OCR
+      fonts.packages = [ pkgs.inconsolata ];
+
+      # To control mouse via scripting
+      programs.ydotool.enable = true;
+
+      services.desktopManager.lomiri.enable = true;
+      services.displayManager.defaultSession = "lomiri";
+
+      environment = {
+        etc."${wallpaperName}".source = wallpaperFile pkgs;
+        variables = {
+          LOMIRI_RUNNING_IN_VM = "1";
+        };
+      };
+
+      # Help with OCR
+      systemd.tmpfiles.settings = {
+        "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
+      };
+    };
+
   sharedTestFunctions = lib: ''
     from collections.abc import Callable
     import datetime
@@ -275,33 +321,10 @@ let
 
         nodes.machine =
           { config, ... }:
-          {
-            imports = [
-              ./common/auto.nix
-              ./common/user-account.nix
+          lib.attrsets.recursiveUpdate (sharedMachineConfig { inherit config pkgs lib; }) {
+            programs.dconf.profiles.user.databases = [
+              (lomiriWallpaperDconfSettings pkgs)
             ];
-
-            virtualisation.memorySize = 2047;
-
-            users.users.${user} = {
-              inherit description password;
-            };
-
-            test-support.displayManager.auto = {
-              enable = true;
-              inherit user;
-            };
-
-            # To control mouse via scripting
-            programs.ydotool.enable = true;
-
-            services.desktopManager.lomiri.enable = lib.mkForce true;
-            services.displayManager.defaultSession = lib.mkForce "lomiri";
-
-            # Not setting wallpaper, as it breaks indicator OCR(?)
-            environment.variables = {
-              LOMIRI_RUNNING_IN_VM = "1";
-            };
           };
 
         enableOCR = true;
@@ -379,16 +402,13 @@ in
 
       nodes.machine =
         { config, ... }:
-        {
-          imports = [ ./common/user-account.nix ];
-
-          virtualisation.memorySize = 2047;
-
-          users.users.${user} = {
-            inherit description password;
-          };
+        lib.attrsets.recursiveUpdate (sharedMachineConfig { inherit config pkgs lib; }) {
+          # Want to enter greeter
+          test-support.displayManager.auto.enable = false;
 
+          # Testing *just* the greeter
           services.xserver.enable = true;
+          services.desktopManager.lomiri.enable = false;
           services.xserver.windowManager.icewm.enable = true;
           services.xserver.displayManager.lightdm = {
             enable = true;
@@ -399,10 +419,6 @@ in
           programs.dconf.profiles.user.databases = [
             (lomiriWallpaperDconfSettings pkgs)
           ];
-
-          environment.variables = {
-            LOMIRI_RUNNING_IN_VM = "1";
-          };
         };
 
       enableOCR = true;
@@ -438,32 +454,7 @@ in
 
       nodes.machine =
         { config, ... }:
-        {
-          imports = [
-            ./common/auto.nix
-            ./common/user-account.nix
-          ];
-
-          virtualisation.memorySize = 2047;
-
-          users.users.${user} = {
-            inherit description password;
-          };
-
-          test-support.displayManager.auto = {
-            enable = true;
-            inherit user;
-          };
-
-          # To control mouse via scripting
-          programs.ydotool.enable = true;
-
-          services.desktopManager.lomiri.enable = lib.mkForce true;
-          services.displayManager.defaultSession = lib.mkForce "lomiri";
-
-          # Help with OCR
-          fonts.packages = [ pkgs.inconsolata ];
-
+        lib.attrsets.recursiveUpdate (sharedMachineConfig { inherit config pkgs lib; }) {
           environment = {
             # Help with OCR
             etc."xdg/alacritty/alacritty.toml".source = (pkgs.formats.toml { }).generate "alacritty.toml" {
@@ -485,8 +476,6 @@ in
               };
             };
 
-            etc."${wallpaperName}".source = wallpaperFile pkgs;
-
             systemPackages = with pkgs; [
               # Forcing alacritty to run as an X11 app when opened from the starter menu
               (symlinkJoin {
@@ -505,20 +494,11 @@ in
                 inherit (alacritty) meta;
               })
             ];
-
-            variables = {
-              LOMIRI_RUNNING_IN_VM = "1";
-            };
           };
 
           programs.dconf.profiles.user.databases = [
             (lomiriWallpaperDconfSettings pkgs)
           ];
-
-          # Help with OCR
-          systemd.tmpfiles.settings = {
-            "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
-          };
         };
 
       enableOCR = true;
@@ -595,60 +575,14 @@ in
 
       nodes.machine =
         { config, ... }:
-        {
-          imports = [
-            ./common/auto.nix
-            ./common/user-account.nix
-          ];
-
-          virtualisation.memorySize = 2047;
-
+        lib.attrsets.recursiveUpdate (sharedMachineConfig { inherit config pkgs lib; }) {
           users.users.${user} = {
-            inherit description password;
             # polkit agent test
             extraGroups = [ "wheel" ];
           };
 
-          test-support.displayManager.auto = {
-            enable = true;
-            inherit user;
-          };
-
-          # To control mouse via scripting
-          programs.ydotool.enable = true;
-
-          services.desktopManager.lomiri.enable = lib.mkForce true;
-          services.displayManager.defaultSession = lib.mkForce "lomiri";
-
-          # Help with OCR
-          fonts.packages = [ pkgs.inconsolata ];
-
           environment = {
-            # Help with OCR
-            etc."xdg/alacritty/alacritty.yml".text = lib.generators.toYAML { } {
-              font = rec {
-                normal.family = "Inconsolata";
-                bold.family = normal.family;
-                italic.family = normal.family;
-                bold_italic.family = normal.family;
-                size = 16;
-              };
-              colors = rec {
-                primary = {
-                  foreground = "0x000000";
-                  background = "0xffffff";
-                };
-                normal = {
-                  green = primary.foreground;
-                };
-              };
-            };
-
-            etc."${wallpaperName}".source = wallpaperFile pkgs;
-
             variables = {
-              LOMIRI_RUNNING_IN_VM = "1";
-
               # So we can test what lomiri-content-hub is working behind the scenes
               LOMIRI_CONTENT_HUB_LOGGING_LEVEL = "2";
             };
@@ -662,11 +596,6 @@ in
           programs.dconf.profiles.user.databases = [
             (lomiriWallpaperDconfSettings pkgs)
           ];
-
-          # Help with OCR
-          systemd.tmpfiles.settings = {
-            "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
-          };
         };
 
       enableOCR = true;
@@ -780,21 +709,14 @@ in
 
         nodes.machine =
           { config, ... }:
-          {
-            imports = [ ./common/user-account.nix ];
-
-            virtualisation.memorySize = 2047;
-
+          lib.attrsets.recursiveUpdate (sharedMachineConfig { inherit config pkgs lib; }) {
             users.users.${user} = {
-              inherit description;
+              # Need different password to test keymap differences
               password = lib.mkForce pwOutput;
             };
 
-            services.desktopManager.lomiri.enable = lib.mkForce true;
-            services.displayManager.defaultSession = lib.mkForce "lomiri";
-
-            # Help with OCR
-            fonts.packages = [ pkgs.inconsolata ];
+            # Want to enter greeter
+            test-support.displayManager.auto.enable = false;
 
             services.xserver.xkb.layout = lib.strings.concatStringsSep "," [
               # Start with a non-QWERTY keymap to test keymap patch
@@ -803,20 +725,9 @@ in
               "us"
             ];
 
-            environment.etc."${wallpaperName}".source = wallpaperFile pkgs;
-
-            environment.variables = {
-              LOMIRI_RUNNING_IN_VM = "1";
-            };
-
             programs.dconf.profiles.user.databases = [
               (lomiriWallpaperDconfSettings pkgs)
             ];
-
-            # Help with OCR
-            systemd.tmpfiles.settings = {
-              "10-lomiri-test-setup" = terminalOcrTmpfilesSetup { inherit pkgs lib config; };
-            };
           };
 
         enableOCR = true;
