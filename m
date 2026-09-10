From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/tcpcrypt: init
Date: Thu, 10 Sep 2026 12:35:30 +0000
Message-ID: <561903.patch.50d269a04286@nixpkgs.nixlore.dev>
In-Reply-To: <561903@nixpkgs.nixlore.dev>
References: <561903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561903/commits/50d269a04286a62bdef1fa601991b9439e889e27
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |   1 +
 nixos/tests/tcpcrypt.nix             | 111 +++++++++++++++++++++++++++
 pkgs/by-name/tc/tcpcrypt/package.nix |   3 +
 3 files changed, 115 insertions(+)
 create mode 100644 nixos/tests/tcpcrypt.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e7276e362108..bc6d862d3033 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1873,6 +1873,7 @@ in
   taskchampion-sync-server = runTest ./taskchampion-sync-server.nix;
   taskserver = runTest ./taskserver.nix;
   tayga = runTest ./tayga.nix;
+  tcpcrypt = runTest ./tcpcrypt.nix;
   tdarr = runTest ./tdarr.nix;
   technitium-dns-server = runTest ./technitium-dns-server.nix;
   teeworlds = runTest ./teeworlds.nix;
diff --git a/nixos/tests/tcpcrypt.nix b/nixos/tests/tcpcrypt.nix
new file mode 100644
index 000000000000..97d6ac1a4c19
--- /dev/null
+++ b/nixos/tests/tcpcrypt.nix
@@ -0,0 +1,111 @@
+{ lib, ... }:
+{
+  name = "tcpcrypt";
+  meta.maintainers = [ lib.maintainers.h7x4 ];
+
+  nodes = {
+    server =
+      {
+        config,
+        pkgs,
+        lib,
+        ...
+      }:
+      {
+        networking.tcpcrypt.enable = true;
+        networking.firewall.allowedTCPPorts = map lib.toInt config.systemd.sockets.echo.listenStreams;
+
+        environment.systemPackages = [ pkgs.tcpcrypt ];
+
+        systemd.sockets.echo = {
+          wantedBy = [ "sockets.target" ];
+          listenStreams = [
+            "4242"
+            "4243"
+          ];
+          socketConfig.Accept = true;
+        };
+
+        systemd.services."echo@".serviceConfig = {
+          ExecStart = lib.getExe' pkgs.coreutils "cat";
+          StandardInput = "socket";
+        };
+
+        specialisation.without-tcpcrypt.configuration = {
+          networking.tcpcrypt.enable = lib.mkForce false;
+        };
+      };
+
+    client =
+      { pkgs, ... }:
+      {
+        networking.tcpcrypt.enable = true;
+
+        environment.systemPackages = [
+          pkgs.tcpcrypt
+          pkgs.socat
+        ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      port1 = lib.elemAt nodes.server.systemd.sockets.echo.listenStreams 0;
+      port2 = lib.elemAt nodes.server.systemd.sockets.echo.listenStreams 1;
+    in
+    ''
+      def test_connection(message: str, port: int) -> None:
+          client.succeed("truncate -s 0 /tmp/reply")
+          client.succeed(
+              "systemd-run "
+              "--collect "
+              "--setenv=PATH=/run/current-system/sw/bin "
+              "--property=Type=oneshot "
+              "--no-block "
+              f"socat TCP:server:{port} SYSTEM:'echo {message}; cat > /tmp/reply'"
+          )
+          client.wait_until_succeeds(f"grep -q {message} /tmp/reply")
+
+      def session_id(machine: BaseMachine, port: int) -> str | None:
+          for line in machine.succeed("tcnetstat").splitlines()[1:]:
+              local, foreign, sid = line.split()
+              if local.endswith(f":{port}") or foreign.endswith(f":{port}"):
+                  return sid
+          return None
+
+      start_all()
+
+      server.wait_for_unit("tcpcrypt.service")
+      server.wait_for_unit("echo.socket")
+      client.wait_for_unit("tcpcrypt.service")
+
+      with subtest("Traffic is diverted to tcpcryptd"):
+          for machine in [server, client]:
+              machine.succeed("iptables -t raw -C PREROUTING -j nixos-tcpcrypt")
+              machine.succeed("iptables -t mangle -C POSTROUTING -j nixos-tcpcrypt")
+
+      with subtest("Connection is encrypted"):
+          test_connection("encrypted", ${port1})
+          sid = session_id(client, ${port1})
+          assert sid is not None, "client negotiated no tcpcrypt session"
+          assert len(bytes.fromhex(sid)) > 0
+
+          assert sid == session_id(server, ${port1}), "session ids differ between the two ends"
+
+      with subtest("Firewall rules are removed"):
+          server.succeed(
+              "/run/current-system/specialisation/without-tcpcrypt/bin/switch-to-configuration test"
+          )
+          server.wait_until_fails("systemctl is-active tcpcrypt.service")
+          server.fail("iptables -t raw -C PREROUTING -j nixos-tcpcrypt")
+          server.fail("iptables -t mangle -C POSTROUTING -j nixos-tcpcrypt")
+          server.fail("iptables -t raw -L nixos-tcpcrypt")
+          server.fail("iptables -t mangle -L nixos-tcpcrypt")
+
+      with subtest("Fallback to plaintext"):
+          server.wait_for_unit("echo.socket")
+          test_connection("plaintext", ${port2})
+          assert session_id(client, ${port2}) is None, "client negotiated tcpcrypt with a plain host"
+    '';
+}
diff --git a/pkgs/by-name/tc/tcpcrypt/package.nix b/pkgs/by-name/tc/tcpcrypt/package.nix
index 810c63115c7a..af41fb2ecf10 100644
--- a/pkgs/by-name/tc/tcpcrypt/package.nix
+++ b/pkgs/by-name/tc/tcpcrypt/package.nix
@@ -9,6 +9,7 @@
   libnfnetlink,
   libnetfilter_conntrack,
   libnetfilter_queue,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  passthru.tests.nixos = nixosTests.tcpcrypt;
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     homepage = "http://tcpcrypt.org/";
