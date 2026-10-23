From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixos/bluemap: use `pkgs.generatedFiles` for `packs`
Date: Fri, 23 Oct 2026 14:13:15 +0000
Message-ID: <577887.patch.dcec698ae541@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/dcec698ae5411ca0f97fd9666e506f7b42727547
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A pack is now able to hold its content as `text`, to take a different name
in the pack directory with `target`, and to be disabled with `enable`. A
bare path stays a valid definition, and `toDirectory` makes the same
directory as the `linkFarm` that this module had before.

Assisted-by: Claude:claude-fable-5-1
---
 nixos/modules/services/web-apps/bluemap.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/bluemap.nix b/nixos/modules/services/web-apps/bluemap.nix
index 56ac526d2230..012c8246a000 100644
--- a/nixos/modules/services/web-apps/bluemap.nix
+++ b/nixos/modules/services/web-apps/bluemap.nix
@@ -24,13 +24,17 @@ let
     ) cfg.storage
   );
 
+  packFiles = pkgs.generatedFiles {
+    namePrefix = "bluemap-pack";
+  };
+
   configFolder = pkgs.linkFarm "bluemap-config" {
     "maps" = mapsFolder;
     "storages" = storageFolder;
     "core.conf" = coreConfig;
     "webapp.conf" = webappConfig;
     "webserver.conf" = webserverConfig;
-    "packs" = pkgs.linkFarm "packs" cfg.packs;
+    "packs" = packFiles.toDirectory "packs" cfg.packs;
   };
 
   inherit (lib) mkOption;
@@ -277,7 +281,7 @@ in
     };
 
     packs = mkOption {
-      type = lib.types.attrsOf lib.types.pathInStore;
+      type = lib.types.attrsOf packFiles.type;
       default = { };
       description = ''
         A set of resourcepacks, datapacks, and mods to extract resources from,
