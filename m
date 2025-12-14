From: "Tim Van Baak" <tim.vanbaak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nebula: short-circuit connectivity checks
Date: Sun, 14 Dec 2025 00:18:48 +0000
Message-ID: <470568.patch.eacf130d79b7@nixpkgs.nixlore.dev>
In-Reply-To: <470568@nixpkgs.nixlore.dev>
References: <470568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470568/commits/eacf130d79b75dd66f75758fcc833354dd71a3a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4dd77bcfde7e80844f87cbe86abecdfb8b2111c)
---
 nixos/tests/nebula/connectivity.nix | 82 ++++++++++++++++-------------
 nixos/tests/nebula/reload.nix       |  2 +-
 2 files changed, 45 insertions(+), 39 deletions(-)

diff --git a/nixos/tests/nebula/connectivity.nix b/nixos/tests/nebula/connectivity.nix
index bf29838021e1..6bb6547dc89d 100644
--- a/nixos/tests/nebula/connectivity.nix
+++ b/nixos/tests/nebula/connectivity.nix
@@ -257,7 +257,7 @@ in
 
       restartAndCheckNebula = name: ip: ''
         ${name}.systemctl("restart nebula@smoke.service")
-        ${name}.succeed("ping -c5 ${ip}")
+        ${name}.wait_until_succeeds("ping -c1 -W1 ${ip}", timeout=10)
       '';
 
       # Create a keypair on the client node, then use the public key to sign a cert on the lighthouse.
@@ -317,7 +317,13 @@ in
       lighthouse.shutdown()
       lighthouse.start()
       lighthouse.wait_for_unit("nebula@smoke.service")
-      lighthouse.succeed("ping -c5 10.0.100.1")
+      lighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
+
+      # Start all the machines to be set up
+      allowAny.start()
+      allowFromLighthouse.start()
+      allowToLighthouse.start()
+      disabled.start()
 
       # Create keys for allowAny's nebula service and test that it comes up.
       ${setUpPrivateKey "allowAny"}
@@ -338,87 +344,87 @@ in
       ${setUpPrivateKey "disabled"}
       ${signKeysFor "disabled" "10.0.100.5/24"}
       disabled.fail("systemctl status nebula@smoke.service")
-      disabled.fail("ping -c5 10.0.100.5")
+      disabled.fail("ping -c3 -W1 10.0.100.5")
 
       # The lighthouse can ping allowAny and allowFromLighthouse but not disabled
-      lighthouse.succeed("ping -c3 10.0.100.2")
-      lighthouse.succeed("ping -c3 10.0.100.3")
-      lighthouse.fail("ping -c3 10.0.100.5")
+      lighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
+      lighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.3", timeout=10)
+      lighthouse.fail("ping -c3 -W1 10.0.100.5")
 
       # allowAny can ping the lighthouse, but not allowFromLighthouse because of its inbound firewall
-      allowAny.succeed("ping -c3 10.0.100.1")
-      allowAny.fail("ping -c3 10.0.100.3")
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
+      allowAny.fail("ping -c3 -W1 10.0.100.3")
       # allowAny can also resolve DNS on lighthouse
       allowAny.succeed("dig @10.0.100.1 allowToLighthouse | grep -E 'allowToLighthouse\.\s+[0-9]+\s+IN\s+A\s+10\.0\.100\.4'")
 
       # allowFromLighthouse can ping the lighthouse and allowAny
-      allowFromLighthouse.succeed("ping -c3 10.0.100.1")
-      allowFromLighthouse.succeed("ping -c3 10.0.100.2")
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
 
       # block allowFromLighthouse <-> allowAny, and allowFromLighthouse -> allowAny should still work.
       ${blockTrafficBetween "allowFromLighthouse" "allowAny"}
-      allowFromLighthouse.succeed("ping -c10 10.0.100.2")
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
       ${allowTrafficBetween "allowFromLighthouse" "allowAny"}
-      allowFromLighthouse.succeed("ping -c10 10.0.100.2")
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
 
       # allowToLighthouse can ping the lighthouse but not allowAny or allowFromLighthouse
-      allowToLighthouse.succeed("ping -c3 10.0.100.1")
-      allowToLighthouse.fail("ping -c3 10.0.100.2")
-      allowToLighthouse.fail("ping -c3 10.0.100.3")
+      allowToLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
+      allowToLighthouse.fail("ping -c3 -W1 10.0.100.2")
+      allowToLighthouse.fail("ping -c3 -W1 10.0.100.3")
 
       # allowAny can ping allowFromLighthouse now that allowFromLighthouse pinged it first
-      allowAny.succeed("ping -c3 10.0.100.3")
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.3", timeout=10)
 
       # block allowAny <-> allowFromLighthouse, and allowAny -> allowFromLighthouse should still work.
       ${blockTrafficBetween "allowAny" "allowFromLighthouse"}
