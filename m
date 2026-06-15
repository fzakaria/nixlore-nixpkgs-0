From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: fix folder device ID name resolution
Date: Mon, 15 Jun 2026 06:44:11 +0000
Message-ID: <531772.c4705251114@nixpkgs.nixlore.dev>
In-Reply-To: <531772@nixpkgs.nixlore.dev>
References: <531772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531772#issuecomment-4705251114
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this commit would be better:
```patch
commit 0f3c5896d5fc153ddb61022c0095b54e9a13b7a4
Author: Doron Behar <doron.behar@gmail.com>
Date:   Mon Jun 15 09:15:58 2026 +0300

    nixos/syncthing: fix devices attribute santization in folders
    
    A partial revert of 95e51031b49ab828a3238cf70b051ae80ec93da4 that also
    fixes `nixosTests.syncthing-{folders,init}`.

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index b96718675e15..865d2c45a30f 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -45,6 +45,22 @@ let
 
   folders = lib.pipe cfg.settings.folders [
     (lib.filterAttrs (_: folder: folder.enable))
+    # Sanitize devices attribute of each folder
+    (builtins.mapAttrs (
+      folderName: folderAttr:
+      folderAttr
+      // {
+        devices = map (
+          device:
+          if builtins.isString device then
+            { deviceId = cfg.settings.devices.${device}.id; }
+          else if builtins.isAttrs device then
+            { deviceId = cfg.settings.devices.${device.name}.id; } // device
+          else
+            throw "Invalid type for devices in folder '${folderName}'; expected list or attrset."
+        ) folderAttr.devices;
+      }
+    ))
     builtins.attrValues
   ];
 
```
