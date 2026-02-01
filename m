From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/image/repart: move Minimize=best to module
Date: Sun, 01 Feb 2026 14:46:14 +0000
Message-ID: <485950.patch.497246f3cf57@nixpkgs.nixlore.dev>
In-Reply-To: <485950@nixpkgs.nixlore.dev>
References: <485950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485950/commits/497246f3cf57611b199ac208ed8d5d66a8522767
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think there's really a reason not to do this by default?
---
 nixos/modules/image/repart-verity-store.nix         | 3 +++
 nixos/tests/appliance-repart-image-verity-store.nix | 6 ------
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
index b396c445c617..4da6d28b477b 100644
--- a/nixos/modules/image/repart-verity-store.nix
+++ b/nixos/modules/image/repart-verity-store.nix
@@ -78,6 +78,7 @@ in
         '';
       };
     };
+
   };
 
   config = lib.mkIf cfg.enable {
@@ -96,6 +97,7 @@ in
         Verity = "hash";
         VerityMatchKey = lib.mkDefault verityMatchKey;
         Label = lib.mkDefault "store-verity";
+        Minimize = lib.mkDefault "best";
       };
       # dm-verity data partition that contains the nix store
       ${cfg.partitionIds.store} = {
@@ -106,6 +108,7 @@ in
           Format = lib.mkDefault "erofs";
           VerityMatchKey = lib.mkDefault verityMatchKey;
           Label = lib.mkDefault "store";
+          Minimize = lib.mkDefault "best";
         };
       };
 
diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index da1ce6e31fd0..95f5485337f6 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -49,12 +49,6 @@
               SizeMinBytes = if config.nixpkgs.hostPlatform.isx86_64 then "64M" else "96M";
             };
           };
-          ${partitionIds.store-verity}.repartConfig = {
-            Minimize = "best";
-          };
-          ${partitionIds.store}.repartConfig = {
-            Minimize = "best";
-          };
         };
       };
 
