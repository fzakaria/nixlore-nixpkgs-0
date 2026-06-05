From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/kernel_config: use inherit instead of broad with
Date: Fri, 05 Jun 2026 20:23:26 +0000
Message-ID: <528563.patch.218071a9b350@nixpkgs.nixlore.dev>
In-Reply-To: <528563@nixpkgs.nixlore.dev>
References: <528563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528563/commits/218071a9b35092fd93dd8975c7565c8a5533f362
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with lib; at the top of the file brings in the full lexical scope of lib.
which has performance implications on eval time
---
 nixos/modules/system/boot/kernel_config.nix | 27 +++++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
index 115b55d98143..ee739226d20f 100644
--- a/nixos/modules/system/boot/kernel_config.nix
+++ b/nixos/modules/system/boot/kernel_config.nix
@@ -1,7 +1,18 @@
 { lib, config, ... }:
-
-with lib;
 let
+  inherit (lib)
+    all
+    concatStrings
+    elem
+    getValues
+    literalExpression
+    mapAttrsToList
+    mkOption
+    optionalString
+    stringToCharacters
+    substring
+    types
+    ;
   mergeFalseByDefault =
     locs: defs:
     if defs == [ ] then
@@ -51,7 +62,6 @@ let
   };
 
   mkValue =
-    with lib;
     val:
     let
       isNumber =
@@ -130,11 +140,12 @@ in
     settings = mkOption {
       type = types.attrsOf kernelItem;
       example = literalExpression ''
-        with lib.kernel; {
-               "9P_NET" = yes;
-               USB = option yes;
-               MMC_BLOCK_MINORS = freeform "32";
-             }'';
+        {
+          "9P_NET" = yes;
+          USB = option yes;
+          MMC_BLOCK_MINORS = lib.kernel.freeform "32";
+        }
+      '';
       description = ''
         Structured kernel configuration.
       '';
