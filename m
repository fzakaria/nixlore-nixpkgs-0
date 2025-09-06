From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lms: add settings module
Date: Sat, 06 Sep 2025 07:22:04 +0000
Message-ID: <440607.patch.b165468a9a8f@nixpkgs.nixlore.dev>
In-Reply-To: <440607@nixpkgs.nixlore.dev>
References: <440607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440607/commits/b165468a9a8f655d3ae62d94a384d939ee737680
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |   1 +
 nixos/modules/services/audio/lms.nix | 118 +++++++++++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/services/audio/lms.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 93a649314d6a..506bf3d7e7f7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -423,6 +423,7 @@
   ./services/audio/jmusicbot.nix
   ./services/audio/lavalink.nix
   ./services/audio/liquidsoap.nix
+  ./services/audio/lms.nix
   ./services/audio/marytts.nix
   ./services/audio/mopidy.nix
   ./services/audio/mpd.nix
diff --git a/nixos/modules/services/audio/lms.nix b/nixos/modules/services/audio/lms.nix
new file mode 100644
index 000000000000..b506fb88a7ff
--- /dev/null
+++ b/nixos/modules/services/audio/lms.nix
@@ -0,0 +1,118 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  settingsFormat = pkgs.formats.toml { };
+in
+{
+  options = {
+    services.lms = {
+      enable = lib.mkEnableOption "Lightweight Music Server";
+
+      package = lib.mkPackageOption pkgs "lms" { };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+
+          options = {
+            listen-addr = lib.mkOption {
+              default = "127.0.0.1";
+              type = lib.types.str;
+              description = "Host address to run lms";
+            };
+
+            listen-port = lib.mkOption {
+              default = 5082;
+              type = lib.types.port;
+              description = "Port to run lms";
+            };
+
+            working-dir = lib.mkOption {
+              default = "/var/lms";
+              type = lib.types.str;
+              description = "Path to the working directory where the database and other cached files will be written to. This directory will be created by the systemd service.";
+            };
+          };
+        };
+        default = { };
+        example = {
+          listen-addr = "127.0.0.1";
+          listen-port = "5082";
+          working-dir = "/var/lms";
+          log-min-severity = "info";
+        };
+        description = "LMS configurations. For supported keys checkout the default lms.conf file supplied with the package.";
+      };
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to open the TCP port in the firewall";
+      };
+    };
+  };
+
+  config =
+    let
+      cfg = config.services.lms;
+      generateConfig =
+        name: value:
+        let
+          values = lib.mapAttrs (
+            k: v:
+            lib.pipe v [
+              (v: builtins.toString v)
+              (v: builtins.replaceStrings [ "/" ] [ "\\/" ] v)
+            ]
+          ) value;
+
+        in
+        pkgs.callPackage (
+          { runCommand, jq }:
+          runCommand name
+            {
+              preferLocalBuild = true;
+            }
+            ''
+              cp ${pkgs.lms}/share/lms/lms.conf lms.conf
+              ${lib.concatStringsSep "\n" (
+                lib.mapAttrsToList (k: v: ''
+                  sed --in-place -E 's/(${k} = )(")?[a-zA-Z0-9/.]*(")?;/\1\2${builtins.toString v}\3;/' lms.conf
+                '') values
+              )}
+              cp lms.conf $out
+            ''
+        ) { };
+    in
+    lib.mkIf cfg.enable rec {
+
+      users.groups.lms = { };
+      users.users.lms = {
+        group = config.users.groups.lms.name;
+        isSystemUser = true;
+        createHome = true;
+        home = cfg.settings.working-dir;
+      };
+      systemd.packages = with pkgs; [ lms ];
+      systemd.services.lmsd = {
+        enable = true;
+        wantedBy = [ "multi-user.target" ];
+        script = ''
+          ${pkgs.lms}/bin/lms ${generateConfig "lms.conf" cfg.settings}
+        '';
+        serviceConfig = {
+          User = config.users.users.lms.name;
+          Group = config.users.groups.lms.name;
+        };
+      };
+      networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
+        cfg.settings.listen-port
+      ];
+    };
+  meta.maintainers = with lib.maintainers; [ mksafavi ];
+}
