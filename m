From: "Yann Hodiesne" <yann@hodiesne.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/keyd: add applicationMapper option
Date: Thu, 15 Oct 2026 20:43:43 +0000
Message-ID: <574591.patch.17a71253a12e@nixpkgs.nixlore.dev>
In-Reply-To: <574591@nixpkgs.nixlore.dev>
References: <574591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574591/commits/17a71253a12ed1db86f23875ad8fdc6dd0eec7ed
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add services.keyd.applicationMapper, which when enabled creates the keyd group, adds the configured users to it, and starts the keyd-application-mapper user service.
The keyd daemon setgids into the keyd group on startup, without CAP_SETGID the service crashes whenever that group exists.

Fixes #290161

Assisted-by: Qwen3.8-27B
---
 nixos/modules/services/hardware/keyd.nix | 200 ++++++++++++++---------
 1 file changed, 122 insertions(+), 78 deletions(-)

diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
index 0fbdfe2087eb..4bbf3c295858 100644
--- a/nixos/modules/services/hardware/keyd.nix
+++ b/nixos/modules/services/hardware/keyd.nix
@@ -8,7 +8,7 @@ let
   inherit (lib) types;
   inherit (lib.attrsets) mapAttrs' mapAttrsToList nameValuePair;
   inherit (lib.generators) toINI;
-  inherit (lib.modules) mkDefault mkIf mkRemovedOptionModule;
+  inherit (lib.modules) mkDefault mkIf;
   inherit (lib.options) literalExpression mkEnableOption mkOption;
   inherit (lib.strings) concatStringsSep;
 
@@ -109,86 +109,130 @@ in
         Configuration for one or more device IDs. Corresponding files in the /etc/keyd/ directory are created according to the name of the keys (like `default` or `externalKeyboard`).
       '';
     };
-  };
-
-  config = mkIf cfg.enable {
-    # Creates separate files in the `/etc/keyd/` directory for each key in the dictionary
-    environment.etc = mapAttrs' (
-      name: options:
-      nameValuePair "keyd/${name}.conf" {
-        text = ''
-          [ids]
-          ${concatStringsSep "\n" options.ids}
-
-          ${toINI { } options.settings}
-          ${options.extraConfig}
-        '';
-      }
-    ) cfg.keyboards;
-
-    hardware.uinput.enable = mkDefault true;
 
