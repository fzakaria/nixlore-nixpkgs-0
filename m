From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bazarr: add settings option
Date: Mon, 06 Apr 2026 21:06:52 +0000
Message-ID: <507378.patch.107967491bd1@nixpkgs.nixlore.dev>
In-Reply-To: <507378@nixpkgs.nixlore.dev>
References: <507378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507378/commits/107967491bd12b3ef536e5f5e23cdfa18216f1e1
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/bazarr.nix | 59 ++++++++++++++++++++++++++
 nixos/tests/bazarr.nix                 |  5 +++
 2 files changed, 64 insertions(+)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index bfd708c8bbd4..42994a7bf629 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -6,6 +6,9 @@
 }:
 let
   cfg = config.services.bazarr;
+
+  settingsFormat = pkgs.formats.yaml { };
+  configFile = settingsFormat.generate "bazarr-config.yaml" cfg.settings;
 in
 {
   options = {
@@ -43,6 +46,51 @@ in
         default = "bazarr";
         description = "Group under which bazarr runs.";
       };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+          options = {
+            general.hostname = lib.mkOption {
+              type = lib.types.str;
+              default = config.networking.hostName;
+              defaultText = lib.literalExpression "config.networking.hostName";
+              description = "Hostname for Bazarr.";
+            };
+
+            analytics.enabled = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = "Enable Bazarr analytics.";
+            };
+          };
+        };
+        default = { };
+        example = lib.literalExpression ''
+          {
+            general = {
+              instance_name = "NixOS Bazarr";
+            };
+          }
+        '';
+        description = ''
+          Bazarr configuration.
+
+          ::: {.note}
+          On start and if {option}`mutableSettings` is `true`,
+          these options are merged into the configuration file on start, taking
+          precedence over configuration changes made on the web interface.
+          :::
+        '';
+      };
+
+      mutableSettings = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = ''
+          Allow changes made on the Bazarr web interface to persist between service restarts.
+        '';
+      };
     };
   };
 
@@ -57,6 +105,17 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
+      preStart = ''
+        mkdir -p '${cfg.dataDir}/config'
+        if [ -e '${cfg.dataDir}/config/config.yaml' ] && [ "${toString cfg.mutableSettings}" = "1" ]; then
+          ${lib.getExe pkgs.yaml-merge} '${cfg.dataDir}/config/config.yaml' '${configFile}' > '${cfg.dataDir}/config/config.yaml.tmp'
+          mv '${cfg.dataDir}/config/config.yaml.tmp' '${cfg.dataDir}/config/config.yaml'
+        else
+          cp -f '${configFile}' '${cfg.dataDir}/config/config.yaml'
+        fi
+        chmod 600 '${cfg.dataDir}/config/config.yaml'
+      '';
+
       serviceConfig = {
         Type = "simple";
         User = cfg.user;
diff --git a/nixos/tests/bazarr.nix b/nixos/tests/bazarr.nix
index 0487a0d31514..3dbf70a88fa2 100644
--- a/nixos/tests/bazarr.nix
+++ b/nixos/tests/bazarr.nix
@@ -12,12 +12,17 @@ in
       services.bazarr = {
         enable = true;
         listenPort = port;
+        settings.general.hostname = "localhost";
       };
+
+      environment.systemPackages = [ pkgs.yq-go ];
     };
 
   testScript = ''
     machine.wait_for_unit("bazarr.service")
     machine.wait_for_open_port(${toString port})
+    machine.succeed("test $(yq '.general.hostname' /var/lib/bazarr/config/config.yaml) = localhost")
+    machine.succeed("test $(yq '.analytics.enabled' /var/lib/bazarr/config/config.yaml) = false")
     machine.succeed("curl --fail http://localhost:${toString port}/")
   '';
 }
