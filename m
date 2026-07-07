From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/kea: restore prometheus exporter test
Date: Tue, 07 Jul 2026 21:44:00 +0000
Message-ID: <539389.patch.b908e3e050d7@nixpkgs.nixlore.dev>
In-Reply-To: <539389@nixpkgs.nixlore.dev>
References: <539389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539389/commits/b908e3e050d791a94acd4b472be2ae9bc1e29b4d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kea.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
index e339c4cc7000..ec249f0c7150 100644
--- a/nixos/tests/kea.nix
+++ b/nixos/tests/kea.nix
@@ -110,6 +110,13 @@
             };
           };
         };
+
+        services.prometheus.exporters.kea = {
+          enable = true;
+          controlSocketPaths = [
+            config.services.kea.dhcp4.settings.control-socket.socket-name
+          ];
+        };
       };
 
     nameserver =
@@ -217,5 +224,9 @@
 
       with subtest("DDNS"):
           nameserver.wait_until_succeeds("kdig +short client.lan.nixos.test @10.0.0.2 | grep -q 10.0.0.3")
+
+      with subtest("Prometheus Exporter"):
+        router.log(router.execute("curl 127.0.0.1:9547")[1])
+        router.succeed("curl --silent 127.0.0.1:9547 | grep -qE '^kea_dhcp4_addresses_assigned_total.*1.0$'")
     '';
 }
