From: "Jasper Chan" <jasperchan515@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/trackpoint: add missing settings and update descriptions
Date: Fri, 05 Sep 2025 23:20:13 +0000
Message-ID: <440539.patch.a28041998dae@nixpkgs.nixlore.dev>
In-Reply-To: <440539@nixpkgs.nixlore.dev>
References: <440539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440539/commits/a28041998dae16918a589991b8fa83c8456f4f5d
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Settings and descriptions pulled from:
https://www.kernel.org/doc/Documentation/ABI/testing/sysfs-devices-platform-trackpoint

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/tasks/trackpoint.nix | 190 +++++++++++++++++++++++------
 1 file changed, 155 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
index 4d4dc73bd5cb..76c538e080a2 100644
--- a/nixos/modules/tasks/trackpoint.nix
+++ b/nixos/modules/tasks/trackpoint.nix
@@ -1,53 +1,158 @@
-{ config, lib, ... }:
-
-with lib;
-
 {
-  ###### interface
-
+  config,
+  lib,
+  ...
+}:
+{
   options = {
-
     hardware.trackpoint = {
-
-      enable = mkOption {
+      enable = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Enable sensitivity and speed configuration for trackpoints.
         '';
       };
 
-      sensitivity = mkOption {
+      sensitivity = lib.mkOption {
         default = 128;
         example = 255;
-        type = types.int;
+        type = lib.types.int;
+        description = ''
+          Trackpoint sensitivity.
+        '';
+      };
+
+      inertia = lib.mkOption {
+        default = 6;
+        example = 10;
+        type = lib.types.int;
+        description = ''
+          Negative inertia factor. High values cause the cursor to snap backward when the trackpoint is released.
+        '';
+      };
+
+      reach = lib.mkOption {
+        default = 10;
+        example = 20;
+        type = lib.types.int;
         description = ''
-          Configure the trackpoint sensitivity. By default, the kernel
-          configures 128.
+          Backup range for z-axis press.
         '';
       };
 
-      speed = mkOption {
+      draghys = lib.mkOption {
+        default = 255;
+        example = 200;
+        type = lib.types.int;
+        description = ''
+          The drag hysteresis controls how hard it is to drag with z-axis pressed.
+        '';
+      };
+
+      mindrag = lib.mkOption {
+        default = 20;
+        example = 30;
+        type = lib.types.int;
+        description = ''
+          Minimum amount of force needed to trigger dragging.
+        '';
+      };
+
+      speed = lib.mkOption {
         default = 97;
         example = 255;
-        type = types.int;
+        type = lib.types.int;
         description = ''
-          Configure the trackpoint speed. By default, the kernel
-          configures 97.
+          Speed of the trackpoint cursor.
         '';
       };
 
-      emulateWheel = mkOption {
+      thresh = lib.mkOption {
+        default = 8;
+        example = 10;
+        type = lib.types.int;
+        description = ''
+          Minimum value for z-axis force required to trigger a press or release, relative to the running average.
+        '';
+      };
+
+      upthresh = lib.mkOption {
+        default = 255;
+        example = 250;
+        type = lib.types.int;
+        description = ''
+          The offset from the running average required to generate a select (click) on z-axis on release.
+        '';
+      };
+
+      ztime = lib.mkOption {
+        default = 38;
+        example = 50;
+        type = lib.types.int;
+        description = ''
+          This attribute determines how sharp a press has to be in order to be recognized.
+        '';
+      };
+
+      jenks = lib.mkOption {
+        default = 135;
+        example = 100;
+        type = lib.types.int;
+        description = ''
+          Minimum curvature in degrees required to generate a double click without a release.
+        '';
+      };
+
+      skipback = lib.mkOption {
+        default = false;
+        example = true;
+        type = lib.types.bool;
+        description = ''
+          When the skipback bit is set, backup cursor movement during releases from drags will be suppressed. The default value for this bit is 0.
+        '';
+      };
+
+      ext_dev = lib.mkOption {
+        default = true;
+        example = false;
+        type = lib.types.bool;
+        description = ''
+          Disable or enable external pointing device.
+        '';
+      };
+
+      press_to_select = lib.mkOption {
         default = false;
-        type = types.bool;
+        example = true;
+        type = lib.types.bool;
+        description = ''
+          Setting this to true will enable the Press to Select functions like tapping the control stick to simulate a left click, and setting false will disable it.
+        '';
+      };
+
+      drift_time = lib.mkOption {
+        default = 5;
+        example = 100;
+        type = lib.types.int;
+        description = ''
+          This parameter controls the period of time to test for a 'hands off' condition (i.e. when no force is applied) before a drift (noise) calibration occurs.
+
+          IBM Trackpoints have a feature to compensate for drift by recalibrating themselves periodically. By default, if for 0.5 seconds there is no change in position, it's used as the new zero. This duration is too low. Often, the calibration happens when the trackpoint is in fact being used.
+        '';
+      };
+
+      emulateWheel = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
         description = ''
           Enable scrolling while holding the middle mouse button.
         '';
       };
 
-      fakeButtons = mkOption {
+      fakeButtons = lib.mkOption {
         default = false;
-        type = types.bool;
+        type = lib.types.bool;
         description = ''
           Switch to "bare" PS/2 mouse support in case Trackpoint buttons are not recognized
           properly. This can happen for example on models like the L430, T450, T450s, on
@@ -55,30 +160,45 @@ with lib;
         '';
       };
 
-      device = mkOption {
+      device = lib.mkOption {
         default = "TPPS/2 IBM TrackPoint";
-        type = types.str;
+        type = lib.types.str;
         description = ''
           The device name of the trackpoint. You can check with xinput.
           Some newer devices (example x1c6) use "TPPS/2 Elan TrackPoint".
         '';
       };
-
     };
-
   };
 
-  ###### implementation
-
   config =
     let
       cfg = config.hardware.trackpoint;
+      boolToStr = val: if val then "1" else "0";
     in
-    mkMerge [
-      (mkIf cfg.enable {
-        services.udev.extraRules = ''
-          ACTION=="add|change", SUBSYSTEM=="input", ATTR{name}=="${cfg.device}", ATTR{device/speed}="${toString cfg.speed}", ATTR{device/sensitivity}="${toString cfg.sensitivity}"
-        '';
+    lib.mkMerge [
+      (lib.mkIf cfg.enable {
+        services.udev.extraRules = (
+          builtins.concatStringsSep ", " [
+            "ACTION==\"add|change\""
+            "SUBSYSTEM==\"input\""
+            "ATTR{name}==\"${cfg.device}\""
+            "ATTR{device/sensitivity}=\"${toString cfg.sensitivity}\""
+            "ATTR{device/inertia}=\"${toString cfg.inertia}\""
+            "ATTR{device/reach}=\"${toString cfg.reach}\""
+            "ATTR{device/draghys}=\"${toString cfg.draghys}\""
+            "ATTR{device/mindrag}=\"${toString cfg.mindrag}\""
+            "ATTR{device/speed}=\"${toString cfg.speed}\""
+            "ATTR{device/thresh}=\"${toString cfg.thresh}\""
+            "ATTR{device/upthresh}=\"${toString cfg.upthresh}\""
+            "ATTR{device/ztime}=\"${toString cfg.ztime}\""
+            "ATTR{device/jenks}=\"${toString cfg.jenks}\""
+            "ATTR{device/skipback}=\"${boolToStr cfg.skipback}\""
+            "ATTR{device/ext_dev}=\"${boolToStr cfg.ext_dev}\""
+            "ATTR{device/press_to_select}=\"${boolToStr cfg.press_to_select}\""
+            "ATTR{device/drift_time}=\"${toString cfg.drift_time}\""
+          ]
+        );
 
         systemd.services.trackpoint = {
           wantedBy = [ "sysinit.target" ];
@@ -96,7 +216,7 @@ with lib;
         };
       })
 
-      (mkIf (cfg.emulateWheel) {
+      (lib.mkIf (cfg.emulateWheel) {
         services.xserver.inputClassSections = [
           ''
             Identifier "Trackpoint Wheel Emulation"
@@ -116,7 +236,7 @@ with lib;
         ];
       })
 
-      (mkIf cfg.fakeButtons {
+      (lib.mkIf cfg.fakeButtons {
         boot.extraModprobeConfig = "options psmouse proto=bare";
       })
     ];
