From: "Benjamin" <erdle.benjamin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/esphome: add stateDir option
Date: Fri, 11 Sep 2026 21:56:32 +0000
Message-ID: <562404.patch.69ac3f7de5b2@nixpkgs.nixlore.dev>
In-Reply-To: <562404@nixpkgs.nixlore.dev>
References: <562404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562404/commits/69ac3f7de5b2815a41b8e550f813ecd701f2eda4
X-GitHub-Login: Loligh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stateDir was previously hardcoded.
---
 .../services/home-automation/esphome.nix      | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
index 12d5aad46d3b..2e8eab9d6820 100644
--- a/nixos/modules/services/home-automation/esphome.nix
+++ b/nixos/modules/services/home-automation/esphome.nix
@@ -18,8 +18,6 @@ let
 
   cfg = config.services.esphome;
 
-  stateDir = "/var/lib/esphome";
-
   esphomeHttpParams =
     if cfg.enableUnixSocket then
       [ "--socket=/run/esphome/esphome.sock" ]
@@ -157,6 +155,14 @@ in
         Extra command line arguments for the ESPHome Device Builder.
       '';
     };
+
+    stateDir = mkOption {
+      default = "/var/lib/esphome";
+      type = types.path;
+      description = ''
+        The place where esphome stores its state.
+      '';
+    };
   };
 
   imports = [
@@ -179,7 +185,7 @@ in
     # See: https://github.com/NixOS/nixpkgs/issues/339557
     users.users.esphome = {
       isSystemUser = true;
-      home = stateDir;
+      home = cfg.stateDir;
       group = "esphome";
     };
 
@@ -194,27 +200,27 @@ in
       environment = {
         # Set PLATFORMIO_CORE_DIR to a real path (not a symlink) so PlatformIO
         # and its downloaded toolchains can resolve paths correctly.
-        PLATFORMIO_CORE_DIR = "${stateDir}/.platformio";
+        PLATFORMIO_CORE_DIR = "${cfg.stateDir}/.platformio";
         # platformio needs a writable HOME for its configuration
-        HOME = stateDir;
+        HOME = cfg.stateDir;
       }
       // cfg.environment;
 
       serviceConfig = {
         ExecStart = utils.escapeSystemdExecArgs (
-          [ (lib.getExe cfg.package) ] ++ esphomeParams ++ [ stateDir ]
+          [ (lib.getExe cfg.package) ] ++ esphomeParams ++ [ cfg.stateDir ]
         );
         User = "esphome";
         Group = "esphome";
-        WorkingDirectory = stateDir;
+        WorkingDirectory = cfg.stateDir;
         StateDirectory = "esphome";
         StateDirectoryMode = "0750";
         Restart = "on-failure";
         RuntimeDirectory = mkIf cfg.enableUnixSocket "esphome";
         RuntimeDirectoryMode = "0750";
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
-        ReadWritePaths = [ stateDir ];
-        ExecPaths = [ stateDir ];
+        ReadWritePaths = [ cfg.stateDir ];
+        ExecPaths = [ cfg.stateDir ];
 
         # Hardening
         CapabilityBoundingSet = "";
