From: "ElnuDev" <elnu@elnu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/traggo: init module
Date: Tue, 04 Aug 2026 20:31:41 +0000
Message-ID: <549281.patch.26e1c4eb7a3d@nixpkgs.nixlore.dev>
In-Reply-To: <549281@nixpkgs.nixlore.dev>
References: <549281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549281/commits/26e1c4eb7a3dda5eb4bcefe9d0b47d7984aa2f20
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5, claude-opus-5)
---
 nixos/doc/manual/redirects.json               |   6 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/traggo.md     |  22 +++
 nixos/modules/services/web-apps/traggo.nix    | 125 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/traggo.nix                        |  60 +++++++++
 7 files changed, 217 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/traggo.md
 create mode 100644 nixos/modules/services/web-apps/traggo.nix
 create mode 100644 nixos/tests/traggo.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index d1c6fb11e098..76698d13d3d9 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -208,6 +208,12 @@
   "module-services-tdarr-server-only": [
     "index.html#module-services-tdarr-server-only"
   ],
+  "module-services-traggo": [
+    "index.html#module-services-traggo"
+  ],
+  "module-services-traggo-configuration": [
+    "index.html#module-services-traggo-configuration"
+  ],
   "module-virtualisation-xen": [
     "index.html#module-virtualisation-xen"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5636d1553b88..ebc744bae633 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -28,6 +28,8 @@
 
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
 
+- [traggo](https://traggo.net/), a self-hosted, tag-based time tracking server. Available as [services.traggo](#opt-services.traggo.enable).
+
 - [tap](https://github.com/bluesky-social/indigo/tree/main/cmd/tap), an ATProtocol firehose synchronisation utility. Available as [services.tap](#opt-services.tap.enable).
 
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1f58ba9b39be..d9d8e98ece94 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1823,6 +1823,7 @@
   ./services/web-apps/suwayomi-server.nix
   ./services/web-apps/szurubooru.nix
   ./services/web-apps/tabbyapi.nix
+  ./services/web-apps/traggo.nix
   ./services/web-apps/tranquil-pds.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
diff --git a/nixos/modules/services/web-apps/traggo.md b/nixos/modules/services/web-apps/traggo.md
new file mode 100644
index 000000000000..48053422f737
--- /dev/null
+++ b/nixos/modules/services/web-apps/traggo.md
@@ -0,0 +1,22 @@
+# traggo {#module-services-traggo}
+
+[traggo](https://traggo.net/) is a self-hosted, tag-based time tracking server.
+
+## Configuration {#module-services-traggo-configuration}
+
+```nix
+{
+  services.traggo = {
+    enable = true;
+    environment.TRAGGO_PORT = 8080;
+    environmentFiles = [ "/run/secrets/traggo" ];
+  };
+}
+```
+
+Put secrets such as `TRAGGO_DEFAULT_USER_PASS` in
+{option}`services.traggo.environmentFiles` rather than
+{option}`services.traggo.environment`, since the latter ends up
+world-readable in the Nix store.
+
+See <https://traggo.net/config/> for the full list of settings.
diff --git a/nixos/modules/services/web-apps/traggo.nix b/nixos/modules/services/web-apps/traggo.nix
new file mode 100644
index 000000000000..483edf7f3245
--- /dev/null
+++ b/nixos/modules/services/web-apps/traggo.nix
@@ -0,0 +1,125 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.traggo;
+  port = lib.toInt (toString (cfg.environment.TRAGGO_PORT or 3030));
+in
+{
+  meta.doc = ./traggo.md;
+  meta.maintainers = with lib.maintainers; [ elnudev ];
+
+  options.services.traggo = {
+    enable = lib.mkEnableOption "traggo, a self-hosted, tag-based time tracking server";
+
+    package = lib.mkPackageOption pkgs "traggo" { };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.oneOf [
+          lib.types.str
+          lib.types.int
+        ]
+      );
+      default = { };
+      example = {
+        TRAGGO_PORT = 3030;
+        TRAGGO_LOG_LEVEL = "info";
+        TRAGGO_DEFAULT_USER_NAME = "admin";
+        TRAGGO_DATABASE_DIALECT = "sqlite3";
+        TRAGGO_DATABASE_CONNECTION = "data/traggo.db";
+      };
+      description = ''
+        Config environment variables for traggo, using the names from
+        <https://traggo.net/config/>. The example lists the upstream defaults.
+      '';
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/secrets/traggo" ];
+      description = ''
+        Files containing additional config environment variables for
+        traggo. Secrets such as `TRAGGO_DEFAULT_USER_PASS` should be set
+        here instead of in {option}`services.traggo.environment`.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the traggo port in the firewall. The port is read
+        from `TRAGGO_PORT` in {option}`services.traggo.environment`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ port ];
+
+    systemd.services.traggo = {
+      description = "traggo server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment = lib.mapAttrs (_: toString) cfg.environment;
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        DynamicUser = true;
+        StateDirectory = "traggo";
+        # TRAGGO_DATABASE_CONNECTION defaults to the relative path `data/traggo.db`.
+        WorkingDirectory = "%S/traggo";
+
+        EnvironmentFile = cfg.environmentFiles;
+
+        AmbientCapabilities = lib.optional (port < 1024) "CAP_NET_BIND_SERVICE";
+        # `[ "" ]` clears the bounding set; `[ ]` would leave it unrestricted.
+        CapabilityBoundingSet = if port < 1024 then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        # AmbientCapabilities is ineffective under PrivateUsers.
+        PrivateUsers = port >= 1024;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9eac63329dff..0afa46ca7165 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1783,6 +1783,7 @@ in
   tracee = handleTestOn [ "x86_64-linux" ] ./tracee.nix { };
   traefik = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./traefik.nix;
   trafficserver = runTest ./trafficserver.nix;
+  traggo = runTest ./traggo.nix;
   tranquil-pds = runTest ./tranquil-pds.nix;
   transfer-sh = runTest ./transfer-sh.nix;
   transmission_4 = runTest ./transmission.nix;
diff --git a/nixos/tests/traggo.nix b/nixos/tests/traggo.nix
new file mode 100644
index 000000000000..dc0c5061397e
--- /dev/null
+++ b/nixos/tests/traggo.nix
@@ -0,0 +1,60 @@
+{ lib, ... }:
+{
+  name = "traggo";
+  meta.maintainers = with lib.maintainers; [ elnudev ];
+
+  nodes = {
+    basic.services.traggo.enable = true;
+
+    configured = {
+      environment.etc."traggo-secret".text = "TRAGGO_DEFAULT_USER_PASS=fromfile\n";
+      services.traggo = {
+        enable = true;
+        environment.TRAGGO_PORT = 8080;
+        environmentFiles = [ "/etc/traggo-secret" ];
+      };
+    };
+
+    lowport.services.traggo = {
+      enable = true;
+      environment.TRAGGO_PORT = 80;
+    };
+  };
+
+  testScript = ''
+    import json
+    import shlex
+
+    def gql(port, query):
+        body = shlex.quote(json.dumps({"query": query}))
+        return (
+            "curl -sf -X POST -H 'Content-Type: application/json' "
+            f"-d {body} http://localhost:{port}/graphql"
+        )
+
+    def login(port, user, password):
+        return gql(port, (
+            f'mutation{{login(username:"{user}",pass:"{password}",'
+            'deviceName:"t",type:NoExpiry,cookie:false){token}}'
+        ))
+
+    start_all()
+
+    with subtest("upstream defaults are respected"):
+        basic.wait_for_unit("traggo.service")
+        basic.wait_for_open_port(3030)
+        basic.succeed("test -f /var/lib/traggo/data/traggo.db")
+        basic.succeed("curl -sf http://localhost:3030/ | grep -q '<title>Traggo</title>'")
+        basic.succeed(login(3030, "admin", "admin") + " | grep -q token")
+
+    with subtest("environment and environmentFiles are honored"):
+        configured.wait_for_unit("traggo.service")
+        configured.wait_for_open_port(8080)
+        configured.succeed(login(8080, "admin", "fromfile") + " | grep -q token")
+        configured.fail(login(8080, "admin", "admin") + " | grep -q token")
+
+    with subtest("privileged ports work"):
+        lowport.wait_for_unit("traggo.service")
+        lowport.wait_for_open_port(80)
+  '';
+}
