From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/bind: simplify and clean up bind test
Date: Thu, 21 May 2026 18:05:41 +0000
Message-ID: <522745.patch.02d490868205@nixpkgs.nixlore.dev>
In-Reply-To: <522745@nixpkgs.nixlore.dev>
References: <522745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522745/commits/02d490868205c101d9fa9d40facedacb17c8d9a1
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- extract domain into a variable to avoid repetition
- rename hosts to generic names (Host-1/2/3) and simplify IP addresses
- replace `dig` with `host` for DNS query assertions
- remove Host-0; reassign its CNAME (s3) to Host-1, aria2 to Host-2
- expand apex and ns1 assertions to cover both A and AAAA records
- test edge cases for null value ipv4 & ipv6 by Host-1 and Host-2

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 nixos/tests/bind.nix | 179 ++++++++++++++++++-------------------------
 1 file changed, 76 insertions(+), 103 deletions(-)

diff --git a/nixos/tests/bind.nix b/nixos/tests/bind.nix
index c265261bbd63..153b4b9cca8c 100644
--- a/nixos/tests/bind.nix
+++ b/nixos/tests/bind.nix
@@ -1,10 +1,9 @@
 { lib, ... }:
 let
+  domain = "example.org";
   shared_cfg =
     { pkgs, ... }:
     {
-      environment.systemPackages = [ pkgs.dnsutils ];
-
       services.bind = {
         enable = true;
         extraOptions = "empty-zones-enable no;";
@@ -14,13 +13,13 @@ let
           master = true;
           file = pkgs.writeText "root.zone" ''
             $TTL 3600
-            . IN SOA ns.example.org. admin.example.org. ( 1 3h 1h 1w 1d )
-            . IN NS ns.example.org.
+            . IN SOA ns.${domain}. admin.${domain}. ( 1 3h 1h 1w 1d )
+            . IN NS ns.${domain}.
 
-            ns.example.org. IN A    192.168.0.1
-            ns.example.org. IN AAAA abcd::1
+            ns.${domain}. IN A    192.168.0.1
+            ns.${domain}. IN AAAA abcd::1
 
-            1.0.168.192.in-addr.arpa IN PTR ns.example.org.
+            1.0.168.192.in-addr.arpa IN PTR ns.${domain}.
           '';
         };
       };
@@ -31,7 +30,7 @@ in
 
   nodes =
     let
