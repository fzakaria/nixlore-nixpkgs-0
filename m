From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tests/ax25: loop over peers
Date: Fri, 05 Sep 2025 15:45:36 +0000
Message-ID: <440454.patch.14c0595d8ee3@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454/commits/14c0595d8ee3b9e42e6129f1e186b3e9216259c1
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of explicitly defining each machine combination, lets loop
through the machines in the test.
---
 nixos/tests/ax25.nix | 54 +++++++++++++++++---------------------------
 1 file changed, 21 insertions(+), 33 deletions(-)

diff --git a/nixos/tests/ax25.nix b/nixos/tests/ax25.nix
index 6187fe63f3f9..085cada23d69 100644
--- a/nixos/tests/ax25.nix
+++ b/nixos/tests/ax25.nix
@@ -85,6 +85,22 @@ in
         m.wait_for_unit("axlisten.service")
         m.fail("journalctl -o cat -u axlisten.service | grep -i \"no AX.25 port data configured\"")
 
+      def get_machine(key):
+        the_machines = {m.name: m for m in machines}
+        return the_machines[key]
+
+      def on_air(m):
+        peers = [ machine.name for machine in machines ]
+        peers.remove(m.name)
+        nodeId = m.name[-1]
+        for peer in peers:
+          peerId = peer[-1]
+          targetNode = get_machine(peer)
+          m.sleep(5)
+          m.succeed(f"echo hello | ax25_call ${port} NOCALL-{nodeId} NOCALL-{peerId}")
+          targetNode.sleep(1)
+          targetNode.succeed(f"journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-{nodeId} to NOCALL-{peerId} ctl I00\" | grep hello")
+
       def whos_heard(m):
         peers = [ machine.name for machine in machines ]
         peers.remove(m.name)
@@ -103,40 +119,12 @@ in
       wait_for_machine(node2)
       wait_for_machine(node3)
 
-      # Node 1 -> Node 2
-      node1.succeed("echo hello | ax25_call ${port} NOCALL-1 NOCALL-2")
-      node2.sleep(1)
-      node2.succeed("journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-1 to NOCALL-2 ctl I00\" | grep hello")
-
-      # Node 1 -> Node 3
-      node1.succeed("echo hello | ax25_call ${port} NOCALL-1 NOCALL-3")
-      node3.sleep(1)
-      node3.succeed("journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-1 to NOCALL-3 ctl I00\" | grep hello")
-
-      # Node 2 -> Node 1
-      # must sleep due to previous ax25_call lingering
-      node2.sleep(5)
-      node2.succeed("echo hello | ax25_call ${port} NOCALL-2 NOCALL-1")
-      node1.sleep(1)
-      node1.succeed("journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-2 to NOCALL-1 ctl I00\" | grep hello")
-
-      # Node 2 -> Node 3
-      node2.succeed("echo hello | ax25_call ${port} NOCALL-2 NOCALL-3")
-      node3.sleep(1)
-      node3.succeed("journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-2 to NOCALL-3 ctl I00\" | grep hello")
-
-      # Node 3 -> Node 1
-      # must sleep due to previous ax25_call lingering
-      node3.sleep(5)
-      node3.succeed("echo hello | ax25_call ${port} NOCALL-3 NOCALL-1")
-      node1.sleep(1)
-      node1.succeed("journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-3 to NOCALL-1 ctl I00\" | grep hello")
-
-      # Node 3 -> Node 2
-      node3.succeed("echo hello | ax25_call ${port} NOCALL-3 NOCALL-2")
-      node2.sleep(1)
-      node2.succeed("journalctl -o cat -u axlisten.service | grep -A1 \"NOCALL-3 to NOCALL-2 ctl I00\" | grep hello")
+      # transmit packets
+      on_air(node1)
+      on_air(node2)
+      on_air(node3)
 
+      # did we hear everything
       whos_heard(node1)
       whos_heard(node2)
       whos_heard(node3)
