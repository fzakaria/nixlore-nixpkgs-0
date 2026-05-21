From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/bind: rename test helper and switch to lazy VM startup
Date: Thu, 21 May 2026 06:51:37 +0000
Message-ID: <522500.patch.a1466eaf0940@nixpkgs.nixlore.dev>
In-Reply-To: <522500@nixpkgs.nixlore.dev>
References: <522500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522500/commits/a1466eaf0940d88887e50ed7fb66eb2ca31f4687
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- rename run_dns_tests to run_dyn_zone_gen_tests to clarify it only exercises the dynamic zone generation nodes, not all bind tests
- remove start_all() so VMs start lazily on first access rather than all upfront, avoiding unnecessary startup for unrelated subtests

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 nixos/tests/bind.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
index 1131419d7536..c265261bbd63 100644
--- a/nixos/tests/bind.nix
+++ b/nixos/tests/bind.nix
@@ -122,8 +122,6 @@ in
     };
 
   testScript = ''
-    start_all()
-
     with subtest("Bind starts and responds"):
       machine.wait_for_unit("bind.service")
       machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
@@ -132,7 +130,7 @@ in
       machineNonDefaultPort.wait_for_unit("bind.service")
       machineNonDefaultPort.succeed("host -p 9053 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
 
-    def run_dns_tests(node):
+    def run_dyn_zone_gen_tests(node):
         node.wait_for_unit("bind.service")
         node.wait_for_open_port(53)
 
@@ -224,7 +222,7 @@ in
             assert "Host-v6-only.example.com." in ptr_v6_only, "IPv6 PTR failed for Host-v6-only"
 
     # Execute tests against both standalone VMs
-    run_dns_tests(machineDynamicZoneGen)
-    run_dns_tests(machineDynamicZoneGenMutable)
+    run_dyn_zone_gen_tests(machineDynamicZoneGen)
+    run_dyn_zone_gen_tests(machineDynamicZoneGenMutable)
   '';
 }
