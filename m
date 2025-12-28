From: "nukdokplex" <nukdokplex@nukdokplex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yggdrasil: renovate yggdrasil module
Date: Sun, 28 Dec 2025 22:55:21 +0000
Message-ID: <474905.patch.68d57cd02c0b@nixpkgs.nixlore.dev>
In-Reply-To: <474905@nixpkgs.nixlore.dev>
References: <474905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474905/commits/68d57cd02c0ba20b34fc4cd7960b2c1fdcfb98f1
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add genJqSecretsReplacementSnippet to cfg.settings;
* remove lib inheritances;
* use lib.getExe instead of direct derivation paths.
---
 .../modules/services/networking/yggdrasil.nix | 240 ++++++++----------
 1 file changed, 109 insertions(+), 131 deletions(-)

diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index 5d1ecd7f4797..e45714130ae5 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -2,18 +2,11 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
 let
-  inherit (lib) mkIf mkOption;
-  inherit (lib.types)
-    nullOr
-    path
-    bool
-    listOf
-    str
-    ;
   keysPath = "/var/lib/yggdrasil/keys.json";
 
   cfg = config.services.yggdrasil;
@@ -34,7 +27,7 @@ in
     services.yggdrasil = {
       enable = lib.mkEnableOption "the yggdrasil system service";
 
-      settings = mkOption {
+      settings = lib.mkOption {
         type = format.type;
         default = { };
         example = {
@@ -71,8 +64,8 @@ in
         '';
       };
 
-      configFile = mkOption {
-        type = nullOr path;
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/run/keys/yggdrasil.conf";
         description = ''
@@ -86,15 +79,15 @@ in
         '';
       };
 
-      group = mkOption {
-        type = nullOr str;
+      group = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "wheel";
         description = "Group to grant access to the Yggdrasil control socket. If `null`, only root can access the socket.";
       };
 
-      openMulticastPort = mkOption {
-        type = bool;
+      openMulticastPort = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to open the UDP port used for multicast peer discovery. The
@@ -108,8 +101,8 @@ in
         '';
       };
 
-      denyDhcpcdInterfaces = mkOption {
-        type = listOf str;
+      denyDhcpcdInterfaces = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "tap*" ];
         description = ''
@@ -130,8 +123,8 @@ in
         restarted. Keys are stored at ${keysPath}
       '';
 
-      extraArgs = mkOption {
-        type = listOf str;
+      extraArgs = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [
           "-loglevel"
@@ -143,123 +136,108 @@ in
     };
   };
 
-  config = mkIf cfg.enable (
-    let
-      binYggdrasil = "${cfg.package}/bin/yggdrasil";
-      binHjson = "${pkgs.hjson-go}/bin/hjson-cli";
-    in
-    {
-      assertions = [
-        {
-          assertion = config.networking.enableIPv6;
-          message = "networking.enableIPv6 must be true for yggdrasil to work";
-        }
-      ];
-
-      # This needs to be a separate service. The yggdrasil service fails if
-      # this is put into its preStart.
-      systemd.services.yggdrasil-persistent-keys = lib.mkIf cfg.persistentKeys {
-        wantedBy = [ "multi-user.target" ];
-        before = [ "yggdrasil.service" ];
-        serviceConfig.Type = "oneshot";
-        serviceConfig.RemainAfterExit = true;
-        script = ''
-          if [ ! -e ${keysPath} ]
-          then
-            mkdir --mode=700 -p ${builtins.dirOf keysPath}
-            ${binYggdrasil} -genconf -json \
-              | ${pkgs.jq}/bin/jq \
-                  'to_entries|map(select(.key|endswith("Key")))|from_entries' \
-              > ${keysPath}
-          fi
-        '';
-      };
-
-      systemd.services.yggdrasil = {
-        description = "Yggdrasil Network Service";
-        after = [ "network-pre.target" ];
-        wants = [ "network.target" ];
-        before = [ "network.target" ];
-        wantedBy = [ "multi-user.target" ];
-
-        # This script first prepares the config file, then it starts Yggdrasil.
-        # The preparation could also be done in ExecStartPre/preStart but only
-        # systemd versions >= v252 support reading credentials in ExecStartPre. As
-        # of February 2023, systemd v252 is not yet in the stable branch of NixOS.
-        #
-        # This could be changed in the future once systemd version v252 has
-        # reached NixOS but it does not have to be. Config file preparation is
-        # fast enough, it does not need elevated privileges, and `set -euo
-        # pipefail` should make sure that the service is not started if the
-        # preparation fails. Therefore, it is not necessary to move the
-        # preparation to ExecStartPre.
-        script = ''
-          set -euo pipefail
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.networking.enableIPv6;
+        message = "networking.enableIPv6 must be true for yggdrasil to work";
+      }
+    ];
 
-          # prepare config file
-          ${
-            (
-              if settingsProvided || configFileProvided || cfg.persistentKeys then
-                "echo "
+    # This needs to be a separate service. The yggdrasil service fails if
+    # this is put into its preStart.
+    systemd.services.yggdrasil-persistent-keys = lib.mkIf cfg.persistentKeys {
+      wantedBy = [ "multi-user.target" ];
+      before = [ "yggdrasil.service" ];
+      serviceConfig.Type = "oneshot";
+      serviceConfig.RemainAfterExit = true;
+      script = ''
+        if [ ! -e ${keysPath} ]
+        then
+          mkdir --mode=700 -p ${builtins.dirOf keysPath}
+          ${lib.getExe cfg.package} -genconf -json \
+            | ${pkgs.jq}/bin/jq \
+                'to_entries|map(select(.key|endswith("Key")))|from_entries' \
+            > ${keysPath}
+        fi
+      '';
+    };
 
-                + (lib.optionalString settingsProvided "'${builtins.toJSON cfg.settings}'")
-                + (lib.optionalString configFileProvided "$(${binHjson} -c \"$CREDENTIALS_DIRECTORY/yggdrasil.conf\")")
-                + (lib.optionalString cfg.persistentKeys "$(cat ${keysPath})")
-                + " | ${pkgs.jq}/bin/jq -s add | ${binYggdrasil} -normaliseconf -useconf"
-              else
-                "${binYggdrasil} -genconf"
-            )
-            + " > /run/yggdrasil/yggdrasil.conf"
+    systemd.services.yggdrasil = {
+      description = "Yggdrasil Network Service";
+      after = [ "network-pre.target" ];
+      wants = [ "network.target" ];
+      before = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStartPre =
+          let
+            script = pkgs.writeShellScript "yggdrasil-exec-start-pre" ''
+              set -euo pipefail
+
+              ${lib.optionalString settingsProvided "${utils.genJqSecretsReplacementSnippet cfg.settings "/run/yggdrasil/yggdrasil-settings.conf"}"}
+              ${
+                (
+                  if settingsProvided || configFileProvided || cfg.persistentKeys then
+                    "echo "
+                    + (lib.optionalString settingsProvided "$(cat /run/yggdrasil/yggdrasil-settings.conf | tr -d '\\n')")
+                    + (lib.optionalString configFileProvided ''$(${lib.getExe pkgs.hjson} -c "$CREDENTIALS_DIRECTORY/yggdrasil.conf")'')
+                    + (lib.optionalString cfg.persistentKeys "$(cat ${keysPath})")
+                    + " | ${lib.getExe pkgs.jq} -s add | ${lib.getExe cfg.package} -normaliseconf -useconf"
+                  else
+                    "${lib.getExe cfg.package} -genconf"
+                )
+                + " > /run/yggdrasil/yggdrasil.conf"
+              }
+              ${lib.optionalString settingsProvided "rm /run/yggdrasil/yggdrasil-settings.conf"}
+              chown --reference=/run/yggdrasil /run/yggdrasil/yggdrasil.conf
+            '';
+          in
+          "+${script}";
+        ExecStart = "${lib.getExe cfg.package} -useconffile /run/yggdrasil/yggdrasil.conf ${lib.strings.escapeShellArgs cfg.extraArgs}";
+
+        ExecReload = "${lib.getExe' pkgs.coreutils "kill"} -HUP $MAINPID";
+        Restart = "always";
+
+        DynamicUser = true;
+        StateDirectory = "yggdrasil";
+        RuntimeDirectory = "yggdrasil";
+        RuntimeDirectoryMode = "0750";
+        BindReadOnlyPaths = lib.optional cfg.persistentKeys keysPath;
+
+        AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
+        MemoryDenyWriteExecute = true;
+        ProtectControlGroups = true;
+        ProtectHome = "tmpfs";
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @keyring"
+        ];
+      }
+      // (
+        if (cfg.group != null) then
+          {
+            Group = cfg.group;
           }
+        else
+          { }
+      );
+    };
 
-          # start yggdrasil
-          exec ${binYggdrasil} -useconffile /run/yggdrasil/yggdrasil.conf ${lib.strings.escapeShellArgs cfg.extraArgs}
-        '';
-
-        serviceConfig = {
-          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-          Restart = "always";
-
-          DynamicUser = true;
-          StateDirectory = "yggdrasil";
-          RuntimeDirectory = "yggdrasil";
-          RuntimeDirectoryMode = "0750";
-          BindReadOnlyPaths = lib.optional cfg.persistentKeys keysPath;
-          LoadCredential = mkIf configFileProvided "yggdrasil.conf:${cfg.configFile}";
-
-          AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
-          CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
-          MemoryDenyWriteExecute = true;
-          ProtectControlGroups = true;
-          ProtectHome = "tmpfs";
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          SystemCallArchitectures = "native";
-          SystemCallFilter = [
-            "@system-service"
-            "~@privileged @keyring"
-          ];
-        }
-        // (
-          if (cfg.group != null) then
-            {
-              Group = cfg.group;
-            }
-          else
-            { }
-        );
-      };
-
-      networking.dhcpcd.denyInterfaces = cfg.denyDhcpcdInterfaces;
-      networking.firewall.allowedUDPPorts = mkIf cfg.openMulticastPort [ 9001 ];
+    networking.dhcpcd.denyInterfaces = cfg.denyDhcpcdInterfaces;
+    networking.firewall.allowedUDPPorts = lib.mkIf cfg.openMulticastPort [ 9001 ];
 
-      # Make yggdrasilctl available on the command line.
-      environment.systemPackages = [ cfg.package ];
-    }
-  );
+    # Make yggdrasilctl available on the command line.
+    environment.systemPackages = [ cfg.package ];
+  };
   meta = {
     doc = ./yggdrasil.md;
     maintainers = with lib.maintainers; [
