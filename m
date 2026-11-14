From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kernel: add boot.kernelPackagesExtensions option
Date: Sat, 14 Nov 2026 00:25:54 +0000
Message-ID: <587909.patch.a9978fa50aaa@nixpkgs.nixlore.dev>
In-Reply-To: <587909@nixpkgs.nixlore.dev>
References: <587909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587909/commits/a9978fa50aaac6957c75e1210909ce4acef87b4e
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a new option, boot.kernelPackagesExtensions, which allows
modules to apply extensions to boot.kernelPackages. This can be done
using `nixpkgs.overlays` and appending to
`pkgs.kernelPackagesExtensions`, but this requires re-evaluating
nixpkgs. This option works well with a read-only nixpkgs set when
modifying boot.kernelPackages is all that's needed.
---
 nixos/modules/system/boot/kernel.nix | 29 +++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 2fb9f2114c36..c7d940ce4549 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -31,6 +31,13 @@ let
     enabledList: lib.genAttrs enabledList (_attrName: true)
   ) (types.attrsOf types.bool);
 
+  overlayType = lib.mkOptionType {
+    name = "kernelPackages-overlay";
+    description = "kernelPackages overlay";
+    check = lib.isFunction;
+    merge = lib.mergeOneOption;
+  };
+
 in
 
 {
@@ -71,7 +78,7 @@ in
       type = types.raw;
       apply =
         kernelPackages:
-        kernelPackages.extend (
+        (kernelPackages.extend (lib.composeManyExtensions config.boot.kernelPackagesExtensions)).extend (
           self: super: {
             kernel = super.kernel.override (originalArgs: {
               inherit randstructSeed;
@@ -156,6 +163,26 @@ in
       '';
     };
 
+    boot.kernelPackagesExtensions = mkOption {
+      default = [ ];
+      example = literalExpression ''
+        [
+          (self: super: {
+            zfs_2_3 = super.zfs_2_3.overrideAttrs (old: {
+              patches = (old.patches or [ ]) ++ [ ./zfs-fix.patch ];
+            });
+          })
+        ]
+      '';
+      type = types.listOf overlayType;
+      description = ''
+        List of overlays to apply to boot.kernelPackages.
+        This option allows for modifying boot.kernelPackages without using nixpkgs.overlay.
+        Overlays are applied before applying boot.{kernelPatches,features,randstructSeed}.
+        This is useful when setting nixpkgs.overlays is not desirable, such as when using a read-only nixpkgs package set.
+      '';
+    };
+
     boot.kernel.randstructSeed = mkOption {
       type = types.str;
       default = "";
