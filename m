From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS: ArchiSteamFarm: Copy Bot Configs on Startup
Date: Mon, 23 Feb 2026 11:37:59 +0000
Message-ID: <493291.patch.4d2f734a8538@nixpkgs.nixlore.dev>
In-Reply-To: <493291@nixpkgs.nixlore.dev>
References: <493291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493291/commits/4d2f734a8538837f6f0ad46e73b8a840cbccb398
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/games/archisteamfarm.nix | 68 ++++++++-----------
 1 file changed, 28 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index 592e2f0ed434..70eae7a2b638 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -257,52 +257,40 @@ in
           }
         ];
 
-        preStart =
-          let
-            createBotsScript =
-              pkgs.runCommand "ASF-bots"
-                {
-                  preferLocalBuild = true;
-                }
-                ''
-                  mkdir -p $out
-                  # clean potential removed bots
-                  rm -rf $out/*.json
-                  for i in ${
-                    lib.concatStringsSep " " (map (x: "${lib.getName x},${x}") (lib.mapAttrsToList mkBot cfg.bots))
-                  }; do IFS=",";
-                    set -- $i
-                    ln -fs $2 $out/$1
-                  done
-                '';
-            replaceSecretBin = "${pkgs.replace-secret}/bin/replace-secret";
-          in
-          ''
-            mkdir -p config
+        preStart = ''
+          mkdir -p config
 
-            cp --no-preserve=mode ${configFile} config/ASF.json
+          cp --no-preserve=mode '${configFile}' config/ASF.json
 
-            ${lib.optionalString (cfg.licenseFile != null) ''
-              ${replaceSecretBin} '#licenseID#' '${cfg.licenseFile}' config/ASF.json
-            ''}
+          ${lib.optionalString (cfg.licenseFile != null) ''
+            ${lib.getExe pkgs.replace-secret} '#licenseID#' '${cfg.licenseFile}' config/ASF.json
+          ''}
 
-            ${lib.optionalString (cfg.ipcPasswordFile != null) ''
-              ${replaceSecretBin} '#ipcPassword#' '${cfg.ipcPasswordFile}' config/ASF.json
-            ''}
+          ${lib.optionalString (cfg.ipcPasswordFile != null) ''
+            ${lib.getExe pkgs.replace-secret} '#ipcPassword#' '${cfg.ipcPasswordFile}' config/ASF.json
+          ''}
 
-            ${lib.optionalString (cfg.ipcSettings != { }) ''
-              ln -fs ${ipc-config} config/IPC.config
-            ''}
+          ${lib.optionalString (cfg.ipcSettings != { }) ''
+            ln -fs ${ipc-config} config/IPC.config
+          ''}
 
-            ${lib.optionalString (cfg.bots != { }) ''
-              ln -fs ${createBotsScript}/* config/
-            ''}
+          for f in config/*.nixbot; do
+            [[ -f "$f" ]] || continue
+            rm "$f"
+            [[ -f "''${f%.nixbot}" ]] || continue
+            rm "''${f%.nixbot}"
+          done
 
-            rm -f www
-            ${lib.optionalString cfg.web-ui.enable ''
-              ln -s ${cfg.web-ui.package}/ www
-            ''}
-          '';
+          ${lib.concatMapStrings (x: ''
+            cp --no-preserve=mode '${x}' 'config/${lib.getName x}'
+            touch 'config/${lib.getName x}.nixbot'
+          '') (lib.mapAttrsToList mkBot cfg.bots)}
+
+          rm -f www
+          ${lib.optionalString cfg.web-ui.enable ''
+            ln -s '${cfg.web-ui.package}/' www
+          ''}
+        '';
       };
     };
   };
