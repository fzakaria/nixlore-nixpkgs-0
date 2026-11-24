From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/fail2ban: test the iptables ban action
Date: Tue, 24 Nov 2026 00:05:23 +0000
Message-ID: <592334.patch.5ad7ab08244d@nixpkgs.nixlore.dev>
In-Reply-To: <592334@nixpkgs.nixlore.dev>
References: <592334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592334/commits/5ad7ab08244df0b43041e4ba7447c21588cd5d6b
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test only covered nftables. Add a second server that uses the default iptables firewall and the iptables-multiport ban action, and run the same ban and unban checks against both servers.

Assisted-By: Claude Code Opus 5.5
---
 nixos/tests/fail2ban.nix | 50 +++++++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 2e2accb04e88..a957ac94bcf1 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -1,16 +1,23 @@
 { pkgs, ... }:
-{
-  name = "fail2ban";
-
-  nodes.machine = { ... }: {
+let
+  fail2banWithSsh = {
     services.fail2ban = {
       enable = true;
       bantime-increment.enable = true;
     };
     services.openssh.enable = true;
+  };
+in
+{
+  name = "fail2ban";
+
+  nodes.machine = {
+    imports = [ fail2banWithSsh ];
     networking.nftables.enable = true;
   };
 
+  nodes.machineIptables = fail2banWithSsh;
+
   nodes.client = { pkgs, ... }: {
     environment.systemPackages = [
       pkgs.sshpass
@@ -26,10 +33,13 @@
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_unit("fail2ban")
     machine.wait_for_unit("sshd")
+    machineIptables.wait_for_unit("fail2ban")
+    machineIptables.wait_for_unit("sshd")
     client.wait_for_unit("multi-user.target")
 
     client_addr = "2001:db8:1::1"
     machine_addr = "2001:db8:1::2"
+    machine_iptables_addr = "2001:db8:1::3"
 
     # Verify that querying the version works
     clientVersion = machine.succeed("fail2ban-client -V").rstrip()
@@ -43,21 +53,29 @@
     # Verify that fail2ban-client can communicate with the server
     machine.succeed("fail2ban-client ping")
 
-    # Verify there is not ban and the port is reachable from the client.
-    machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
-    client.succeed(f"nc -w3 -z {machine_addr} 22")
+    def assert_ssh_ban_and_unban(server, server_addr):
+        # Verify there is not ban and the port is reachable from the client.
+        server.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
+        client.succeed(f"nc -w3 -z {server_addr} 22")
+
+        # Cause authentication failure log entries (detach second command since ban may cause timeout).
+        client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {server_addr}")
+        client.execute(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {server_addr} >&2 &")
+
+        # Verify there is a ban and the port is unreachable from the client.
+        server.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
+        client.fail(f"nc -w3 -z {server_addr} 22")
 
-    # Cause authentication failure log entries (detach second command since ban may cause timeout).
-    client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
-    client.execute(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr} >&2 &")
+        # Verify that unbanning works
+        server.succeed(f"fail2ban-client unban {client_addr}")
+        client.succeed(f"nc -w3 -z {server_addr} 22")
 
-    # Verify there is a ban and the port is unreachable from the client.
-    machine.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
-    client.fail(f"nc -w3 -z {machine_addr} 22")
+    with subtest("nftables ban action"):
+        assert_ssh_ban_and_unban(machine, machine_addr)
 
-    # Verify that unbanning works
-    machine.succeed(f"fail2ban-client unban {client_addr}")
-    client.succeed(f"nc -w3 -z {machine_addr} 22")
+    with subtest("iptables ban action"):
+        assert_ssh_ban_and_unban(machineIptables, machine_iptables_addr)
+        machineIptables.succeed("ip6tables -S | grep -q f2b-sshd")
 
     # Verify that fail2ban-regex works
     regex = r"^matching log entry: <HOST>$"
