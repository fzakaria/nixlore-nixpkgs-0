From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/guix: make default substituter entries mergeable with user values
Date: Sat, 21 Feb 2026 10:48:15 +0000
Message-ID: <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
In-Reply-To: <492722@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722/commits/6bb01e9a0caed817365bc0ec5d055e669792faee
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/services/misc/guix/default.nix  | 459 +++++++++---------
 2 files changed, 238 insertions(+), 223 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2b176b9e6912..bc20b62eb3e0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -469,6 +469,8 @@
 
 - The papra NixOS module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through `services.papra.environment` to enable sandbox passthrough.
 
+- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.substituters.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing options' defaults (like `options.services.guix.substituters.urls.default`) is no longer necessary.
+
 - The `image/repart.nix` module now requires users to explicitly enable its use via `image.repart.enable`.
 
 - `services.selfoss.extraConfig` and `services.selfoss.database` have been removed in favor of the structured [](#opt-services.selfoss.settings) option. When moving the `database` options to `settings`, you should also switch to the upstream naming:
diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
index d631488cb123..9a7e7a50a306 100644
--- a/nixos/modules/services/misc/guix/default.nix
+++ b/nixos/modules/services/misc/guix/default.nix
@@ -141,16 +141,19 @@ in
     substituters = {
       urls = lib.mkOption {
         type = with lib.types; listOf str;
-        default = [
+        default = lib.warn ''
+          Default Guix substituter URLs now have the same priority as
+          user-defined values, which removes the necessity to access
+          `options.services.guix.substituters.urls.default`.
+        '' [ ];
+        defaultText = [
           "https://ci.guix.gnu.org"
           "https://bordeaux.guix.gnu.org"
         ];
-        example = lib.literalExpression ''
-          options.services.guix.substituters.urls.default ++ [
-            "https://guix.example.com"
-            "https://guix.example.org"
-          ]
-        '';
+        example = [
+          "https://guix.example.com"
+          "https://guix.example.org"
+        ];
         description = ''
           A list of substitute servers' URLs for the Guix daemon to download
           substitutes from.
@@ -159,15 +162,14 @@ in
 
       authorizedKeys = lib.mkOption {
         type = with lib.types; listOf path;
-        default = [
-          "${cfg.package}/share/guix/ci.guix.gnu.org.pub"
-          "${cfg.package}/share/guix/bordeaux.guix.gnu.org.pub"
-        ];
-        defaultText = ''
-          The packaged signing keys from {option}`services.guix.package`.
+        defaultText = lib.literalExpression ''
+          [
+            "''${config.services.guix.package}/share/guix/ci.guix.gnu.org.pub"
+            "''${config.services.guix.package}/share/guix/bordeaux.guix.gnu.org.pub"
+          ]
         '';
         example = lib.literalExpression ''
-          options.services.guix.substituters.authorizedKeys.default ++ [
+          [
             (pkgs.fetchurl {
               url = "https://guix.example.com/signing-key.pub";
               hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
@@ -266,228 +268,239 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [ package ];
-
-        users.users = guixBuildUsers cfg.nrBuildUsers;
-        users.groups.${cfg.group} = { };
-
-        # Guix uses Avahi (through guile-avahi) both for the auto-discovering and
-        # advertising substitute servers in the local network.
-        services.avahi.enable = lib.mkDefault true;
-        services.avahi.settings.publish = {
-          disable-publishing = lib.mkDefault false;
-          disable-user-service-publishing = lib.mkDefault false;
-          publish-addresses = lib.mkDefault true;
-        };
+  config = lib.mkMerge [
+    {
+      services.guix.substituters = {
+        urls = [
+          "https://ci.guix.gnu.org"
+          "https://bordeaux.guix.gnu.org"
+        ];
+        authorizedKeys = [
+          "${cfg.package}/share/guix/ci.guix.gnu.org.pub"
+          "${cfg.package}/share/guix/bordeaux.guix.gnu.org.pub"
+        ];
+      };
+    }
 
-        # It's similar to Nix daemon so there's no question whether or not this
-        # should be sandboxed.
-        systemd.services.guix-daemon = {
-          environment = serviceEnv // config.networking.proxy.envVars;
-          serviceConfig = {
-            OOMPolicy = "continue";
-            RemainAfterExit = "yes";
-            Restart = "always";
-            TasksMax = 8192;
-            ExecStart = ''
-              ${lib.getExe' package "guix-daemon"} \
-                --build-users-group=${cfg.group} \
-                ${
-                  lib.optionalString (
-                    cfg.substituters.urls != [ ]
-                  ) "--substitute-urls='${lib.concatStringsSep " " cfg.substituters.urls}'"
-                } \
-                ${lib.escapeShellArgs cfg.extraArgs}
-            '';
-          };
-          unitConfig.RequiresMountsFor = [
-            cfg.storeDir
-            cfg.stateDir
-          ];
-          wantedBy = [ "multi-user.target" ];
-        };
+    (lib.mkIf cfg.enable {
+      environment.systemPackages = [ package ];
 
-        # This is based from Nix daemon socket unit from upstream Nix package.
-        # Guix build daemon has support for systemd-style socket activation.
-        systemd.sockets.guix-daemon = {
-          description = "Guix daemon socket";
-          before = [ "multi-user.target" ];
-          listenStreams = [ "${cfg.stateDir}/guix/daemon-socket/socket" ];
-          unitConfig.RequiresMountsFor = [
-            cfg.storeDir
-            cfg.stateDir
-          ];
-          wantedBy = [ "sockets.target" ];
+      users.users = guixBuildUsers cfg.nrBuildUsers;
+      users.groups.${cfg.group} = { };
+
+      # Guix uses Avahi (through guile-avahi) both for the auto-discovering and
+      # advertising substitute servers in the local network.
+      services.avahi.enable = lib.mkDefault true;
+      services.avahi.settings.publish = {
+        disable-publishing = lib.mkDefault false;
+        disable-user-service-publishing = lib.mkDefault false;
+        publish-addresses = lib.mkDefault true;
+      };
+
+      # It's similar to Nix daemon so there's no question whether or not this
+      # should be sandboxed.
+      systemd.services.guix-daemon = {
+        environment = serviceEnv // config.networking.proxy.envVars;
+        serviceConfig = {
+          OOMPolicy = "continue";
+          RemainAfterExit = "yes";
+          Restart = "always";
+          TasksMax = 8192;
+          ExecStart = ''
+            ${lib.getExe' package "guix-daemon"} \
+              --build-users-group=${cfg.group} \
+              ${
+                lib.optionalString (
+                  cfg.substituters.urls != [ ]
+                ) "--substitute-urls='${lib.concatStringsSep " " cfg.substituters.urls}'"
+              } \
+              ${lib.escapeShellArgs cfg.extraArgs}
+          '';
         };
+        unitConfig.RequiresMountsFor = [
+          cfg.storeDir
+          cfg.stateDir
+        ];
+        wantedBy = [ "multi-user.target" ];
+      };
 
-        systemd.mounts = [
-          {
-            description = "Guix read-only store directory";
-            before = [ "guix-daemon.service" ];
-            what = cfg.storeDir;
-            where = cfg.storeDir;
-            type = "none";
-            options = "bind,ro";
-
-            unitConfig.DefaultDependencies = false;
-            wantedBy = [ "guix-daemon.service" ];
-          }
+      # This is based from Nix daemon socket unit from upstream Nix package.
+      # Guix build daemon has support for systemd-style socket activation.
+      systemd.sockets.guix-daemon = {
+        description = "Guix daemon socket";
+        before = [ "multi-user.target" ];
+        listenStreams = [ "${cfg.stateDir}/guix/daemon-socket/socket" ];
+        unitConfig.RequiresMountsFor = [
+          cfg.storeDir
+          cfg.stateDir
         ];
+        wantedBy = [ "sockets.target" ];
+      };
 
-        # Make transferring files from one store to another easier with the usual
-        # case being of most substitutes from the official Guix CI instance.
-        environment.etc."guix/acl".source = aclFile;
-
-        # Link the usual Guix profiles to the home directory. This is useful in
-        # ephemeral setups where only certain part of the filesystem is
-        # persistent (e.g., "Erase my darlings"-type of setup).
-        system.userActivationScripts.guix-activate-user-profiles.text =
-          let
-            guixProfile = profile: "${cfg.stateDir}/guix/profiles/per-user/\${USER}/${profile}";
-            linkProfile =
-              profile: location:
-              let
-                userProfile = guixProfile profile;
-              in
-              ''
-                [ -d "${userProfile}" ] && ln -sfn "${userProfile}" "${location}"
-              '';
-            linkProfileToPath =
-              acc: profile: location:
-              acc + (linkProfile profile location);
-
-            # This should contain export-only Guix user profiles. The rest of it is
-            # handled manually in the activation script.
-            guixUserProfiles' = lib.attrsets.removeAttrs guixUserProfiles [ "guix-home" ];
-
-            linkExportsScript = lib.foldlAttrs linkProfileToPath "" guixUserProfiles';
-          in
-          ''
-            # Don't export this please! It is only expected to be used for this
-            # activation script and nothing else.
-            XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-$HOME/.config}
-
-            # Linking the usual Guix profiles into the home directory.
-            ${linkExportsScript}
-
-            # Activate all of the default Guix non-exports profiles manually.
-            ${linkProfile "guix-home" "$HOME/.guix-home"}
-            [ -L "$HOME/.guix-home" ] && "$HOME/.guix-home/activate"
-          '';
+      systemd.mounts = [
+        {
+          description = "Guix read-only store directory";
+          before = [ "guix-daemon.service" ];
+          what = cfg.storeDir;
+          where = cfg.storeDir;
+          type = "none";
+          options = "bind,ro";
+
+          unitConfig.DefaultDependencies = false;
+          wantedBy = [ "guix-daemon.service" ];
+        }
+      ];
+
+      # Make transferring files from one store to another easier with the usual
+      # case being of most substitutes from the official Guix CI instance.
+      environment.etc."guix/acl".source = aclFile;
+
+      # Link the usual Guix profiles to the home directory. This is useful in
+      # ephemeral setups where only certain part of the filesystem is
+      # persistent (e.g., "Erase my darlings"-type of setup).
+      system.userActivationScripts.guix-activate-user-profiles.text =
+        let
+          guixProfile = profile: "${cfg.stateDir}/guix/profiles/per-user/\${USER}/${profile}";
+          linkProfile =
+            profile: location:
+            let
+              userProfile = guixProfile profile;
+            in
+            ''
+              [ -d "${userProfile}" ] && ln -sfn "${userProfile}" "${location}"
+            '';
+          linkProfileToPath =
+            acc: profile: location:
+            acc + (linkProfile profile location);
+
+          # This should contain export-only Guix user profiles. The rest of it is
+          # handled manually in the activation script.
+          guixUserProfiles' = lib.attrsets.removeAttrs guixUserProfiles [ "guix-home" ];
+
+          linkExportsScript = lib.foldlAttrs linkProfileToPath "" guixUserProfiles';
+        in
+        ''
+          # Don't export this please! It is only expected to be used for this
+          # activation script and nothing else.
+          XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-$HOME/.config}
+
+          # Linking the usual Guix profiles into the home directory.
+          ${linkExportsScript}
+
+          # Activate all of the default Guix non-exports profiles manually.
+          ${linkProfile "guix-home" "$HOME/.guix-home"}
+          [ -L "$HOME/.guix-home" ] && "$HOME/.guix-home/activate"
+        '';
+
+      # GUIX_LOCPATH is basically LOCPATH but for Guix libc which in turn used by
+      # virtually every Guix-built packages. This is so that Guix-installed
+      # applications wouldn't use incompatible locale data and not touch its host
+      # system.
+      environment.sessionVariables.GUIX_LOCPATH = lib.makeSearchPath "lib/locale" guixProfiles;
+
+      # What Guix profiles export is very similar to Nix profiles so it is
+      # acceptable to list it here. Also, it is more likely that the user would
+      # want to use packages explicitly installed from Guix so we're putting it
+      # first.
+      environment.profiles = lib.mkBefore guixProfiles;
+    })
+
+    (lib.mkIf cfg.publish.enable {
+      systemd.services.guix-publish = {
+        description = "Guix remote store";
+        environment = serviceEnv;
+
+        # Mounts will be required by the daemon service anyways so there's no
+        # need add RequiresMountsFor= or something similar.
+        requires = [ "guix-daemon.service" ];
+        after = [ "guix-daemon.service" ];
+        partOf = [ "guix-daemon.service" ];
+
+        preStart = lib.mkIf cfg.publish.generateKeyPair ''
+          # Generate the keypair if it's missing.
+          [ -f "/etc/guix/signing-key.sec" ] && [ -f "/etc/guix/signing-key.pub" ] || \
+            ${lib.getExe' package "guix"} archive --generate-key || {
+              rm /etc/guix/signing-key.*;
+              ${lib.getExe' package "guix"} archive --generate-key;
+            }
+        '';
 
-        # GUIX_LOCPATH is basically LOCPATH but for Guix libc which in turn used by
-        # virtually every Guix-built packages. This is so that Guix-installed
-        # applications wouldn't use incompatible locale data and not touch its host
-        # system.
-        environment.sessionVariables.GUIX_LOCPATH = lib.makeSearchPath "lib/locale" guixProfiles;
-
-        # What Guix profiles export is very similar to Nix profiles so it is
-        # acceptable to list it here. Also, it is more likely that the user would
-        # want to use packages explicitly installed from Guix so we're putting it
-        # first.
-        environment.profiles = lib.mkBefore guixProfiles;
-      }
-
-      (lib.mkIf cfg.publish.enable {
-        systemd.services.guix-publish = {
-          description = "Guix remote store";
-          environment = serviceEnv;
-
-          # Mounts will be required by the daemon service anyways so there's no
-          # need add RequiresMountsFor= or something similar.
-          requires = [ "guix-daemon.service" ];
-          after = [ "guix-daemon.service" ];
-          partOf = [ "guix-daemon.service" ];
-
-          preStart = lib.mkIf cfg.publish.generateKeyPair ''
-            # Generate the keypair if it's missing.
-            [ -f "/etc/guix/signing-key.sec" ] && [ -f "/etc/guix/signing-key.pub" ] || \
-              ${lib.getExe' package "guix"} archive --generate-key || {
-                rm /etc/guix/signing-key.*;
-                ${lib.getExe' package "guix"} archive --generate-key;
-              }
+        serviceConfig = {
+          Restart = "always";
+          RestartSec = 10;
+
+          ExecStart = ''
+            ${lib.getExe' package "guix"} publish \
+              --user=${cfg.publish.user} --port=${toString cfg.publish.port} \
+              ${lib.escapeShellArgs cfg.publish.extraArgs}
           '';
 
-          serviceConfig = {
-            Restart = "always";
-            RestartSec = 10;
+          ProtectClock = true;
+          ProtectHostname = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          SystemCallFilter = [
+            "@system-service"
+            "@debug"
+            "@setuid"
+          ];
 
-            ExecStart = ''
-              ${lib.getExe' package "guix"} publish \
-                --user=${cfg.publish.user} --port=${toString cfg.publish.port} \
-                ${lib.escapeShellArgs cfg.publish.extraArgs}
-            '';
+          RestrictNamespaces = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
 
-            ProtectClock = true;
-            ProtectHostname = true;
-            ProtectKernelTunables = true;
-            ProtectKernelModules = true;
-            ProtectControlGroups = true;
-            SystemCallFilter = [
-              "@system-service"
-              "@debug"
-              "@setuid"
-            ];
-
-            RestrictNamespaces = true;
-            RestrictAddressFamilies = [
-              "AF_UNIX"
-              "AF_INET"
-              "AF_INET6"
-            ];
-
-            # While the permissions can be set, it is assumed to be taken by Guix
-            # daemon service which it has already done the setup.
-            ConfigurationDirectory = "guix";
-
-            AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
-            CapabilityBoundingSet = [
-              "CAP_NET_BIND_SERVICE"
-              "CAP_SETUID"
-              "CAP_SETGID"
-            ];
-          };
-          wantedBy = [ "multi-user.target" ];
-        };
+          # While the permissions can be set, it is assumed to be taken by Guix
+          # daemon service which it has already done the setup.
+          ConfigurationDirectory = "guix";
 
-        users.users.guix-publish = lib.mkIf (cfg.publish.user == "guix-publish") {
-          description = "Guix publish user";
-          group = config.users.groups.guix-publish.name;
-          isSystemUser = true;
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          CapabilityBoundingSet = [
+            "CAP_NET_BIND_SERVICE"
+            "CAP_SETUID"
+            "CAP_SETGID"
+          ];
         };
-        users.groups.guix-publish = { };
-      })
-
-      (lib.mkIf cfg.gc.enable {
-        # This service should be handled by root to collect all garbage by all
-        # users.
-        systemd.services.guix-gc = {
-          description = "Guix garbage collection";
-          startAt = cfg.gc.dates;
-          serviceConfig = {
-            Type = "oneshot";
-
-            ExecStart = "${lib.getExe' package "guix"} gc ${lib.escapeShellArgs cfg.gc.extraArgs}";
-
-            PrivateDevices = true;
-            PrivateNetwork = true;
-            ProtectControlGroups = true;
-            ProtectHostname = true;
-            ProtectKernelTunables = true;
-            SystemCallFilter = [
-              "@default"
-              "@file-system"
-              "@basic-io"
-              "@system-service"
-            ];
-          };
+        wantedBy = [ "multi-user.target" ];
+      };
+
+      users.users.guix-publish = lib.mkIf (cfg.publish.user == "guix-publish") {
+        description = "Guix publish user";
+        group = config.users.groups.guix-publish.name;
+        isSystemUser = true;
+      };
+      users.groups.guix-publish = { };
+    })
+
+    (lib.mkIf cfg.gc.enable {
+      # This service should be handled by root to collect all garbage by all
+      # users.
+      systemd.services.guix-gc = {
+        description = "Guix garbage collection";
+        startAt = cfg.gc.dates;
+        serviceConfig = {
+          Type = "oneshot";
+
+          ExecStart = "${lib.getExe' package "guix"} gc ${lib.escapeShellArgs cfg.gc.extraArgs}";
+
+          PrivateDevices = true;
+          PrivateNetwork = true;
+          ProtectControlGroups = true;
+          ProtectHostname = true;
+          ProtectKernelTunables = true;
+          SystemCallFilter = [
+            "@default"
+            "@file-system"
+            "@basic-io"
+            "@system-service"
+          ];
         };
+      };
 
-        systemd.timers.guix-gc.timerConfig.Persistent = true;
-      })
-    ]
-  );
+      systemd.timers.guix-gc.timerConfig.Persistent = true;
+    })
+  ];
 }
