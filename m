From: "absintheg" <289622555+absintheg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos-firewall-tool: add tests for close
Date: Fri, 06 Nov 2026 11:50:07 +0000
Message-ID: <583983.patch.37ec468b63e4@nixpkgs.nixlore.dev>
In-Reply-To: <583983@nixpkgs.nixlore.dev>
References: <583983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583983/commits/37ec468b63e46e4bf389df49ecb39b0901216b2b
X-GitHub-Login: absintheg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firewall.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index 1aaddc0eb469..d026e66c75c2 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -93,6 +93,20 @@
       waitForFirewalld = lib.optionalString (backend == "firewalld") ''
         walled.wait_until_succeeds("firewall-cmd --state")
       '';
+      testOpenPort = ''
+        # Open tcp port 80 at runtime
+        walled.succeed("${openPort}")
+        attacker.succeed("curl -v http://walled/ >&2")
+      '';
+      # In case of using nixos-firewall-tool
+      testFirewallToolClosePort = lib.optionalString (backend != "firewalld") ''
+        # Reopen port.
+        ${testOpenPort}
+
+        # Close the opened port.
+        nixos-firewall-tool close tcp 80
+        attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
+      '';
     in
     ''
       start_all()
@@ -113,14 +127,14 @@
       walled.succeed("curl -v http://attacker/ >&2")
       walled.succeed("ping -c 1 attacker >&2")
 
-      # Open tcp port 80 at runtime
-      walled.succeed("${openPort}")
-      attacker.succeed("curl -v http://walled/ >&2")
+      ${testOpenPort}
 
       # Reset the firewall
       walled.succeed("${reset}")
       attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
 
+      ${testFirewallToolClosePort}
+
       # Check whether activation of a new configuration reloads the firewall.
       walled.succeed(
           "/run/booted-system/specialisation/different-config/bin/switch-to-configuration test 2>&1 | grep -F ${unit}.service"
