From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klipper-flash: support can bus flashing, support flashing avr mcus
Date: Fri, 29 May 2026 09:59:42 +0000
Message-ID: <524434.c4573572375@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434#issuecomment-4573572375
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry that it takes some time to review. I've applied the a small diff to fix `makeFlasher` command, and to build an btt-ebb firmware, and it fails on installPhase.

[ebb.txt](https://github.com/user-attachments/files/28386795/ebb.txt)

Build command (in nixpkgs-review)
```bash
NIX_PATH=nixpkgs=$HOME/.cache/nixpkgs-review/pr-524434/nixpkgs \
nix-shell -p '(klipper-firmware.override { firmwareConfig = ./ebb.txt; }).makeFlasher { canbusDevice = "can0"; canbusNetwork = "can0"; }'
```

Error
```
cp: cannot stat '/nix/store/482zg4ff0yv1swx130s4aqanmrzymaic-source/lib/katapult/flashtool.py': No such file or directory
```

Diff
```diff
diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index 2ff1feff58c5..92574d724b1d 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -96,7 +96,11 @@ stdenv.mkDerivation {
 
   passthru = {
     makeFlasher =
-      { flashDevice }:
+      {
+        flashDevice ? null,
+        canbusNetwork ? null,
+        canbusDevice ? null
+      }:
       klipper-flash.override {
         klipper-firmware = klipper-firmware.override args;
         inherit
@@ -104,6 +108,8 @@ stdenv.mkDerivation {
           firmwareConfig
           mcu
           flashDevice
+          canbusNetwork
+          canbusDevice
           ;
       };
   };
diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
index a4ad6265bcc9..7414b2514024 100644
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ b/pkgs/servers/klipper/klipper-flash.nix
@@ -7,7 +7,7 @@
   dfu-util,
   stm32flash,
   mcu ? "mcu",
-  flashDevice ? "/dev/null",
+  flashDevice ? null,
   canbusNetwork ? null,
   canbusDevice ? null,
   firmwareConfig ? ./simulator.cfg,
@@ -43,9 +43,6 @@ let
     "rp2"
   ];
 in
-assert lib.assertMsg (
-  (flashDevice != null) != (canbusNetwork != null && canbusDevice != null)
-) "Either set flashDevice or both canbusNetwork and canbusDevice";
 writeShellApplication {
   name = "klipper-flash-${mcu}";
   runtimeInputs =
```
