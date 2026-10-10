From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/yb: load the vpcd driver, fail if it is missing
Date: Sat, 10 Oct 2026 03:29:16 +0000
Message-ID: <572336.patch.903f1ed50fd2@nixpkgs.nixlore.dev>
In-Reply-To: <572336@nixpkgs.nixlore.dev>
References: <572336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572336/commits/903f1ed50fd23f7b049293d7096c6b6287ff0733
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PIV tests (hardware_piv_tests) skipped silently and were reported as
passing: vsmartcard-vpcd is a serial-style driver that pcscd loads from
reader.conf, so listing it in services.pcscd.plugins did not load it.
Use services.vsmartcard-vpcd.enable, which writes that entry.

yb 0.5.2's test harness can then run its emulated card, and with
YB_REQUIRE_VSC=1 a missing vpcd fails the tests instead of skipping
them.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/yb.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/yb.nix b/nixos/tests/yb.nix
index 3f6f765755d1..f4c903cb8225 100644
--- a/nixos/tests/yb.nix
+++ b/nixos/tests/yb.nix
@@ -11,13 +11,9 @@ pkgs.testers.nixosTest {
   nodes.machine =
     { pkgs, ... }:
     {
-      services.pcscd = {
-        enable = true;
-        plugins = [
-          pkgs.ccid
-          pkgs.vsmartcard-vpcd
-        ];
-      };
+      services.pcscd.enable = true;
+      # The virtual reader driver the PIV tests connect their emulated card to.
+      services.vsmartcard-vpcd.enable = true;
 
       environment.systemPackages = [
         pkgs.yb
@@ -31,8 +27,9 @@ pkgs.testers.nixosTest {
 
     # Tier-2: virtual smart card PIV tests (each test gets a fresh
     # RAM-backed card via vsmartcard-vpcd). Serialised to avoid
-    # concurrent vpcd connections.
-    out = machine.succeed("hardware_piv_tests --test-threads=1 2>&1")
+    # concurrent vpcd connections. YB_REQUIRE_VSC makes a missing vpcd a
+    # failure instead of a skip.
+    out = machine.succeed("YB_REQUIRE_VSC=1 hardware_piv_tests --test-threads=1 2>&1")
     print(out)
     if "test result: ok" not in out:
       raise Exception("hardware_piv_tests failed:\n" + out)
