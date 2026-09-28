From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ceph.tests: comprehensive output
Date: Mon, 28 Sep 2026 11:40:34 +0000
Message-ID: <567843.patch.5115a6def076@nixpkgs.nixlore.dev>
In-Reply-To: <567843@nixpkgs.nixlore.dev>
References: <567843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567843/commits/5115a6def076257d0962d261e3375f29bc2033fa
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make the output much more verbose, but also show the actual errors in the test output if there are any.

Signed-off-by: benaryorg <binary@benary.org>
(cherry picked from commit 08eff661f245e0b315bc338e2e236cfe8864c3e0)
---
 nixos/tests/ceph-multi-node-bluestore.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/ceph-multi-node-bluestore.nix b/nixos/tests/ceph-multi-node-bluestore.nix
index 19e0d0d5e4ac..9f61df41ee35 100644
--- a/nixos/tests/ceph-multi-node-bluestore.nix
+++ b/nixos/tests/ceph-multi-node-bluestore.nix
@@ -56,6 +56,11 @@ let
         monInitialMembers = cfg.monA.name;
       };
       extraConfig = {
+        log_to_syslog = "false";
+        log_to_file = "false";
+        log_to_stderr = "true";
+        debug_rocksdb = "1/5";
+        debug_mgr = "1/5";
         mon_host = "v2:${cfg.monA.ip}:3300 v1:${cfg.monA.ip}:6789";
       };
     }
@@ -442,7 +447,7 @@ let
     dashboard = "http://${cfg.monA.ip}:8080"
 
     monA.wait_for_open_port(8080, addr="${cfg.monA.ip}")
-    monA.wait_until_succeeds(f"curl -q --fail {dashboard}")
+    monA.wait_until_succeeds(f"curl -s --fail {dashboard}")
     monA.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")
 
     # Initialize dashboard creds.
