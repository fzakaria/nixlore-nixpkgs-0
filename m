From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/qauld: init module
Date: Tue, 04 Aug 2026 18:51:56 +0000
Message-ID: <549249.patch.96d3bfe82c65@nixpkgs.nixlore.dev>
In-Reply-To: <549249@nixpkgs.nixlore.dev>
References: <549249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549249/commits/96d3bfe82c65e9cf1d906f11308280e131c768cd
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd community-node service with multi-node nixos test (static QUIC
multiaddr, feed delivery, identity after restart).

Assisted-by: Grok Build (xAI Grok 4.6)
---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/qauld.nix | 123 ++++++++++++++++++++
 nixos/tests/all-tests.nix                   |   1 +
 nixos/tests/qauld.nix                       | 112 ++++++++++++++++++
 4 files changed, 237 insertions(+)
 create mode 100644 nixos/modules/services/networking/qauld.nix
 create mode 100644 nixos/tests/qauld.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e9931a91a6b2..da4e7d541603 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1404,6 +1404,7 @@
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
+  ./services/networking/qauld.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
   ./services/networking/r53-ddns.nix
diff --git a/nixos/modules/services/networking/qauld.nix b/nixos/modules/services/networking/qauld.nix
new file mode 100644
index 000000000000..8ab0805f79ef
--- /dev/null
+++ b/nixos/modules/services/networking/qauld.nix
@@ -0,0 +1,123 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.qauld;
+in
+{
+  options.services.qauld = {
+    enable = lib.mkEnableOption "qauld, a headless qaul mesh community node";
+
+    package = lib.mkPackageOption pkgs "qauld" { };
+
+    openFirewall = lib.mkEnableOption "opening the configured UDP/TCP peer port in the firewall";
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9229;
+      description = ''
+        Port for peer connections (libp2p QUIC/TCP).
+        Peers dial with a multiaddr such as `/ip4/<host>/udp/9229/quic-v1`.
+      '';
+    };
+
+    name = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "My Community Node";
+      description = ''
+        Display name for the account created on first start.
+        If null, qauld generates a name with a timestamp.
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/qauld";
+      description = ''
+        State directory (config.yaml, database, keys, control socket).
+        Used as the service working directory.
+        Example control client: `qauld-ctl --dir /var/lib/qauld`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+      allowedUDPPorts = [ cfg.port ];
+    };
+
+    systemd.services.qauld = {
+      description = "qauld mesh community node";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            (lib.getExe cfg.package)
+            "--port"
+            (toString cfg.port)
+          ]
+          ++ lib.optionals (cfg.name != null) [
+            "--name"
+            cfg.name
+          ]
+        );
+        WorkingDirectory = cfg.dataDir;
+        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/qauld") "qauld";
+        DynamicUser = true;
+
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        DeviceAllow = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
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
+          "AF_NETLINK"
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
+        Restart = "on-failure";
+        RestartSec = "5s";
+      };
+    };
+  };
+
+  meta = {
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d37b46f69098..6a4c55a4ece5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1505,6 +1505,7 @@ in
   pulseaudio-tcp = runTest ./pulseaudio-tcp.nix;
   pumpkin = runTest ./pumpkin.nix;
   pykms = runTest ./pykms.nix;
+  qauld = runTest ./qauld.nix;
   qbit-manage = runTest ./qbit-manage.nix;
   qbittorrent = runTest ./qbittorrent.nix;
   qboot = runTestOn [ "x86_64-linux" "i686-linux" ] ./qboot.nix;
diff --git a/nixos/tests/qauld.nix b/nixos/tests/qauld.nix
new file mode 100644
index 000000000000..01bb400d84bc
--- /dev/null
+++ b/nixos/tests/qauld.nix
@@ -0,0 +1,112 @@
+{ lib, ... }:
+
+let
+  peerPort = 9229;
+  aliceIp = "192.168.1.1";
+  bobIp = "192.168.1.2";
+  aliceMultiaddr = "/ip4/${aliceIp}/udp/${toString peerPort}/quic-v1";
+
+  common = {
+    networking.useDHCP = false;
+
+    services.qauld = {
+      enable = true;
+      openFirewall = true;
+      port = peerPort;
+    };
+  };
+in
+{
+  name = "qauld";
+  meta = {
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  nodes = {
+    alice = {
+      imports = [ common ];
+      networking.interfaces.eth1.ipv4.addresses = [
+        {
+          address = aliceIp;
+          prefixLength = 24;
+        }
+      ];
+      services.qauld.name = "alice";
+    };
+
+    bob = {
+      imports = [ common ];
+      networking.interfaces.eth1.ipv4.addresses = [
+        {
+          address = bobIp;
+          prefixLength = 24;
+        }
+      ];
+      services.qauld.name = "bob";
+    };
+  };
+
+  testScript = ''
+    import json
+
+    ctl = "qauld-ctl --dir /var/lib/qauld --timeout 20"
+
+    def wait_daemon(m):
+        m.wait_for_unit("qauld.service")
+        m.wait_until_succeeds("test -S /var/lib/qauld/qauld.sock", timeout=60)
+        m.wait_until_succeeds(
+            "ss -ulnp | grep -q ':${toString peerPort}' || ss -tlnp | grep -q ':${toString peerPort}'",
+            timeout=60,
+        )
+        m.wait_until_succeeds(f"{ctl} --json node info", timeout=60)
+
+    def node_info(m):
+        return json.loads(m.succeed(f"{ctl} --json node info"))
+
+    # Avoid pipefail+SIGPIPE when grepping qauld-ctl JSON.
+    def peer_shell_check(name, node_id):
+        return (
+            "tmp=$(mktemp); "
+            f"{ctl} --json users list >$tmp 2>/dev/null; "
+            f"{ctl} --json users online >>$tmp 2>/dev/null; "
+            f"{ctl} --json router neighbours >>$tmp 2>/dev/null; "
+            f"grep -Eiq '{name}|{node_id}' $tmp; r=$?; "
+            "rm -f $tmp; exit $r"
+        )
+
+    start_all()
+
+    wait_daemon(alice)
+    wait_daemon(bob)
+
+    alice_id = node_info(alice)["node_id"]
+    bob_id = node_info(bob)["node_id"]
+    assert alice_id and bob_id and alice_id != bob_id
+
+    bob.succeed(
+        f"{ctl} connections nodes add "
+        "--address '${aliceMultiaddr}' "
+        "--name alice-hub"
+    )
+    bob.succeed(f"{ctl} --json connections nodes list")
+
+    bob.wait_until_succeeds(peer_shell_check("alice", alice_id), timeout=180)
+    alice.wait_until_succeeds(peer_shell_check("bob", bob_id), timeout=180)
+
+    alice.succeed(f"{ctl} feed send --message 'hello-from-alice'")
+    bob.wait_until_succeeds(
+        "tmp=$(mktemp); "
+        f"{ctl} --json feed list >$tmp 2>/dev/null; "
+        "grep -Fq 'hello-from-alice' $tmp; r=$?; rm -f $tmp; exit $r",
+        timeout=120,
+    )
+
+    alice.succeed("systemctl restart qauld.service")
+    wait_daemon(alice)
+    assert node_info(alice)["node_id"] == alice_id
+    alice.succeed("test -f /var/lib/qauld/config.yaml")
+
+    bob.wait_until_succeeds(peer_shell_check("alice", alice_id), timeout=180)
+  '';
+}
