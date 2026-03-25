From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/prometheus-exporters: Fix storagebox
Date: Wed, 25 Mar 2026 00:01:50 +0000
Message-ID: <503198.patch.54627f2186cd@nixpkgs.nixlore.dev>
In-Reply-To: <503198@nixpkgs.nixlore.dev>
References: <503198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503198/commits/54627f2186cd8b906f752cb4b9a47b5d2a8269b3
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provider tries to access api.hetzner.com on startup which fails in a
NixOS test. Blocking the request on the firewall level allows the
exporter to start and the test to pass.
---
 nixos/tests/prometheus-exporters.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 3a70bd554e1e..bb434aa90fed 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1739,6 +1739,16 @@ let
           enable = true;
           tokenFile = "/tmp/faketoken";
         };
+        metricProvider = {
+          networking = {
+            # The exporter tries to access Hetzner on startup and crashes.
+            # Blocking this on the firewall level allows the exporter to start.
+            extraHosts = "127.0.0.1 api.hetzner.com";
+            firewall.extraCommands = ''
+              iptables -A OUTPUT -p tcp --dport 443 -d 127.0.0.1 -j DROP
+            '';
+          };
+        };
         exporterTest = ''
           succeed(
             'echo faketoken > /tmp/faketoken'
