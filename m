From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/legejo: init
Date: Fri, 04 Dec 2026 08:01:56 +0000
Message-ID: <597395.patch.e4d5e7c490f7@nixpkgs.nixlore.dev>
In-Reply-To: <597395@nixpkgs.nixlore.dev>
References: <597395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597395/commits/e4d5e7c490f7b64951f1f8124b26b4936703d9df
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/legejo.nix | 208 +++++++++++++++++++++++++
 1 file changed, 208 insertions(+)
 create mode 100644 nixos/modules/services/misc/legejo.nix

diff --git a/nixos/modules/services/misc/legejo.nix b/nixos/modules/services/misc/legejo.nix
new file mode 100644
index 000000000000..39c1a100dfa0
--- /dev/null
+++ b/nixos/modules/services/misc/legejo.nix
@@ -0,0 +1,208 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.legejo;
+  defaultUser = "legejo";
+in
+{
+  meta.maintainers = [
+    lib.maintainers.quantenzitrone
+  ];
+
+  options.services.legejo = {
+    enable = lib.mkEnableOption "Legejo";
+    package = lib.mkPackageOption pkgs "legejo" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUser;
+      description = ''
+        Legejo will be run under this user.
+
+        If set, you must create this user yourself!
+      '';
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = defaultUser;
+      description = ''
+        Legejo will be run under this group.
+
+        If set, you must create this group yourself!
+      '';
+    };
+
+    ip = lib.mkOption {
+      type = lib.types.str;
+      default = "[::1]";
+      example = "[::]";
+      description = ''
+        The IP Legejo should listen on.
+
+        Overwritten by the `listenStream` option.
+      '';
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9853; # randomly selected
+      description = ''
+        The port legejo should listen on.
+
+        Overwritten by the `listenStream` option.
+      '';
+    };
+    listenStream = lib.mkOption {
+      type = lib.types.str;
+      default = "${cfg.ip}:${toString cfg.port}";
+      defaultText = "\${config.services.webhook.ip}:\${config.services.webhook.port}";
+      example = "/run/webhook/socket";
+      description = ''
+        Specifies an address for the socket listen on.
+        Directly used as `systemd.sockets.webhook.socketConfig.ListenStream`.
+        See the systemd.socket(5) manpage for detailed information about the syntax.
+
+        Overrides the `ip` and `port` options.
+      '';
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      description = ''
+        Environment variables to add to the Legejo systemd service.
+        Used to configure legejo.
+
+        For available configuration options see [the upstream docs](https://github.com/jularboolean/legejo/blob/main/docs/configuration.md#environment-variables)
+        ([permalink](https://github.com/jularboolean/legejo/blob/464447718efa8f5abd058ca266c14cbd1f0d9b99/docs/configuration.md#environment-variables) if original link is broken).
+      '';
+      default = { };
+      example = {
+        LEGEJO_PUBLIC_URL = "https://legejo.example.com";
+      };
+    };
+
+    credentials = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      description = ''
+        Takes the same keys as the `environment` option, but the values are
+        paths on the target system containing the actual config value.
+
+        The configured options are loaded with systemd `LoadCredential` and made
+        aware to Legejo by appending `_FILE` to the environment variable name
+        and pointing it to the resulting systemd `LoadCredential` path.
+      '';
+      default = { };
+      example = {
+        LEGEJO_ADMIN_PASSWORD = "/var/lib/secrets/legejo/admin-password";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions =
+      let
+        duplicateEnv = lib.intersectLists (lib.attrNames cfg.environment) (lib.attrNames cfg.credentials);
+      in
+      [
+        {
+          assertion = duplicateEnv == [ ];
+          message = ''
+            `services.legejo.environment` and `services.legejo.credentials` both set the following options:
+            ${lib.concatStringsSep ", " duplicateEnv}
+          '';
+        }
+      ];
+
+    services.legejo.environment =
+      # not using lib.mkDefault because overwriting this would also require changes to the systemd unit
+      {
+        LEGEJO_ADDR = "sd-listen:*";
+        LEGEJO_DATA_DIR = "/var/lib/legejo";
+      }
+      # not using lib.mkDefault interntionally so nix throws an error if things conflict
+      // lib.flip lib.mapAttrs' cfg.credentials (
+        name: _: {
+          name = "${name}_FILE";
+          value = "%d/${name}";
+        }
+      );
+
+    users.groups = lib.mkIf (cfg.user == defaultUser && cfg.group == defaultUser) {
+      ${defaultUser} = { };
+    };
+    users.users = lib.mkIf (cfg.user == defaultUser) {
+      ${defaultUser} = {
+        isSystemUser = true;
+        group = cfg.group;
+        description = "Webhook daemon user";
+      };
+    };
+
+    systemd.sockets.legejo = {
+      description = "Legejo server socket";
+      socketConfig = {
+        ListenStream = [ cfg.listenStream ];
+        # recommended for ip specific binding (the default)
+        FreeBind = true;
+        # in case unix sockets are used
+        SocketUser = cfg.user;
+        SocketGroup = cfg.group;
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    systemd.services.legejo = {
+      description = "Legejo server";
+      environment = cfg.environment;
+      path = [ pkgs.kepubify ];
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package}";
+        StateDirectory = "legejo";
+        User = cfg.user;
+        Group = cfg.group;
+
+        # credentials
+        LoadCredential = lib.mapAttrsToList (name: value: "${name}:${value}") cfg.credentials;
+
+        # hardening
+        ProtectSystem = "strict";
+        CapabilityBoundingSet = "";
+        RestrictAddressFamilies = "none";
+        SystemCallFilter = [
+          "@system-service"
+          "~@resources @privileged"
+        ];
+        NoNewPrivileges = true;
+        MemoryDenyWriteExecute = true;
+        SystemCallArchitectures = "native";
+        RestrictNamespaces = true;
+        RemoveIPC = true;
+        PrivateNetwork = true;
+        RestrictSUIDSGID = true;
+        ProtectHostname = true;
+        PrivateDevices = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        LockPersonality = true;
+        ProtectKernelTunables = true;
+        ProtectHome = true;
+        RestrictRealtime = true;
+        PrivateTmp = true;
+        UMask = "0077";
+      };
+      confinement = {
+        enable = true;
+        mode = "chroot-only";
+        packages = [ pkgs.kepubify ];
+      };
+    };
+  };
+}
