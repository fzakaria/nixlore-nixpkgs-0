From: "Dr. Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/63] nixos/nixosTests.firewall-nftables: fix race condition
Date: Wed, 02 Sep 2026 13:16:39 +0000
Message-ID: <559141.patch.d43115bef1d6@nixpkgs.nixlore.dev>
In-Reply-To: <559141@nixpkgs.nixlore.dev>
References: <559141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559141/commits/d43115bef1d6957dab5eab4a239b0b107a352acd
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces grep -qF by grep -F. grep -q can close the pipe before
switch-to-configuration is done writing, which panics it (SIGPIPE is
ignored, so println!() fails instead).

Also moves the connections test after the reload check as it stops the
service. Once stopped `switch-to-configuration-ng` only picks up the
service reload by a timing-dependent fallback (wait for D-Bus activity
to settle, then re-check which units became newly active). Under CI
load, that wait can finish before the unit is actually restarted. So
the test becomes flaky. Moving the reload-check before the connections
test ensures that the service is still active so
`switch-to-configuration-ng` reliably picks up the reload.
---
 nixos/tests/firewall.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/firewall.nix b/nixos/tests/firewall.nix
index 5c2e94fccac4..1aaddc0eb469 100644
--- a/nixos/tests/firewall.nix
+++ b/nixos/tests/firewall.nix
@@ -121,13 +121,13 @@
       walled.succeed("${reset}")
       attacker.fail("curl --fail --connect-timeout 2 http://walled/ >&2")
 
-      # If we stop the firewall, then connections should succeed.
-      walled.stop_job("${unit}")
-      attacker.succeed("curl -v http://walled/ >&2")
-
       # Check whether activation of a new configuration reloads the firewall.
       walled.succeed(
-          "/run/booted-system/specialisation/different-config/bin/switch-to-configuration test 2>&1 | grep -qF ${unit}.service"
+          "/run/booted-system/specialisation/different-config/bin/switch-to-configuration test 2>&1 | grep -F ${unit}.service"
       )
+
+      # If we stop the firewall, then connections should succeed.
+      walled.stop_job("${unit}")
+      attacker.succeed("curl -v http://walled/ >&2")
     '';
 }
