From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/prometheus-exporters: Remove workaround for storagox exporter
Date: Fri, 24 Jul 2026 23:08:02 +0000
Message-ID: <545427.patch.4c9fbba869f8@nixpkgs.nixlore.dev>
In-Reply-To: <545427@nixpkgs.nixlore.dev>
References: <545427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545427/commits/4c9fbba869f8bcbe7a66fae9e1d03ca82d2c0a22
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New exporter version has better error handling and can handle being
started without internet access.
---
 nixos/tests/prometheus-exporters.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 990dc02a5ab8..3c1c5dc1d756 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1757,16 +1757,6 @@ let
           enable = true;
           tokenFile = "/tmp/faketoken";
         };
-        metricProvider = {
-          networking = {
-            # The exporter tries to access Hetzner on startup and crashes.
-            # Blocking this on the firewall level allows the exporter to start.
-            extraHosts = "127.0.0.1 api.hetzner.com";
-            firewall.extraCommands = ''
-              iptables -A OUTPUT -p tcp --dport 443 -d 127.0.0.1 -j DROP
-            '';
-          };
-        };
         exporterTest = ''
           succeed(
             'echo faketoken > /tmp/faketoken'
