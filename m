From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/tests/ax25: init mheard checks
Date: Fri, 05 Sep 2025 15:45:35 +0000
Message-ID: <440454.patch.61b6562b1bbe@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454/commits/61b6562b1bbea06a789b4d1eddc211e1594f7f49
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ax25.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/ax25.nix b/nixos/tests/ax25.nix
index abfa003a077e..6187fe63f3f9 100644
--- a/nixos/tests/ax25.nix
+++ b/nixos/tests/ax25.nix
@@ -25,11 +25,16 @@ let
       description = "mocked tnc";
     };
 
-    services.ax25.axlisten = {
-      enable = true;
+    services.ax25 = {
+      axlisten = {
+        enable = true;
+      };
+      mheard = {
+        enable = true;
+      };
     };
 
-    # All mocks radios will connect back to socat-broker on node 1 in order to get
+    # Each mock radio will connect back to socat-broker on node 1 in order to get
     # all messages that are "broadcasted over the ether"
     systemd.services.ax25-mock-hardware = {
       description = "mock AX.25 TNC and Radio";
@@ -80,6 +85,14 @@ in
         m.wait_for_unit("axlisten.service")
         m.fail("journalctl -o cat -u axlisten.service | grep -i \"no AX.25 port data configured\"")
 
+      def whos_heard(m):
+        peers = [ machine.name for machine in machines ]
+        peers.remove(m.name)
+        for peer in peers:
+          peerId = peer[-1]
+          packets = m.succeed(f"mheard | grep -i NOCALL-{peerId}" + " | awk '{ print $3 }'")
+          assert int(packets) == len(peers) * 5
+
       # start the first node since the socat-broker needs to be running
       node1.start()
       node1.wait_for_unit("ax25-mock-ether.service")
@@ -123,5 +136,9 @@ in
       node3.succeed("echo hello | ax25_call ${port} NOCALL-3 NOCALL-2")
       node2.sleep(1)
       node2.succeed("journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-3 to NOCALL-2 ctl I00\" | grep hello")
+
+      whos_heard(node1)
+      whos_heard(node2)
+      whos_heard(node3)
     '';
 }
