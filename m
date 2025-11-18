From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nemorosa: init service
Date: Tue, 18 Nov 2025 19:09:25 +0000
Message-ID: <462968.patch.f00abc949432@nixpkgs.nixlore.dev>
In-Reply-To: <462968@nixpkgs.nixlore.dev>
References: <462968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462968/commits/f00abc949432294d390f6ba7988bc7eab5fc061b
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/torrent/nemorosa.nix   | 185 ++++++++++++++++++
 3 files changed, 188 insertions(+)
 create mode 100644 nixos/modules/services/torrent/nemorosa.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 9d4f926dc718..dcd2a11234e3 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -26,6 +26,8 @@
 
 - [DankMaterialShell](https://danklinux.com), a complete desktop shell for Wayland compositors built with Quickshell. Available as [programs.dms-shell](#opt-programs.dms-shell.enable).
 
+- [nemorosa](https://github.com/KyokoMiki/nemorosa), cross-seeding tool specifically designed for Gazelle-based music trackers. Available as [services.nemorosa](#opt-services.nemorosa.enable).
+
 - [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
 
 - [dsearch](https://github.com/AvengeMedia/danksearch), a fast filesystem search service with fuzzy matching. Available as [programs.dsearch](#opt-programs.dsearch.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 953444abe586..7787c38b4d04 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1551,6 +1551,7 @@
   ./services/torrent/flexget.nix
   ./services/torrent/flood.nix
   ./services/torrent/magnetico.nix
+  ./services/torrent/nemorosa.nix
   ./services/torrent/opentracker.nix
   ./services/torrent/peerflix.nix
   ./services/torrent/qbittorrent.nix
diff --git a/nixos/modules/services/torrent/nemorosa.nix b/nixos/modules/services/torrent/nemorosa.nix
new file mode 100644
index 000000000000..f18a980f9405
--- /dev/null
+++ b/nixos/modules/services/torrent/nemorosa.nix
@@ -0,0 +1,185 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  maintainers,
+  ...
+}:
+let
+  cfg = config.services.nemorosa;
+
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+  inherit (lib.types)
+    port
+    str
+    submodule
+    ;
+
+  settingsFormat = pkgs.formats.yaml { };
+  stateDir = "/var/lib/nemorosa";
+  configPath = "${stateDir}/config.yaml";
+  # YAML is a JSON superset
+  secretsReplacement = utils.genJqSecretsReplacement {
+    loadCredential = true;
+  } cfg.settings configPath;
+in
+{
+  options.services.nemorosa = {
+    enable = mkEnableOption "nemorosa";
+
+    package = mkPackageOption pkgs "nemorosa" { };
+
+    user = mkOption {
+      type = str;
+      default = "nemorosa";
+      description = "User to run nemorosa as.";
+    };
+
+    group = mkOption {
+      type = str;
+      default = "nemorosa";
+      description = "Group to run nemorosa as.";
+    };
+
+    settings = mkOption {
+      description = ''
+        Configuration options for nemorosa.
+        See [the nemorosa documentation](https://github.com/KyokoMiki/nemorosa/wiki/Configuration)
+        for all configuration options.
+
+        The configuration is processed using [utils.genJqSecretsReplacement](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/utils.nix#L232-L331) to handle secret substitution.
+        Use this for sensitive configuration options.
+      '';
+      default = { };
+      example = {
+        linking = {
+          enable_linking = true;
+          link_dirs = [ "/mnt/some/folder" ];
+        };
+        downloader = {
+          client = {
+            _secret = "/run/secrets/torrent-client-url";
+          };
+        };
+        target_site = [
+          {
+            server = "https://someurl.com";
+            api_key = {
+              _secret = "/run/secrets/someurl_api-key";
+            };
+          }
+        ];
+      };
+      type = submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          server = mkOption {
+            default = { };
+            description = "Web server configuration";
+            type = submodule {
+              freeformType = settingsFormat.type;
+              options = {
+                host = mkOption {
+                  type = str;
+                  default = "127.0.0.1";
+                  description = "Host address the nemorosa daemon listens on.";
+                };
+                port = mkOption {
+                  type = port;
+                  default = 8256;
+                  description = "Port the nemorosa daemon listens on.";
+                };
+              };
+            };
+          };
+        };
+      };
+    };
+  };
+
+  config = mkIf (cfg.enable) {
+    systemd = {
+      services.nemorosa = {
+        description = "nemorosa";
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        preStart = secretsReplacement.script;
+
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          # On partial matches the torrent client also needs to write to the
+          # link_dirs. With default 755/644 permissions this is not possible,
+          # unless the user is the same as the torrent client user.
+          UMask = mkIf (cfg.user == "nemorosa") "0002";
+          StateDirectory = "nemorosa";
+          LoadCredential = secretsReplacement.credentials;
+
+          ExecStart = "${getExe cfg.package} --server --config ${configPath}";
+
+          SocketBindDeny = "any";
+          SocketBindAllow = cfg.settings.server.port;
+
+          # Based the qbittorrent hardening settings
+          CapabilityBoundingSet = "";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateNetwork = false;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = "yes";
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "full";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [ "@system-service" ];
+        };
+      };
+    };
+
+    users = {
+      users = mkIf (cfg.user == "nemorosa") {
+        nemorosa = {
+          group = cfg.group;
+          description = "nemorosa user";
+          isSystemUser = true;
+          home = stateDir;
+        };
+      };
+
+      groups = mkIf (cfg.group == "nemorosa") {
+        nemorosa = { };
+      };
+    };
+  };
+
+  meta.maintainers = with maintainers; [ undefined-landmark ];
+}
