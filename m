From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Partially revert "nixos/kernel: Allow controlling modules with attrsets"
Date: Sat, 02 Aug 2025 18:06:37 +0000
Message-ID: <430429.patch.49e20881c9e7@nixpkgs.nixlore.dev>
In-Reply-To: <430429@nixpkgs.nixlore.dev>
References: <430429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430429/commits/49e20881c9e7887ea9a94fe0f0bf2b41389f1157
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially reverts commit 98652f9a901aac50c1d7780ea3507439803a3408.

Specifically, `boot.initrd.kernelModules` and `boot.kernelModules`
need to retain their list ordering, so those are not able to be
attrsets.

Fixes #420419
---
 nixos/modules/system/boot/kernel.nix | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 9cb2148d283b..5b906014dbec 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -202,18 +202,15 @@ in
     };
 
     boot.kernelModules = mkOption {
-      type = attrNamesToTrue;
-      default = { };
+      type = types.listOf types.str;
+      default = [ ];
       description = ''
         The set of kernel modules to be loaded in the second stage of
         the boot process.  Note that modules that are needed to
         mount the root file system should be added to
         {option}`boot.initrd.availableKernelModules` or
         {option}`boot.initrd.kernelModules`.
-
-        ${modulesTypeDesc}
       '';
-      apply = mods: lib.attrNames (lib.filterAttrs (_: v: v) mods);
     };
 
     boot.initrd.availableKernelModules = mkOption {
@@ -244,14 +241,9 @@ in
     };
 
     boot.initrd.kernelModules = mkOption {
-      type = attrNamesToTrue;
-      default = { };
-      description = ''
-        Set of modules that are always loaded by the initrd.
-
-        ${modulesTypeDesc}
-      '';
-      apply = mods: lib.attrNames (lib.filterAttrs (_: v: v) mods);
+      type = types.listOf types.str;
+      default = [ ];
+      description = "List of modules that are always loaded by the initrd.";
     };
 
     boot.initrd.includeDefaultModules = mkOption {
