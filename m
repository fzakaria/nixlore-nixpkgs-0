From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/reaction: undo replace `machine.sleep(int)` calls with timedelta
Date: Mon, 26 Oct 2026 17:49:38 +0000
Message-ID: <579314.patch.8202bb3781b5@nixpkgs.nixlore.dev>
In-Reply-To: <579314@nixpkgs.nixlore.dev>
References: <579314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579314/commits/8202bb3781b5c522832e72d09f453efcbc14c057
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: https://github.com/NixOS/nixpkgs/pull/542374 is not merged into stable yet
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/reaction/basic.nix    | 4 +---
 nixos/tests/reaction/firewall.nix | 6 ++----
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/reaction/basic.nix b/nixos/tests/reaction/basic.nix
index 7913f243ed7c..735b164735c2 100644
--- a/nixos/tests/reaction/basic.nix
+++ b/nixos/tests/reaction/basic.nix
@@ -50,8 +50,6 @@
   testScript =
     { nodes, ... }: # py
     ''
-      from datetime import timedelta
-
       # Wait for everything to be ready.
       server.start()
       server.wait_for_unit("multi-user.target")
@@ -80,7 +78,7 @@
         """)
 
       # Verify there is a ban and the port is unreachable from the client.
-      server.sleep(duration=timedelta(seconds=2))
+      server.sleep(2)
       output = server.succeed("reaction show")
       print(output)
       assert client_addr in output, f"client did not get banned, {client_addr}"
diff --git a/nixos/tests/reaction/firewall.nix b/nixos/tests/reaction/firewall.nix
index 28b9e380b4e7..d5ebda7b92df 100644
--- a/nixos/tests/reaction/firewall.nix
+++ b/nixos/tests/reaction/firewall.nix
@@ -30,8 +30,6 @@
 
   testScript = # py
     ''
-      from datetime import timedelta
-
       start_all()
 
       machine.wait_for_unit("multi-user.target")
@@ -40,7 +38,7 @@
 
       def check_reaction_in_iptables(context = ""):
         with subtest("check reaction chain exists"):
-          machine.sleep(duration=timedelta(seconds=3))
+          machine.sleep(3)
           output = machine.succeed("iptables -nvL")
           assert "reaction" in output, f"error: reaction chain missing in iptables, {context}"
 
@@ -62,7 +60,7 @@
 
       with subtest("stop reaction manually and verify chains are cleaned up"):
         machine.succeed("systemctl stop reaction")
-        machine.sleep(duration=timedelta(seconds=3))
+        machine.sleep(3)
         output = machine.succeed("iptables -nvL")
         assert "reaction" not in output, "reaction chain still exists after the service was stopped"
 
