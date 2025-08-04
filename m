From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/repart-verity-store: use nix-store-veritysetup
Date: Mon, 04 Aug 2025 21:06:11 +0000
Message-ID: <431027.patch.84a86230a414@nixpkgs.nixlore.dev>
In-Reply-To: <431027@nixpkgs.nixlore.dev>
References: <431027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431027/commits/84a86230a41410f212617f1709c2b083437515ce
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/image/assert_uki_repart_match.py  | 10 ++---
 nixos/modules/image/repart-verity-store.nix   | 44 ++++++++++++-------
 .../appliance-repart-image-verity-store.nix   | 19 +-------
 3 files changed, 34 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/image/assert_uki_repart_match.py b/nixos/modules/image/assert_uki_repart_match.py
index e0f266cf15bf..fb0c0d309e22 100644
--- a/nixos/modules/image/assert_uki_repart_match.py
+++ b/nixos/modules/image/assert_uki_repart_match.py
@@ -7,7 +7,7 @@ store_verity_type = "@NIX_STORE_VERITY@"  # replaced at import by Nix
 def extract_uki_cmdline_params(ukify_json: dict) -> dict[str, str]:
     """
     Return a dict of the parameters in the .cmdline section of the UKI
-    Exits early if "usrhash" is not included.
+    Exits early if "storehash" is not included.
     """
     cmdline = ukify_json.get(".cmdline", {}).get("text")
     if cmdline is None:
@@ -18,9 +18,9 @@ def extract_uki_cmdline_params(ukify_json: dict) -> dict[str, str]:
         key, val = param.partition("=")[::2]
         params[key] = val
 
-    if "usrhash" not in params:
+    if "storehash" not in params:
         print(
-            f"UKI cmdline does not contain a usrhash:\n{cmdline}"
+            f"UKI cmdline does not contain a storehash:\n{cmdline}"
         )
         exit(1)
 
@@ -45,12 +45,12 @@ def check_partitions(
     partitions: list[dict], uki_params: dict[str, str]
 ) -> bool:
     """
-    Checks if the usrhash from `uki_params` has a matching roothash
+    Checks if the storehash from `uki_params` has a matching roothash
     for the corresponding partition in `partitions`.
     """
     for part in partitions:
         if part.get("type") == store_verity_type:
-            expected = uki_params["usrhash"]
+            expected = uki_params["storehash"]
             return hashes_match(part, expected)
 
     return False
diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
index 15d0ce88872f..11be9c73da2d 100644
--- a/nixos/modules/image/repart-verity-store.nix
+++ b/nixos/modules/image/repart-verity-store.nix
@@ -13,17 +13,17 @@ let
 
   # TODO: make these and other arch mappings available from systemd-lib for example
   partitionTypes = {
-    usr =
+    nix-store =
       {
-        "x86_64" = "usr-x86-64";
-        "arm64" = "usr-arm64";
+        "x86_64" = "83df5f3c-3378-484c-b61a-eb6035de90c1";
+        "arm64" = "dd7c5f84-7f48-484e-945c-bc8067417ab2";
       }
       ."${pkgs.stdenv.hostPlatform.linuxArch}";
 
-    usr-verity =
+    nix-store-verity =
       {
-        "x86_64" = "usr-x86-64-verity";
-        "arm64" = "usr-arm64-verity";
+        "x86_64" = "6c190700-0c79-4e3b-b010-f370fc989f01";
+        "arm64" = "247d5fbc-a73d-4940-a416-4b8b16788eaf";
       }
       ."${pkgs.stdenv.hostPlatform.linuxArch}";
   };
@@ -37,7 +37,7 @@ let
         builtins.replaceStrings
           [ "@NIX_STORE_VERITY@" ]
           [
-            partitionTypes.usr-verity
+            partitionTypes.nix-store-verity
           ]
           (builtins.readFile ./assert_uki_repart_match.py)
       );
@@ -83,6 +83,7 @@ in
   config = lib.mkIf cfg.enable {
     boot.initrd = {
       systemd.dmVerity.enable = true;
+      nix-store-veritysetup.enable = true;
       supportedFilesystems = {
         ${config.image.repart.partitions.${cfg.partitionIds.store}.repartConfig.Format} =
           lib.mkDefault true;
@@ -92,25 +93,36 @@ in
     image.repart.partitions = {
       # dm-verity hash partition
       ${cfg.partitionIds.store-verity}.repartConfig = {
-        Type = lib.mkDefault partitionTypes.usr-verity;
+        Type = partitionTypes.nix-store-verity;
         Verity = "hash";
         VerityMatchKey = lib.mkDefault verityMatchKey;
         Label = lib.mkDefault "store-verity";
       };
       # dm-verity data partition that contains the nix store
       ${cfg.partitionIds.store} = {
+        stripNixStorePrefix = true;
         storePaths = [ config.system.build.toplevel ];
         repartConfig = {
-          Type = lib.mkDefault partitionTypes.usr;
+          Type = partitionTypes.nix-store;
           Verity = "data";
           Format = lib.mkDefault "erofs";
           VerityMatchKey = lib.mkDefault verityMatchKey;
           Label = lib.mkDefault "store";
         };
       };
-
     };
 
+    fileSystems = {
+      "/" = lib.mkDefault {
+        device = "tmpfs";
+        fsType = "tmpfs";
+        options = [ "mode=0755" ];
+      };
+      "/nix/store" = lib.mkImageMediaOverride {
+        device = "/dev/mapper/nix-store";
+        fsType = "erofs";
+      };
+    };
     system.build = {
 
       # intermediate system image without ESP
@@ -129,7 +141,7 @@ in
             }
           );
 
-      # UKI with embedded usrhash from intermediateImage
+      # UKI with embedded storehash from intermediateImage
       uki =
         let
           inherit (config.system.boot.loader) ukiFile;
@@ -147,16 +159,16 @@ in
             ''
               mkdir -p $out
 
-              # Extract the usrhash from the output of the systemd-repart invocation for the intermediate image.
-              usrhash=$(jq -r \
-                '.[] | select(.type=="${partitionTypes.usr-verity}") | .roothash' \
+              # Extract the storehash from the output of the systemd-repart invocation for the intermediate image.
+              storehash=$(jq -r \
+                '.[] | select(.type=="${partitionTypes.nix-store-verity}") | .roothash' \
                 ${config.system.build.intermediateImage}/repart-output.json
               )
 
-              # Build UKI with the embedded usrhash.
+              # Build UKI with the embedded storehash.
               ukify build \
                   --config=${config.boot.uki.configFile} \
-                  --cmdline="${cmdline} usrhash=$usrhash" \
+                  --cmdline="${cmdline} storehash=$storehash" \
                   --output="$out/${ukiFile}"
             ''
         );
diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index ef0fda4f780d..925df32ca08b 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -22,19 +22,7 @@
     in
     {
       imports = [ ../modules/image/repart.nix ];
-
-      virtualisation.fileSystems = lib.mkVMOverride {
-        "/" = {
-          fsType = "tmpfs";
-          options = [ "mode=0755" ];
-        };
-
-        # bind-mount the store
-        "/nix/store" = {
-          device = "/usr/nix/store";
-          options = [ "bind" ];
-        };
-      };
+      virtualisation.fileSystems = lib.mkForce {};
 
       image.repart = {
         verityStore = {
@@ -78,11 +66,6 @@
         id = "nixos-appliance";
         version = "1";
       };
-
-      # don't create /usr/bin/env
-      # this would require some extra work on read-only /usr
-      # and it is not a strict necessity
-      system.activationScripts.usrbinenv = lib.mkForce "";
     };
 
   testScript =
