From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.fail2ban: improve tests
Date: Thu, 20 Aug 2026 20:50:01 +0000
Message-ID: <554816.patch.4ac79832706c@nixpkgs.nixlore.dev>
In-Reply-To: <554816@nixpkgs.nixlore.dev>
References: <554816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554816/commits/4ac79832706c1828d27930e4ac275babb4b5f547
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fix ban sometimes resulting in timeouts
- test version reporting
- explicitly test for connection between server and client
- test unbanning
- test `fail2ban-regex` executable
- test socket activation
---
 nixos/tests/fail2ban.nix | 35 ++++++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/fail2ban.nix b/nixos/tests/fail2ban.nix
index 97e5b4edaeab..934319a3939a 100644
--- a/nixos/tests/fail2ban.nix
+++ b/nixos/tests/fail2ban.nix
@@ -2,7 +2,7 @@
 {
   name = "fail2ban";
 
-  nodes.machine = _: {
+  nodes.machine = { ... }: {
     services.fail2ban = {
       enable = true;
       bantime-increment.enable = true;
@@ -11,7 +11,7 @@
     networking.nftables.enable = true;
   };
 
-  nodes.client = _: {
+  nodes.client = { pkgs, ... }: {
     environment.systemPackages = [
       pkgs.sshpass
       pkgs.netcat
@@ -31,16 +31,41 @@
     client_addr = "2001:db8:1::1"
     machine_addr = "2001:db8:1::2"
 
+    # Verify that querying the version works
+    clientVersion = machine.succeed("fail2ban-client -V").rstrip()
+    t.assertEqual(clientVersion, "${pkgs.fail2ban.version}")
+    serverVersion = machine.succeed("fail2ban-server -V").rstrip()
+    t.assertEqual(serverVersion, "${pkgs.fail2ban.version}")
+
+    # Verify that fail2ban-client can communicate with the server
+    machine.succeed("fail2ban-client ping")
+
     # Verify there is not ban and the port is reachable from the client.
     machine.succeed(f"test 0 -eq $(fail2ban-client get sshd banned {client_addr})")
     client.succeed(f"nc -w3 -z {machine_addr} 22")
 
-    # Cause authentication failure log entries.
-    for _ in range(2):
-      client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
+    # Cause authentication failure log entries (detach second command since ban may cause timeout).
+    client.fail(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr}")
+    client.execute(f"sshpass -p 'wrongpassword' ssh -o StrictHostKeyChecking=no {machine_addr} >&2 &")
 
     # Verify there is a ban and the port is unreachable from the client.
     machine.wait_until_succeeds(f"test 1 -eq $(fail2ban-client get sshd banned {client_addr})")
     client.fail(f"nc -w3 -z {machine_addr} 22")
+
+    # Verify that unbanning works
+    machine.succeed(f"fail2ban-client unban {client_addr}")
+    client.succeed(f"nc -w3 -z {machine_addr} 22")
+
+    # Verify that fail2ban-regex works
+    regex = r"^matching log entry: <HOST>$"
+    line = "matching log entry: 1.2.3.4"
+    matches = machine.succeed(f"fail2ban-regex -o matches '{line}' '{regex}'")
+    t.assertIn(line, matches)
+
+    # Verify that socket activation works
+    machine.succeed("systemctl stop fail2ban.service")
+    machine.fail("systemctl --quiet is-active fail2ban.service")
+    machine.succeed("fail2ban-client ping")
+    machine.succeed("systemctl --quiet is-active fail2ban.service")
   '';
 }