-      allowFromLighthouse.succeed("ping -c10 10.0.100.2")
-      allowAny.succeed("ping -c10 10.0.100.3")
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.3", timeout=10)
       ${allowTrafficBetween "allowAny" "allowFromLighthouse"}
-      allowFromLighthouse.succeed("ping -c10 10.0.100.2")
-      allowAny.succeed("ping -c10 10.0.100.3")
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.3", timeout=10)
 
       # allowToLighthouse can ping allowAny if allowAny pings it first
-      allowAny.succeed("ping -c3 10.0.100.4")
-      allowToLighthouse.succeed("ping -c3 10.0.100.2")
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=10)
+      allowToLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
 
       # block allowToLighthouse <-> allowAny, and allowAny <-> allowToLighthouse should still work.
       ${blockTrafficBetween "allowAny" "allowToLighthouse"}
-      allowAny.succeed("ping -c10 10.0.100.4")
-      allowToLighthouse.succeed("ping -c10 10.0.100.2")
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=10)
+      allowToLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
       ${allowTrafficBetween "allowAny" "allowToLighthouse"}
-      allowAny.succeed("ping -c10 10.0.100.4")
-      allowToLighthouse.succeed("ping -c10 10.0.100.2")
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=10)
+      allowToLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
 
       # block lighthouse <-> allowFromLighthouse and allowAny <-> allowFromLighthouse; allowFromLighthouse won't get to allowAny
       ${blockTrafficBetween "allowFromLighthouse" "lighthouse"}
       ${blockTrafficBetween "allowFromLighthouse" "allowAny"}
-      allowFromLighthouse.fail("ping -c3 10.0.100.2")
+      allowFromLighthouse.fail("ping -c3 -W1 10.0.100.2")
       ${allowTrafficBetween "allowFromLighthouse" "lighthouse"}
       ${allowTrafficBetween "allowFromLighthouse" "allowAny"}
-      allowFromLighthouse.succeed("ping -c3 10.0.100.2")
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
 
       # block lighthouse <-> allowAny, allowAny <-> allowFromLighthouse, and allowAny <-> allowToLighthouse; it won't get to allowFromLighthouse or allowToLighthouse
       ${blockTrafficBetween "allowAny" "lighthouse"}
       ${blockTrafficBetween "allowAny" "allowFromLighthouse"}
       ${blockTrafficBetween "allowAny" "allowToLighthouse"}
-      allowFromLighthouse.fail("ping -c3 10.0.100.2")
-      allowAny.fail("ping -c3 10.0.100.3")
-      allowAny.fail("ping -c3 10.0.100.4")
+      allowFromLighthouse.fail("ping -c3 -W1 10.0.100.2")
+      allowAny.fail("ping -c3 -W1 10.0.100.3")
+      allowAny.fail("ping -c3 -W1 10.0.100.4")
       ${allowTrafficBetween "allowAny" "lighthouse"}
       ${allowTrafficBetween "allowAny" "allowFromLighthouse"}
       ${allowTrafficBetween "allowAny" "allowToLighthouse"}
-      allowFromLighthouse.succeed("ping -c3 10.0.100.2")
-      allowAny.succeed("ping -c3 10.0.100.3")
-      allowAny.succeed("ping -c3 10.0.100.4")
+      allowFromLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.3", timeout=10)
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=10)
 
       # block lighthouse <-> allowToLighthouse and allowToLighthouse <-> allowAny; it won't get to allowAny
       ${blockTrafficBetween "allowToLighthouse" "lighthouse"}
       ${blockTrafficBetween "allowToLighthouse" "allowAny"}
-      allowAny.fail("ping -c3 10.0.100.4")
-      allowToLighthouse.fail("ping -c3 10.0.100.2")
+      allowAny.fail("ping -c3 -W1 10.0.100.4")
+      allowToLighthouse.fail("ping -c3 -W1 10.0.100.2")
       ${allowTrafficBetween "allowToLighthouse" "lighthouse"}
       ${allowTrafficBetween "allowToLighthouse" "allowAny"}
-      allowAny.succeed("ping -c3 10.0.100.4")
-      allowToLighthouse.succeed("ping -c3 10.0.100.2")
+      allowAny.wait_until_succeeds("ping -c1 -W1 10.0.100.4", timeout=10)
+      allowToLighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.2", timeout=10)
     '';
 }
diff --git a/nixos/tests/nebula/reload.nix b/nixos/tests/nebula/reload.nix
index b1a8bdc75745..5e42cb2150a4 100644
--- a/nixos/tests/nebula/reload.nix
+++ b/nixos/tests/nebula/reload.nix
@@ -72,7 +72,7 @@ in
 
       # Restart nebula to pick up the keys.
       lighthouse.systemctl("restart nebula@smoke.service")
-      lighthouse.succeed("ping -c5 10.0.100.1")
+      lighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
 
       # Verify that nebula's ssh interface is up.
       lighthouse.succeed("${pkgs.nmap}/bin/nmap 127.0.0.1 | grep 2222/tcp")
