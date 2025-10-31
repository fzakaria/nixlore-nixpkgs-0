From: "Jenmin Suen" <jenmin.suen@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing-discovery: init module
Date: Fri, 31 Oct 2025 07:13:40 +0000
Message-ID: <457175.patch.32452b7ed6e4@nixpkgs.nixlore.dev>
In-Reply-To: <457175@nixpkgs.nixlore.dev>
References: <457175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457175/commits/32452b7ed6e441e9d14b090e92f89eee82cd20c7
X-GitHub-Login: jmsuen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../networking/syncthing-discovery.nix        | 97 +++++++++++++++++++
 2 files changed, 98 insertions(+)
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
index 000000000000..cf2f4fe74c3b
--- /dev/null
+++ b/nixos/modules/services/networking/syncthing-discovery.nix
@@ -0,0 +1,97 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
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
+  ###### interface
+
+  options.services.syncthing.discovery = {
+    enable = mkEnableOption "Syncthing discovery service";
+
+    listenAddress = mkOption {
+      type = types.str;
+      default = "";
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
+      default = "cert.pem";
+      description = ''
+        Path to the `cert.pem` file.
+      '';
+    };
+
+    key = mkOption {
+      type = types.nullOr types.str;
+      default = "key.pem";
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
+      '';
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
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
+        ExecStart = "${pkgs.syncthing-discovery}/bin/stdiscosrv ${concatStringsSep " " discoveryOptions}";
+      };
+    };
+  };
+}
