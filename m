From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/torrserver: init module
Date: Thu, 05 Mar 2026 00:38:49 +0000
Message-ID: <496739.patch.21e771a73b77@nixpkgs.nixlore.dev>
In-Reply-To: <496739@nixpkgs.nixlore.dev>
References: <496739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496739/commits/21e771a73b77e332edd67e2a3d6b286a72b1a402
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/torrent/torrserver.nix | 188 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/torrserver.nix                    |  18 ++
 4 files changed, 208 insertions(+)
 create mode 100644 nixos/modules/services/torrent/torrserver.nix
 create mode 100644 nixos/tests/torrserver.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8ea3e232594a..01141c1793cf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1568,6 +1568,7 @@
   ./services/torrent/rqbit.nix
   ./services/torrent/rtorrent.nix
   ./services/torrent/torrentstream.nix
+  ./services/torrent/torrserver.nix
   ./services/torrent/transmission.nix
   ./services/tracing/tempo.nix
   ./services/ttys/getty.nix
diff --git a/nixos/modules/services/torrent/torrserver.nix b/nixos/modules/services/torrent/torrserver.nix
new file mode 100644
index 000000000000..1f543df01811
--- /dev/null
+++ b/nixos/modules/services/torrent/torrserver.nix
@@ -0,0 +1,188 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.torrserver;
+
+  boolFlag = name: cliName: lib.optional (cfg.${name} or false) cliName;
+  optFlag = name: cliName: lib.optional (cfg.${name} != null) "${cliName}=${toString cfg.${name}}";
+  args =
+    [ ]
+    ++ optFlag "port" "--port"
+    ++ optFlag "ip" "--ip"
+    ++ boolFlag "ssl" "--ssl"
+    ++ optFlag "sslPort" "--sslport"
+    ++ optFlag "sslCert" "--sslcert"
+    ++ optFlag "sslKey" "--sslkey"
+    ++ optFlag "dataDir" "--path"
+    ++ optFlag "logPath" "--logpath"
+    ++ optFlag "webLogPath" "--weblogpath"
+    ++ boolFlag "readOnlyDb" "--rdb"
+    ++ boolFlag "httpAuth" "--httpauth"
+    ++ boolFlag "dontKill" "--dontkill"
+    ++ optFlag "torrentsDir" "--torrentsdir"
+    ++ optFlag "torrentAddr" "--torrentaddr"
+    ++ optFlag "publicIPv4" "--pubipv4"
+    ++ optFlag "publicIPv6" "--pubipv6"
+    ++ boolFlag "allowSearchWithoutAuth" "--searchwa"
+    ++ optFlag "maxStreamSize" "--maxsize"
+    ++ optFlag "telegramToken" "--tg";
+in
+{
+  meta.maintainers = with lib.maintainers; [ r4v3n6101 ];
+
+  options.services.torrserver = {
+    enable = lib.mkEnableOption "Enable TorrServer service";
+
+    package = lib.mkPackageOption pkgs "torrserver" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for the TorrServer port.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8090;
+      description = "Web server HTTP port";
+    };
+
+    ip = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Web server bind address. Null binds to all interfaces";
+    };
+
+    ssl = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable HTTPS for web server";
+    };
+
+    sslPort = lib.mkOption {
+      type = lib.types.nullOr lib.types.port;
+      default = null;
+      description = "HTTPS port. Null uses previous DB value or default 8091";
+    };
+
+    sslCert = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "SSL certificate path. Null generates self-signed cert";
+    };
+
+    sslKey = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "SSL key path. Null generates self-signed key";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Database and configuration directory path";
+    };
+
+    workingDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/torrserver";
+      description = "Working directory for TorrServer";
+    };
+
+    logPath = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Server log file path";
+    };
+
+    webLogPath = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Web access log file path";
+    };
+
+    readOnlyDb = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Start server in read-only database mode";
+    };
+
+    httpAuth = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable HTTP authentication on all requests";
+    };
+
+    dontKill = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Do not terminate server on signal";
+    };
+
+    torrentsDir = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = "Directory to auto-load torrent files from";
+    };
+
+    torrentAddr = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Torrent client address ([IP]:PORT)";
+    };
+
+    publicIPv4 = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Public IPv4 address";
+    };
+
+    publicIPv6 = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Public IPv6 address";
+    };
+
+    allowSearchWithoutAuth = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Allow search without authentication";
+    };
+
+    maxStreamSize = lib.mkOption {
+      type = lib.types.nullOr lib.types.int;
+      default = null;
+      description = "Maximum allowed stream size in bytes";
+    };
+
+    telegramToken = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = "Telegram bot token";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.torrserver = {
+      description = "TorrServer";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} ${lib.concatStringsSep " " args}";
+        WorkingDirectory = cfg.workingDir;
+
+        StateDirectory = "torrserver";
+        StateDirectoryMode = "0755";
+
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 763441391abb..3e050aa67276 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1647,6 +1647,7 @@ in
   tmate-ssh-server = runTest ./tmate-ssh-server.nix;
   tomcat = runTest ./tomcat.nix;
   tor = runTest ./tor.nix;
+  torrserver = runTest ./torrserver.nix;
   tpm-ek = handleTest ./tpm-ek { };
   tpm2 = import ./tpm2 { inherit runTest; };
   traccar = runTest ./traccar.nix;
diff --git a/nixos/tests/torrserver.nix b/nixos/tests/torrserver.nix
new file mode 100644
index 000000000000..28d5b8e4c437
--- /dev/null
+++ b/nixos/tests/torrserver.nix
@@ -0,0 +1,18 @@
+{ ... }:
+{
+  name = "torrserver";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.torrserver = {
+        enable = true;
+        port = 1441;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("torrserver.service")
+    machine.wait_for_open_port(1441)
+  '';
+}
