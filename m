From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nixos/netbird: fix server-management and server-relay tests
Date: Thu, 05 Feb 2026 18:04:11 +0000
Message-ID: <487367.patch.a10f5d699fde@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/a10f5d699fde342496551afd5558874a6602ff5d
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove oidcConfigEndpoint from management test nodes since idp.test
doesn't resolve in the test VM. Check all iptables chains for firewall
rules since NixOS puts them in nixos-fw, not INPUT directly.
---
 nixos/tests/netbird/server-management.nix | 4 ----
 nixos/tests/netbird/server-relay.nix      | 4 ++--
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/netbird/server-management.nix b/nixos/tests/netbird/server-management.nix
index d2562b5d3aab..468bc299ffa0 100644
--- a/nixos/tests/netbird/server-management.nix
+++ b/nixos/tests/netbird/server-management.nix
@@ -18,8 +18,6 @@
         port = 8011;
         metricsPort = 9090;
         logLevel = "DEBUG";
-        oidcConfigEndpoint = "https://idp.test/.well-known/openid-configuration";
-
         settings = {
           # Use a test encryption key
           DataStoreEncryptionKey = "test-encryption-key-for-testing";
@@ -34,7 +32,6 @@
         turnDomain = "turn.test";
         port = 8011;
         metricsPort = 9090;
-        oidcConfigEndpoint = "https://idp.test/.well-known/openid-configuration";
 
         # Configure relay
         relayAddresses = [ "rels://relay.test:443" ];
@@ -59,7 +56,6 @@
         turnDomain = "turn.test";
         port = 8011;
         metricsPort = 9090;
-        oidcConfigEndpoint = "https://idp.test/.well-known/openid-configuration";
 
         store = {
           engine = "postgres";
diff --git a/nixos/tests/netbird/server-relay.nix b/nixos/tests/netbird/server-relay.nix
index 617cae38363f..09b431363d3c 100644
--- a/nixos/tests/netbird/server-relay.nix
+++ b/nixos/tests/netbird/server-relay.nix
@@ -42,7 +42,7 @@
     relay.succeed("test -d /var/lib/netbird-relay")
 
     # Verify firewall is configured (relay port and STUN)
-    relay.succeed("iptables -L INPUT -n | grep -q 8443")
-    relay.succeed("iptables -L INPUT -n | grep -q 3478")
+    relay.succeed("iptables -L -n | grep -q 8443")
+    relay.succeed("iptables -L -n | grep -q 3478")
   '';
 }
