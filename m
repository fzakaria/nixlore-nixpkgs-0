From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/archisteamfarm: add support for a licenseFile
Date: Mon, 17 Aug 2026 10:43:17 +0000
Message-ID: <553613.patch.de01441c1adc@nixpkgs.nixlore.dev>
In-Reply-To: <553613@nixpkgs.nixlore.dev>
References: <553613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553613/commits/de01441c1adca27715f7a1393ab5b5da6275aefa
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

licenses are secrets so lets give them the same treatment as password's
---
 nixos/modules/services/games/archisteamfarm.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index a64a821b5883..592e2f0ed434 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -22,6 +22,9 @@ let
     // lib.optionalAttrs (cfg.ipcPasswordFile != null) {
       IPCPassword = "#ipcPassword#";
     }
+    // lib.optionalAttrs (cfg.licenseFile != null) {
+      LicenseID = "#licenseID#";
+    }
   );
 
   ipc-config = format.generate "IPC.config" cfg.ipcSettings;
@@ -109,6 +112,12 @@ in
       default = { };
     };
 
+    licenseFile = lib.mkOption {
+      type = with lib.types; nullOr path;
+      default = null;
+      description = "Path to a file containing the license. The file must be readable by the `archisteamfarm` user/group.";
+    };
+
     ipcPasswordFile = lib.mkOption {
       type = with lib.types; nullOr path;
       default = null;
@@ -273,6 +282,10 @@ in
 
             cp --no-preserve=mode ${configFile} config/ASF.json
 
+            ${lib.optionalString (cfg.licenseFile != null) ''
+              ${replaceSecretBin} '#licenseID#' '${cfg.licenseFile}' config/ASF.json
+            ''}
+
             ${lib.optionalString (cfg.ipcPasswordFile != null) ''
               ${replaceSecretBin} '#ipcPassword#' '${cfg.ipcPasswordFile}' config/ASF.json
             ''}
