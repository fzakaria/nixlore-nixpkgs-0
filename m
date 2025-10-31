From: "Jenmin Suen" <jenmin.suen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing-discovery: init module
Date: Fri, 31 Oct 2025 07:37:34 +0000
Message-ID: <457179.patch.0dc0436f7f6d@nixpkgs.nixlore.dev>
In-Reply-To: <457179@nixpkgs.nixlore.dev>
References: <457179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457179/commits/0dc0436f7f6d844f5a5da3e7c58116c59a4f7790
X-GitHub-Login: jmsuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../networking/syncthing-discovery.nix        | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 nixos/modules/services/networking/syncthing-discovery.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f66d92bf6f77..c3b63366d6cd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1372,6 +1372,7 @@
   ./services/networking/supybot.nix
   ./services/networking/suricata/default.nix
   ./services/networking/syncplay.nix
+  ./services/networking/syncthing-discovery.nix
   ./services/networking/syncthing-relay.nix
   ./services/networking/syncthing.nix
   ./services/networking/tailscale-auth.nix
diff --git a/nixos/modules/services/networking/syncthing-discovery.nix b/nixos/modules/services/networking/syncthing-discovery.nix
new file mode 100644
index 000000000000..f83b408e9d09
--- /dev/null
+++ b/nixos/modules/services/networking/syncthing-discovery.nix
@@ -0,0 +1,113 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib) mkOption optional types;
+
+  cfg = config.services.syncthing.discovery;
+
+  dataDirectory = "/var/lib/syncthing-discovery";
+
+  discoveryOptions = [
+    "--db-dir=${dataDirectory}"
+    "--listen=${cfg.listenAddress}:${toString cfg.port}"
+  ]
+  ++ optional (cfg.http) "--http"
+  ++ optional (cfg.cert != null) "--cert=${dataDirectory}/${cfg.cert}"
+  ++ optional (cfg.key != null) "--key=${dataDirectory}/${cfg.key}"
+  ++ cfg.extraOptions;
+in
+{
+  options.services.syncthing.discovery = {
+    enable = lib.mkEnableOption "Syncthing discovery service";
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = if cfg.http then "127.0.0.1" else "0.0.0.0";
+      defaultText = lib.literalExpression ''
+        if config.services.syncthing.discovery.http
+        then "127.0.0.1"
+        else "0.0.0.0"
+      '';
+      example = "1.2.3.4";
+      description = ''
+        Address to listen on for discovery server.
+      '';
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8443;
+      description = ''
+        Port to listen on for discovery server.
+      '';
+    };
+
+    http = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to listen on HTTP (behind an HTTPS proxy).
+      '';
+    };
+
+    cert = mkOption {
+      type = types.nullOr types.str;
+      default = if cfg.http then null else "cert.pem";
+      defaultText = lib.literalExpression ''
+        if config.services.syncthing.discovery.http
+        then null
+        else "/var/lib/syncthing-discovery/cert.pem"
+      '';
+      example = "/path/to/your/cert.pem";
+      description = ''
+        Path to the `cert.pem` file.
+      '';
+    };
+
+    key = mkOption {
+      type = types.nullOr types.str;
+      default = if cfg.http then null else "key.pem";
+      defaultText = lib.literalExpression ''
+        if config.services.syncthing.discovery.http
+        then null
+        else "/var/lib/syncthing-discovery/key.pem"
+      '';
+      example = "/path/to/your/key.pem";
+      description = ''
+        Path to the `key.pem` file.
+      '';
+    };
+
+    extraOptions = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      description = ''
+        Extra command line arguments to pass to stdiscosrv.
+        See <https://docs.syncthing.net/users/stdiscosrv.html>.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.syncthing-discovery = {
+      description = "Syncthing discovery service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        DynamicUser = true;
+        StateDirectory = baseNameOf dataDirectory;
+
+        Restart = "on-failure";
+        ExecStart = "${pkgs.syncthing-discovery}/bin/stdiscosrv ${lib.concatStringsSep " " discoveryOptions}";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ jmsuen ];
+}
