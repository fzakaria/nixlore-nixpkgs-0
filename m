From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/31] nixos/uki: guard hardware.deviceTree reads with options check
Date: Tue, 07 Apr 2026 18:20:07 +0000
Message-ID: <507676.patch.a52ecbbd1312@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/a52ecbbd13126e9fdcab6f525e95842ab4c49489
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the DeviceTree stanza evaluate when device-tree.nix is not loaded.
When present, the real declared defaults (including the platform-dependent
'enable') are evaluated; when absent, the stanza is omitted.
---
 nixos/modules/system/boot/uki.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
index a33822a9ba37..a08a143e006a 100644
--- a/nixos/modules/system/boot/uki.nix
+++ b/nixos/modules/system/boot/uki.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -88,7 +89,12 @@ in
         EFIArch = lib.mkOptionDefault efiArch;
       }
       //
-        lib.optionalAttrs (config.hardware.deviceTree.enable && config.hardware.deviceTree.name != null)
+        lib.optionalAttrs
+          (
+            options ? hardware.deviceTree
+            && config.hardware.deviceTree.enable
+            && config.hardware.deviceTree.name != null
+          )
           {
             DeviceTree = lib.mkOptionDefault "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
           };
