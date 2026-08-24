From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/kapla: init
Date: Mon, 24 Aug 2026 13:35:53 +0000
Message-ID: <556069.patch.c0e2933ca5fd@nixpkgs.nixlore.dev>
In-Reply-To: <556069@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069/commits/c0e2933ca5fdb659c8cae6dd7bebc0a89e7271d6
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/kapla.nix | 134 ++++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 nixos/modules/services/networking/kapla.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ae8ad38b841e..7702387071f7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1293,6 +1293,7 @@
   ./services/networking/jitsi-videobridge.nix
   ./services/networking/jool.nix
   ./services/networking/jotta-cli.nix
+  ./services/networking/kapla.nix
   ./services/networking/kea.nix
   ./services/networking/keepalived/default.nix
   ./services/networking/keybase.nix
diff --git a/nixos/modules/services/networking/kapla.nix b/nixos/modules/services/networking/kapla.nix
new file mode 100644
index 000000000000..4fee011a8877
--- /dev/null
+++ b/nixos/modules/services/networking/kapla.nix
@@ -0,0 +1,134 @@
+{
+  pkgs,
+  lib,
+  config,
+  utils,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkOption
+    mkIf
+    optionalAttrs
+    optionals
+    types
+    ;
+  cfg = config.services.kapla;
+in
+{
+  meta = {
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  options = {
+    services.kapla = {
+      enable = mkEnableOption "Kapla storage and transport service";
+
+      package = mkOption {
+        description = "Package to use for Kapla.";
+        default = pkgs.ocamlPackages.kapla;
+        defaultText = "pkgs.ocamlPackages.kapla";
+        type = types.package;
+      };
+
+      openFirewall = mkEnableOption "Open the UDP ports for CoAP peers to connect";
+
+      user = mkOption {
+        description = "User the kapla binary should execute under.";
+        type = types.str;
+        default = "kapla";
+        example = "kapla";
+      };
+
+      group = mkOption {
+        description = "Group required to access the kapla socket";
+        type = types.str;
+        default = "kapla";
+        example = "kapla";
+      };
+
+      erisSocket = {
+        path = mkOption {
+          description = "The socket to listen for eris connections on.";
+          type = types.str;
+          default = "/var/lib/kapla/eris.sock";
+          example = "/var/lib/kapla/eris.sock";
+        };
+        setSessionVariable = (mkEnableOption "Expose the eris socket in ERIS_UNIX_SOCKET") // {
+          default = true;
+        };
+      };
+
+      dataDirectory = mkOption {
+        description = "Directory where the ERIS blocks are stored.";
+        type = types.str;
+        default = "/var/lib/kapla";
+        example = "/var/lib/kapla";
+      };
+
+      stateDirectory = mkOption {
+        description = "Directory for kapla's socket and lock files.";
+        type = types.str;
+        default = "/var/lib/kapla";
+        example = "/var/lib/kapla";
+      };
+
+      extraArgs = mkOption {
+        description = "Extra arguments to pass to `kapla serve`.";
+        type = types.listOf types.str;
+        default = [ ];
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.users = optionalAttrs (cfg.user == "kapla") {
+      kapla = {
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = optionalAttrs (cfg.group == "kapla") {
+      kapla = { };
+    };
+
+    networking.firewall.allowedUDPPorts = optionals cfg.openFirewall [
+      5683
+    ];
+
+    environment = {
+      systemPackages = [ cfg.package ];
+      sessionVariables = mkIf cfg.erisSocket.setSessionVariable {
+        ERIS_UNIX_SOCKET = cfg.erisSocket.path;
+      };
+    };
+
+    systemd.services.kapla = {
+      description = "Kapla";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            "${getExe cfg.package}"
+            "serve"
+            "--socket=${cfg.erisSocket.path}"
+            "--data=${cfg.dataDirectory}"
+            "--state=${cfg.stateDirectory}"
+          ]
+          ++ cfg.extraArgs
+        );
+        Type = "simple";
+        Restart = "on-failure";
+        StateDirectory = "kapla";
+      };
+    };
+  };
+}
