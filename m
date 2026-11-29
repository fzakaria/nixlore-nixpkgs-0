From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/clash-nyanpasu: init module
Date: Sun, 29 Nov 2026 12:15:37 +0000
Message-ID: <595008.patch.216c72ed6409@nixpkgs.nixlore.dev>
In-Reply-To: <595008@nixpkgs.nixlore.dev>
References: <595008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595008/commits/216c72ed6409db099591b62e04e14f67323f04da
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129121537.KU-_PsBFx-NWro9CBKRWTK6ShQcRVfupuXVZT2PcKsU@z>

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/clash-nyanpasu.nix    | 136 ++++++++++++++++++
 2 files changed, 137 insertions(+)
 create mode 100644 nixos/modules/services/networking/clash-nyanpasu.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..09b1f9cb36b5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1216,6 +1216,7 @@
   ./services/networking/cgit.nix
   ./services/networking/chisel-server.nix
   ./services/networking/cjdns.nix
+  ./services/networking/clash-nyanpasu.nix
   ./services/networking/clatd.nix
   ./services/networking/cloudflare-ddns.nix
   ./services/networking/cloudflare-dyndns.nix
diff --git a/nixos/modules/services/networking/clash-nyanpasu.nix b/nixos/modules/services/networking/clash-nyanpasu.nix
new file mode 100644
index 000000000000..0036ee0e94ef
--- /dev/null
+++ b/nixos/modules/services/networking/clash-nyanpasu.nix
@@ -0,0 +1,136 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+{
+  options.services.clash-nyanpasu = {
+    enable = lib.mkEnableOption "Clash Nyanpasu and its privileged core service";
+    package = lib.mkPackageOption pkgs "clash-nyanpasu" { };
+
+    user = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "alice";
+      description = ''
+        The desktop account declared in `users.users` whose Clash Nyanpasu
+        data and configuration the service manages. The account joins the
+        `nyanpasu` group. Trust members of that group with root access because
+        the service can run cores from the desktop user's data directory.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Absolute path to the desktop application's data directory.
+        Defaults to `~/.local/share/clash-nyanpasu` for the configured user.
+        Set this to match the application if it uses a custom XDG data directory.
+      '';
+    };
+
+    configDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Absolute path to the desktop application's configuration directory.
+        Defaults to `~/.config/clash-nyanpasu` for the configured user.
+        Set this to match the application if it uses a custom XDG config directory.
+      '';
+    };
+
+    localIpcPolicy = lib.mkOption {
+      type = lib.types.enum [
+        "disable"
+        "prefer"
+        "force"
+      ];
+      default = "disable";
+      description = "Whether the service uses local IPC for the core's control plane.";
+    };
+  };
+
+  config =
+    let
+      cfg = config.services.clash-nyanpasu;
+      home = config.users.users.${cfg.user}.home;
+      dataDir =
+        if cfg.dataDir == null then "${home}/.local/share/clash-nyanpasu" else toString cfg.dataDir;
+      configDir =
+        if cfg.configDir == null then "${home}/.config/clash-nyanpasu" else toString cfg.configDir;
+    in
+    lib.mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = cfg.user != null && cfg.user != "root" && builtins.hasAttr cfg.user config.users.users;
+          message = "services.clash-nyanpasu.user must name a non-root account declared in users.users.";
+        }
+      ];
+      environment.systemPackages = [ cfg.package ];
+      users.groups.nyanpasu.members = [ cfg.user ];
+
+      systemd.services.elaina-nyanpasu-service = {
+        description = "Clash Nyanpasu privileged core service";
+        wantedBy = [ "multi-user.target" ];
+
+        unitConfig.RequiresMountsFor =
+          lib.concatMapStringsSep " " (path: lib.replaceStrings [ "%" ] [ "%%" ] (builtins.toJSON path))
+            [
+              dataDir
+              configDir
+            ];
+
+        path = [
+          pkgs.coreutils
+          pkgs.util-linux
+          pkgs.jq
+        ];
+        preStart = ''
+          user=${lib.escapeShellArg cfg.user}
+          runuser -u "$user" -- mkdir -p -- ${
+            lib.escapeShellArgs [
+              dataDir
+              configDir
+            ]
+          }
+
+          # Match FsOwnerBindingStore: canonical data path and the user's primary UID/GID.
+          data_dir=$(realpath -e -- ${lib.escapeShellArg dataDir})
+          uid=$(id -u -- "$user")
+          gid=$(id -g -- "$user")
+
+          tmp="$CONFIGURATION_DIRECTORY/.native-store-owner.tmp"
+          jq -n --arg d "$data_dir" --argjson u "$uid" --argjson g "$gid" \
+            '{data_dir: $d, owner: {uid: $u, gid: $g}}' > "$tmp"
+          mv -fT -- "$tmp" "$CONFIGURATION_DIRECTORY/native-store-owner.json"
+        '';
+
+        serviceConfig = {
+          User = "root";
+          Group = "root";
+          StateDirectory = "nyanpasu-service";
+          ConfigurationDirectory = "nyanpasu-service";
+          WorkingDirectory = "/var/lib/nyanpasu-service";
+          ExecStart = utils.escapeSystemdExecArgs [
+            "${cfg.package}/bin/nyanpasu-service"
+            "server"
+            "--nyanpasu-data-dir"
+            dataDir
+            "--nyanpasu-config-dir"
+            configDir
+            "--nyanpasu-app-dir"
+            "${cfg.package}/bin"
+            "--local-ipc-policy"
+            cfg.localIpcPolicy
+            "--service"
+          ];
+          Restart = "on-failure";
+        };
+      };
+    };
+
+  meta.maintainers = pkgs.clash-nyanpasu.meta.maintainers;
+}
