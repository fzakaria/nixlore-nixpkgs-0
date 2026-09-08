From: "NCBlizzard" <173630231+NCBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] apollo: make the NixOS module a bare module
Date: Tue, 08 Sep 2026 13:22:47 +0000
Message-ID: <561261.patch.8fda6c54f616@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/8fda6c54f616776046a512a81cafc9b608831af5
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs loads each module-list entry as a bare module (defining
options.* directly), not wrapped under a "services.apollo" key. Match
the sunshine.nix shape so the module system accepts it.

Assisted-by: Hermes Agent (Nous Research), Qwen 3.8
---
 nixos/modules/services/networking/apollo.nix | 247 +++++++++----------
 1 file changed, 122 insertions(+), 125 deletions(-)

diff --git a/nixos/modules/services/networking/apollo.nix b/nixos/modules/services/networking/apollo.nix
index e36397f26fea..2f89ccacd471 100644
--- a/nixos/modules/services/networking/apollo.nix
+++ b/nixos/modules/services/networking/apollo.nix
@@ -1,143 +1,140 @@
 {
-  # NixOS module: services.apollo
-  apollo-service =
-    {
-      config,
-      lib,
-      pkgs,
-      utils,
-      ...
-    }:
-    let
-      inherit (lib)
-        mkEnableOption
-        mkPackageOption
-        mkOption
-        mkIf
-        mkDefault
-        mkForce
-        types
-        optionals
-        getExe
-        ;
-      inherit (utils) escapeSystemdExecArgs;
-      cfg = config.services.apollo;
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    mkIf
+    mkDefault
+    mkForce
+    types
+    optionals
+    getExe
+    ;
+  inherit (utils) escapeSystemdExecArgs;
+  cfg = config.services.apollo;
 
-      # ports are offset from a single base port (Sunshine/Apollo convention)
-      generatePorts = port: offsets: map (offset: port + offset) offsets;
-      defaultPort = 47989;
+  # ports are offset from a single base port (Sunshine/Apollo convention)
+  generatePorts = port: offsets: map (offset: port + offset) offsets;
+  defaultPort = 47989;
 
-      settingsFormat = pkgs.formats.keyValue { };
-      configFile = settingsFormat.generate "apollo.conf" cfg.settings;
-    in
-    {
-      options.services.apollo = with types; {
-        enable = mkEnableOption "Apollo, a self-hosted game stream host for Moonlight / Artemis / Hestia clients";
-        package = mkPackageOption pkgs "apollo" { };
-        virtualDisplayBackend = mkOption {
-          type = enum [
-            "hermes_kms"
-            "evdi"
-          ];
-          default = "hermes_kms";
-          description = "Virtual display backend: hermes_kms (zero-copy, preferred) or evdi.";
-        };
-        settings = mkOption {
-          default = { };
-          description = ''
-            Settings rendered into the Apollo configuration file. When set,
-            configuration through the web UI is disabled.
+  settingsFormat = pkgs.formats.keyValue { };
+  configFile = settingsFormat.generate "apollo.conf" cfg.settings;
+in
+{
+  options.services.apollo = with types; {
+    enable = mkEnableOption "Apollo, a self-hosted game stream host for Moonlight / Artemis / Hestia clients";
+    package = mkPackageOption pkgs "apollo" { };
+    virtualDisplayBackend = mkOption {
+      type = enum [
+        "hermes_kms"
+        "evdi"
+      ];
+      default = "hermes_kms";
+      description = "Virtual display backend: hermes_kms (zero-copy, preferred) or evdi.";
+    };
+    settings = mkOption {
+      default = { };
+      description = ''
+        Settings rendered into the Apollo configuration file. When set,
+        configuration through the web UI is disabled.
 
-            See <https://github.com/MrOz59/Hermes> for supported keys
-            (Sunshine-compatible config format).
-          '';
-          type = submodule (settings: {
-            freeformType = settingsFormat.type;
-            options.port = mkOption {
-              type = port;
-              default = defaultPort;
-              description = "Base port; others used are offset from this one.";
-            };
-          });
-        };
-        openFirewall = mkOption {
-          type = bool;
-          default = false;
-          description = "Open the Apollo ports in the firewall.";
-        };
-        capSysAdmin = mkOption {
-          type = bool;
-          default = false;
-          description = "Give the apollo binary CAP_SYS_ADMIN (required for DRM/KMS capture).";
+        See <https://github.com/MrOz59/Hermes> for supported keys
+        (Sunshine-compatible config format).
+      '';
+      type = submodule (settings: {
+        freeformType = settingsFormat.type;
+        options.port = mkOption {
+          type = port;
+          default = defaultPort;
+          description = "Base port; others used are offset from this one.";
         };
-      };
+      });
+    };
+    openFirewall = mkOption {
+      type = bool;
+      default = false;
+      description = "Open the Apollo ports in the firewall.";
+    };
+    capSysAdmin = mkOption {
+      type = bool;
+      default = false;
+      description = "Give the apollo binary CAP_SYS_ADMIN (required for DRM/KMS capture).";
+    };
+  };
 
-      config = mkIf cfg.enable {
-        environment.systemPackages = [ cfg.package ];
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
 
-        hardware.uinput.enable = true;
+    hardware.uinput.enable = true;
 
-        # udev rules + modules-load.d shipped by the package
-        services.udev.packages = [ cfg.package ];
+    # udev rules + modules-load.d shipped by the package
+    services.udev.packages = [ cfg.package ];
 
-        services.avahi = {
-          enable = mkDefault true;
-          publish = {
-            enable = mkDefault true;
-            userServices = mkDefault true;
-          };
-        };
+    services.avahi = {
+      enable = mkDefault true;
+      publish = {
+        enable = mkDefault true;
+        userServices = mkDefault true;
+      };
+    };
 
-        security.wrappers.apollo = mkIf cfg.capSysAdmin {
-          owner = "root";
-          group = "root";
-          capabilities = "cap_sys_admin+p";
-          source = getExe cfg.package;
-        };
+    security.wrappers.apollo = mkIf cfg.capSysAdmin {
+      owner = "root";
+      group = "root";
+      capabilities = "cap_sys_admin+p";
+      source = getExe cfg.package;
+    };
 
-        networking.firewall = mkIf cfg.openFirewall {
-          allowedTCPPorts = generatePorts cfg.settings.port [
-            (-5)
-            0
-            1
-            21
-          ];
-          allowedUDPPorts = generatePorts cfg.settings.port [
-            9
-            10
-            11
-            13
-            21
-          ];
-        };
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = generatePorts cfg.settings.port [
+        (-5)
+        0
+        1
+        21
+      ];
+      allowedUDPPorts = generatePorts cfg.settings.port [
+        9
+        10
+        11
+        13
+        21
+      ];
+    };
 
-        # user service: runs as whichever user holds the graphical session
-        systemd.user.services.apollo = {
-          description = "Apollo Game Streaming Service";
-          wantedBy = [ "graphical-session.target" ];
-          partOf = [ "graphical-session.target" ];
-          wants = [ "graphical-session.target" ];
-          after = [ "graphical-session.target" ];
+    # user service: runs as whichever user holds the graphical session
+    systemd.user.services.apollo = {
+      description = "Apollo Game Streaming Service";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      wants = [ "graphical-session.target" ];
+      after = [ "graphical-session.target" ];
 
-          startLimitIntervalSec = 500;
-          startLimitBurst = 5;
+      startLimitIntervalSec = 500;
+      startLimitBurst = 5;
 
-          environment.PATH = mkForce null; # don't use default PATH, needed for tray icon menu links
+      # don't use default PATH, needed for tray icon menu links
+      environment.PATH = mkForce null;
 
-          serviceConfig = {
-            # the binary resolves SUNSHINE_ASSETS_DIR relative to the working dir
-            WorkingDirectory = "${cfg.package}/share/apollo";
-            ExecStart = escapeSystemdExecArgs (
-              [
-                (if cfg.capSysAdmin then "${config.security.wrapperDir}/apollo" else "${getExe cfg.package}")
-              ]
-              ++ optionals (builtins.length (builtins.attrNames cfg.settings) > 0) [ "${configFile}" ]
-            );
-            Environment = [ "VIRTUAL_DISPLAY_BACKEND=${cfg.virtualDisplayBackend}" ];
-            Restart = "on-failure";
-            RestartSec = "5s";
-          };
-        };
+      serviceConfig = {
+        # the binary resolves SUNSHINE_ASSETS_DIR relative to the working dir
+        WorkingDirectory = "${cfg.package}/share/apollo";
+        ExecStart = escapeSystemdExecArgs (
+          [
+            (if cfg.capSysAdmin then "${config.security.wrapperDir}/apollo" else "${getExe cfg.package}")
+          ]
+          ++ optionals (builtins.length (builtins.attrNames cfg.settings) > 0) [ "${configFile}" ]
+        );
+        Environment = [ "VIRTUAL_DISPLAY_BACKEND=${cfg.virtualDisplayBackend}" ];
+        Restart = "on-failure";
+        RestartSec = "5s";
       };
     };
+  };
 }