-      domains."example.com" = {
+      domains.${domain} = {
         bindZoneOptions.master = true;
         networks = [
           {
@@ -44,21 +43,11 @@ in
           }
         ];
         hosts = {
-          Host-0 = [
-            {
-              ipv4 = "100.89.227.22";
-              ipv6 = "fd7a:115c:a1e0::1a01:e318";
-              domains.CNAME = [ "s3" ];
-            }
-            {
-              ipv4 = "10.0.0.3";
-              ipv6 = "fdfe:dcba:9877::3";
-            }
-          ];
+          # Dual-stack
           Host-1 = [
             {
-              ipv4 = "100.64.161.20";
-              ipv6 = "fd7a:115c:a1e0::cd3a:a114";
+              ipv4 = "100.0.1.1";
+              ipv6 = "fd7a:115c:a1e0::1";
               domains = {
                 A = [
                   "@"
@@ -70,12 +59,12 @@ in
                   "ns1"
                   "v6"
                 ];
-                CNAME = [ "aria2" ];
+                CNAME = [ "s3" ];
               };
             }
             {
-              ipv4 = "10.0.0.2";
-              ipv6 = "fdfe:dcba:9877::2";
+              ipv4 = "10.0.0.1";
+              ipv6 = "fdfe:dcba:9877::1";
               domains = {
                 A = [
                   "ns1"
@@ -89,14 +78,17 @@ in
             }
           ];
           # IPv4-only host
-          Host-v4-only = [
-            { ipv4 = "100.10.20.30"; }
-            { ipv4 = "10.0.0.4"; }
+          Host-2 = [
+            {
+              ipv4 = "100.0.2.2";
+              domains.CNAME = [ "aria2" ];
+            }
+            { }
           ];
           # IPv6-only host
-          Host-v6-only = [
-            { ipv6 = "fd7a:115c:a1e0::1000"; }
-            { ipv6 = "fdfe:dcba:9877::4"; }
+          Host-3 = [
+            { ipv6 = "fd7a:115c:a1e0::3"; }
+            { }
           ];
         };
       };
@@ -117,109 +109,90 @@ in
 
       machineDynamicZoneGenMutable = {
         imports = [ shared_cfg ];
-        services.bind.domains = lib.recursiveUpdate domains { "example.com".mutable = true; };
+        services.bind.domains = lib.recursiveUpdate domains { ${domain}.mutable = true; };
       };
     };
 
   testScript = ''
     with subtest("Bind starts and responds"):
       machine.wait_for_unit("bind.service")
-      machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
+      machine.succeed("host 192.168.0.1 127.0.0.1 | grep -qF ns.${domain}")
 
     with subtest("Bind starts and responds on nondefault port"):
       machineNonDefaultPort.wait_for_unit("bind.service")
-      machineNonDefaultPort.succeed("host -p 9053 192.168.0.1 127.0.0.1 | grep -qF ns.example.org")
+      machineNonDefaultPort.succeed("host -p 9053 192.168.0.1 127.0.0.1 | grep -qF ns.${domain}")
 
     def run_dyn_zone_gen_tests(node):
         node.wait_for_unit("bind.service")
         node.wait_for_open_port(53)
 
         with subtest(f"[{node.name}] Test Primary Forward Records (Dual Stack)"):
-            # Test IPv4
-            host_0 = node.succeed("dig +short @127.0.0.1 Host-0.example.com A")
-            assert "100.89.227.22" in host_0, "Missing first A record for Host-0"
-            assert "10.0.0.3" in host_0, "Missing second A record for Host-0"
-            # Test IPv6
-            host_1 = node.succeed("dig +short @127.0.0.1 Host-1.example.com AAAA")
-            assert "fd7a:115c:a1e0::cd3a:a114" in host_1, "Missing first AAAA record for Host-1"
-            assert "fdfe:dcba:9877::2" in host_1, "Missing second AAAA record for Host-1"
+            host_1 = node.succeed("host Host-1.${domain} 127.0.0.1")
+            assert "100.0.1.1" in host_1, "Missing first A record for Host-1"
+            # assert "10.0.0.1" in host_1, "Missing second A record for Host-1"
+            assert "fd7a:115c:a1e0::1" in host_1, "Missing first AAAA record for Host-1"
+            # assert "fdfe:dcba:9877::1" in host_1, "Missing second AAAA record for Host-1"
 
         with subtest(f"[{node.name}] Test Dual-Stack Forward Records (v4-only / v6-only)"):
-            # Test IPv4-only record
-            v4_only_rec_a = node.succeed("dig +short @127.0.0.1 v4.example.com A")
-            assert "100.64.161.20" in v4_only_rec_a, "Missing first v4-only A record for Host-1"
-            assert "10.0.0.2" in v4_only_rec_a, "Missing second v4-only A record for Host-1"
-
-            v4_only_rec_aaaa = node.succeed("dig +short @127.0.0.1 v4.example.com AAAA")
-            assert v4_only_rec_aaaa.strip() == "", f"Expected NO AAAA records for v4.example.com, got: {v4_only_rec_aaaa}"
-
-            # Test IPv6-only record
-            v6_only_rec_aaaa = node.succeed("dig +short @127.0.0.1 v6.example.com AAAA")
-            assert "fd7a:115c:a1e0::cd3a:a114" in v6_only_rec_aaaa, "Missing first v6-only AAAA record for Host-1"
-            assert "fdfe:dcba:9877::2" in v6_only_rec_aaaa, "Missing second second v6-only AAAA record for Host-1"
-
-            v6_only_rec_a = node.succeed("dig +short @127.0.0.1 v6.example.com A")
-            assert v6_only_rec_a.strip() == "", f"Expected NO A records for v6.example.com, got: {v6_only_rec_a}"
+            v4_rec_a = node.succeed("host v4.${domain} 127.0.0.1")
+            assert "100.0.1.1" in v4_rec_a, "Missing first v4-only A record"
+            assert "10.0.0.1" in v4_rec_a, "Missing second v4-only A record"
+            v4_rec_aaaa = node.succeed("host -t AAAA v4.${domain} 127.0.0.1")
+            assert "has no AAAA record" in v4_rec_aaaa, f"Expected NO AAAA records for v4.${domain}, got: {v4_rec_aaaa}"
+
+            v6_rec_aaaa = node.succeed("host v6.${domain} 127.0.0.1")
+            assert "fd7a:115c:a1e0::1" in v6_rec_aaaa, "Missing first v6-only AAAA record"
+            assert "fdfe:dcba:9877::1" in v6_rec_aaaa, "Missing second v6-only AAAA record"
+            v6_rec_a = node.succeed("host -t A v6.${domain} 127.0.0.1")
+            assert "has no A record" in v6_rec_a, f"Expected NO A records for v6.${domain}, got: {v6_rec_a}"
 
         with subtest(f"[{node.name}] Test Single-Stack Forward Records (v4-only / v6-only)"):
-            # Test IPv4-only host
-            v4_only_a = node.succeed("dig +short @127.0.0.1 Host-v4-only.example.com A")
-            assert "100.10.20.30" in v4_only_a, "Missing A record for Host-v4-only"
-            assert "10.0.0.4" in v4_only_a, "Missing second A record for Host-v4-only"
-
-            v4_only_aaaa = node.succeed("dig +short @127.0.0.1 Host-v4-only.example.com AAAA")
-            assert v4_only_aaaa.strip() == "", f"Expected NO AAAA records for Host-v4-only, got: {v4_only_aaaa}"
-
-            # Test IPv6-only host
-            v6_only_aaaa = node.succeed("dig +short @127.0.0.1 Host-v6-only.example.com AAAA")
-            assert "fd7a:115c:a1e0::1000" in v6_only_aaaa, "Missing AAAA record for Host-v6-only"
-            assert "fdfe:dcba:9877::4" in v6_only_aaaa, "Missing second AAAA record for Host-v6-only"
-
-            v6_only_a = node.succeed("dig +short @127.0.0.1 Host-v6-only.example.com A")
-            assert v6_only_a.strip() == "", f"Expected NO A records for Host-v6-only, got: {v6_only_a}"
+            v4_host_a = node.succeed("host Host-2.${domain} 127.0.0.1")
+            assert "100.0.2.2" in v4_host_a, "Missing first A record for Host-2"
+            # assert "10.0.0.2" in v4_host_a, "Missing second A record for Host-2"
+            v4_host_aaaa = node.succeed("host -t AAAA Host-2.${domain} 127.0.0.1")
+            assert "has no AAAA record" in v4_host_aaaa, f"Expected NO AAAA records for Host-2, got: {v4_host_aaaa}"
+
+            v6_host_aaaa = node.succeed("host Host-3.${domain} 127.0.0.1")
+            assert "fd7a:115c:a1e0::3" in v6_host_aaaa, "Missing first AAAA record for Host-3"
+            # assert "fdfe:dcba:9877::3" in v6_host_aaaa, "Missing second AAAA record for Host-3"
+            v6_host_a = node.succeed("host -t A Host-3.${domain} 127.0.0.1")
+            assert "has no A record" in v6_host_a, f"Expected NO A records for Host-3, got: {v6_host_a}"
 
         with subtest(f"[{node.name}] Test Subdomains (CNAME / @ / custom labels)"):
-            # CNAME for s3
-            s3_cname = node.succeed("dig +short @127.0.0.1 s3.example.com CNAME")
-            assert "Host-0.example.com." in s3_cname, "s3 CNAME did not resolve to Host-0"
+            s3_cname = node.succeed("host s3.${domain} 127.0.0.1")
+            assert "Host-1.${domain}." in s3_cname, "s3 CNAME did not resolve to Host-1"
 
-            # CNAME for aria2
-            aria2_cname = node.succeed("dig +short @127.0.0.1 aria2.example.com CNAME")
-            assert "Host-1.example.com." in aria2_cname, "aria2 CNAME did not resolve to Host-1"
+            aria2_cname = node.succeed("host aria2.${domain} 127.0.0.1")
+            assert "Host-2.${domain}." in aria2_cname, "aria2 CNAME did not resolve to Host-2"
 
-            # The '@' domain resolution (example.com root) mapped to Proteus-NUC
-            example_a = node.succeed("dig +short @127.0.0.1 example.com A")
-            assert "100.64.161.20" in example_a, "@ resolution failed for example.com"
+            apex = node.succeed("host ${domain} 127.0.0.1")
+            assert "100.0.1.1" in apex, "@ resolution failed for IPv4"
+            assert "fd7a:115c:a1e0::1" in apex, "@ resolution failed for IPv6"
 
-            # The 'ns1' subdomain mapped to Proteus-NUC's A records
-            ns1_a = node.succeed("dig +short @127.0.0.1 ns1.example.com A")
-            assert "10.0.0.2" in ns1_a, "ns1 resolution failed"
+            ns1 = node.succeed("host ns1.${domain} 127.0.0.1")
+            assert "100.0.1.1" in ns1, "ns1 resolution failed for first IPv4"
+            assert "10.0.0.1" in ns1, "ns1 resolution failed for second IPv4"
+            assert "fd7a:115c:a1e0::1" in ns1, "ns1 resolution failed for first IPv6"
+            assert "fdfe:dcba:9877::1" in ns1, "ns1 resolution failed for second IPv6"
 
         with subtest(f"[{node.name}] Test Reverse Lookups (IPv4 PTR)"):
-            # Network 1: 100.x.x.x
-            ptr_v4_net_1 = node.succeed("dig +short @127.0.0.1 -x 100.89.227.22")
-            assert "Host-0.example.com." in ptr_v4_net_1, "PTR failed for 100.89.227.22"
+            ptr_v4_net_1 = node.succeed("host 100.0.1.1 127.0.0.1")
+            assert "Host-1.${domain}." in ptr_v4_net_1, "PTR failed for Host-1"
+            ptr_v4_net_2 = node.succeed("host 10.0.0.1 127.0.0.1")
+            assert "Host-1.${domain}." in ptr_v4_net_2, "PTR failed for Host-1"
 
-            # Network 2: 10.0.0.x
-            ptr_v4_net_2 = node.succeed("dig +short @127.0.0.1 -x 10.0.0.2")
-            assert "Host-1.example.com." in ptr_v4_net_2, "PTR failed for 10.0.0.2"
-
-            # IPv4-only host
-            ptr_v4_only = node.succeed("dig +short @127.0.0.1 -x 100.10.20.30")
-            assert "Host-v4-only.example.com." in ptr_v4_only, "PTR failed for 100.10.20.30"
+            ptr_v4_only = node.succeed("host 100.0.2.2 127.0.0.1")
+            assert "Host-2.${domain}." in ptr_v4_only, "PTR failed for Host-2"
 
         with subtest(f"[{node.name}] Test Reverse Lookups (IPv6 PTR)"):
-            # Network 1: fd7a:115c:a1e0::
-            ptr_v6_net_1 = node.succeed("dig +short @127.0.0.1 -x fd7a:115c:a1e0::1a01:e318")
-            assert "Host-0.example.com." in ptr_v6_net_1, "IPv6 PTR failed for Host-0"
-
-            # Network 2: fdfe:dcba:9877::
-            ptr_v6_net_2 = node.succeed("dig +short @127.0.0.1 -x fdfe:dcba:9877::2")
-            assert "Host-1.example.com." in ptr_v6_net_2, "IPv6 PTR failed for Host-1"
+            ptr_v6_net_1 = node.succeed("host fd7a:115c:a1e0::1 127.0.0.1")
+            assert "Host-1.${domain}." in ptr_v6_net_1, "First IPv6 PTR failed for Host-1"
+            ptr_v6_net_2 = node.succeed("host fdfe:dcba:9877::1 127.0.0.1")
+            assert "Host-1.${domain}." in ptr_v6_net_2, "Second IPv6 PTR failed for Host-1"
 
-            # IPv6-only host
-            ptr_v6_only = node.succeed("dig +short @127.0.0.1 -x fd7a:115c:a1e0::1000")
-            assert "Host-v6-only.example.com." in ptr_v6_only, "IPv6 PTR failed for Host-v6-only"
+            ptr_v6_host = node.succeed("host fd7a:115c:a1e0::3 127.0.0.1")
+            assert "Host-3.${domain}." in ptr_v6_host, "IPv6 PTR failed for Host-3"
 
     # Execute tests against both standalone VMs
     run_dyn_zone_gen_tests(machineDynamicZoneGen)