-    systemd.services.keyd = {
-      description = "Keyd remapping daemon";
-      documentation = [ "man:keyd(1)" ];
-
-      wantedBy = [ "multi-user.target" ];
+    applicationMapper = mkOption {
+      type = types.submodule {
+        options = {
+          enable = mkEnableOption "keyd application mapper";
+          users = mkOption {
+            type = types.listOf types.str;
+            default = [ ];
+            example = [ "alice" ];
+            description = ''
+              Users to add to the `keyd` group and start the mapper service for.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Enables the keyd application mapper, which applies per-application key bindings by watching the focused window.
+        The per-application configuration is read from {file}`~/.config/keyd/app.conf` in each user's home directory.
+        See <https://github.com/rvaiya/keyd> for the file format.
+      '';
+    };
+  };
 
-      restartTriggers = mapAttrsToList (
-        name: _options: config.environment.etc."keyd/${name}.conf".source
+  config = lib.mkMerge [
+    (mkIf cfg.enable {
+      # Creates separate files in the `/etc/keyd/` directory for each key in the dictionary
+      environment.etc = mapAttrs' (
+        name: options:
+        nameValuePair "keyd/${name}.conf" {
+          text = ''
+            [ids]
+            ${concatStringsSep "\n" options.ids}
+
+            ${toINI { } options.settings}
+            ${options.extraConfig}
+          '';
+        }
       ) cfg.keyboards;
 
-      serviceConfig = {
-        ExecStart = lib.getExe cfg.package;
-        Restart = "always";
-
-        # TODO investigate why it doesn't work propeprly with DynamicUser
-        # See issue: https://github.com/NixOS/nixpkgs/issues/226346
-        # DynamicUser = true;
-        SupplementaryGroups = [
-          config.users.groups.input.name
-          config.users.groups.uinput.name
-        ];
-
-        RuntimeDirectory = "keyd";
-
-        # Hardening
-        CapabilityBoundingSet = [
-          "CAP_SYS_NICE"
-          "CAP_IPC_LOCK"
-        ];
-        DeviceAllow = [
-          "char-input rw"
-          "/dev/uinput rw"
-        ];
-        ProtectClock = true;
-        PrivateNetwork = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        PrivateUsers = false;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        RestrictNamespaces = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        MemoryDenyWriteExecute = true;
-        LockPersonality = true;
-        ProtectProc = "invisible";
-        SystemCallFilter = [
-          "nice"
-          "@system-service"
-          "~@privileged"
-        ];
-        RestrictAddressFamilies = [ "AF_UNIX" ];
-        RestrictSUIDSGID = true;
-        IPAddressDeny = [ "any" ];
-        NoNewPrivileges = true;
-        ProtectSystem = "strict";
-        ProcSubset = "pid";
-        UMask = "0077";
+      hardware.uinput.enable = mkDefault true;
+
+      systemd.services.keyd = {
+        description = "Keyd remapping daemon";
+        documentation = [ "man:keyd(1)" ];
+
+        wantedBy = [ "multi-user.target" ];
+
+        restartTriggers = mapAttrsToList (
+          name: _options: config.environment.etc."keyd/${name}.conf".source
+        ) cfg.keyboards;
+
+        serviceConfig = {
+          ExecStart = lib.getExe cfg.package;
+          Restart = "always";
+
+          # TODO investigate why it doesn't work propeprly with DynamicUser
+          # See issue: https://github.com/NixOS/nixpkgs/issues/226346
+          # DynamicUser = true;
+          SupplementaryGroups = [
+            config.users.groups.input.name
+            config.users.groups.uinput.name
+          ];
+
+          RuntimeDirectory = "keyd";
+
+          # Hardening
+          CapabilityBoundingSet = [
+            "CAP_SYS_NICE"
+            "CAP_IPC_LOCK"
+            "CAP_SETGID"
+          ];
+          DeviceAllow = [
+            "char-input rw"
+            "/dev/uinput rw"
+          ];
+          ProtectClock = true;
+          PrivateNetwork = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          PrivateUsers = false;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          RestrictNamespaces = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectControlGroups = true;
+          MemoryDenyWriteExecute = true;
+          LockPersonality = true;
+          ProtectProc = "invisible";
+          SystemCallFilter = [
+            "nice"
+            "@system-service"
+            "~@privileged"
+          ];
+          RestrictAddressFamilies = [ "AF_UNIX" ];
+          RestrictSUIDSGID = true;
+          IPAddressDeny = [ "any" ];
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          ProcSubset = "pid";
+          UMask = "0077";
+        };
       };
-    };
-  };
+    })
+    (lib.mkIf (cfg.enable && cfg.applicationMapper.enable) {
+      users.groups.keyd = { };
+
+      users.users = builtins.mapAttrs (_: _v: { extraGroups = [ "keyd" ]; }) (
+        lib.genAttrs cfg.applicationMapper.users (x: { })
+      );
+
+      systemd.user.services.keyd-application-mapper = {
+        description = "keyd application mapper";
+        wantedBy = [ "default.target" ];
+        serviceConfig = {
+          ExecStart = "${pkgs.keyd.passthru.appMap}/bin/keyd-application-mapper";
+          Environment = [ "PATH=${pkgs.keyd}/bin" ];
+          # The mapper may start before the desktop is ready and exit, restart it so it picks the desktop up on the next attempt
+          Restart = "on-failure";
+          RestartSec = "5";
+        };
+      };
+    })
+  ];
 }
