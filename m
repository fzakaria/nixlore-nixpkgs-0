From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/networking: test extra loopback addresses
Date: Tue, 10 Nov 2026 17:16:53 +0000
Message-ID: <586264.patch.b146eefb70c4@nixpkgs.nixlore.dev>
In-Reply-To: <586264@nixpkgs.nixlore.dev>
References: <586264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586264/commits/b146eefb70c423fc1e771ad63497508d807029b1
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/networkd-and-scripted.nix      | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index d620e9b230fb..f9025a29f520 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -20,13 +20,33 @@ let
   testCases = {
     loopback = {
       name = "Loopback";
-      nodes.client = clientConfig { };
+      nodes.client = clientConfig {
+        networking.interfaces.lo = {
+          ipv4.addresses = [
+            {
+              address = "10.99.0.1";
+              prefixLength = 32;
+            }
+          ];
+          ipv6.addresses = [
+            {
+              address = "fd00:99::1";
+              prefixLength = 128;
+            }
+          ];
+        };
+      };
       testScript = ''
         start_all()
         client.wait_for_unit("network.target")
+        ${lib.optionalString (!networkd) ''
+          client.require_unit_state("network-addresses-lo.service", "active")
+        ''}
         loopback_addresses = client.succeed("ip addr show lo")
         assert "inet 127.0.0.1/8" in loopback_addresses
         assert "inet6 ::1/128" in loopback_addresses
+        client.wait_until_succeeds("ip addr show lo | grep -q 'inet 10.99.0.1/32'")
+        client.wait_until_succeeds("ip addr show lo | grep -q 'inet6 fd00:99::1/128'")
       '';
     };
     static = {
