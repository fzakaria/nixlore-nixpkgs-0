From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/wasabibackend: drop
Date: Fri, 16 Oct 2026 10:49:30 +0000
Message-ID: <574796.patch.4b044829826b@nixpkgs.nixlore.dev>
In-Reply-To: <574796@nixpkgs.nixlore.dev>
References: <574796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574796/commits/4b044829826b53f7263802a66a939c8d7e247c3f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |  1 -
 nixos/tests/wasabibackend.nix | 37 -----------------------------------
 2 files changed, 38 deletions(-)
 delete mode 100644 nixos/tests/wasabibackend.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 96292563cf5b..ef763723be00 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2053,7 +2053,6 @@ in
   wakapi = runTest ./wakapi.nix;
   warpgate = runTest ./warpgate.nix;
   warzone2100 = runTest ./warzone2100.nix;
-  wasabibackend = runTest ./wasabibackend.nix;
   wastebin = runTest ./wastebin.nix;
   watchdogd = runTest ./watchdogd.nix;
   watt = runTest ./watt.nix;
diff --git a/nixos/tests/wasabibackend.nix b/nixos/tests/wasabibackend.nix
deleted file mode 100644
index 33f37a12ba27..000000000000
--- a/nixos/tests/wasabibackend.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "wasabibackend";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ mmahut ];
-  };
-
-  nodes = {
-    machine =
-      { ... }:
-      {
-        services.wasabibackend = {
-          enable = true;
-          network = "testnet";
-          rpc = {
-            user = "alice";
-            port = 18332;
-          };
-        };
-        services.bitcoind."testnet" = {
-          enable = true;
-          testnet = true;
-          rpc.users = {
-            alice.passwordHMAC = "e7096bc21da60b29ecdbfcdb2c3acc62$f948e61cb587c399358ed99c6ed245a41460b4bf75125d8330c9f6fcc13d7ae7";
-          };
-        };
-      };
-  };
-
-  testScript = ''
-    start_all()
-    machine.wait_for_unit("wasabibackend.service")
-    machine.wait_until_succeeds(
-        "grep 'Wasabi Backend started' /var/lib/wasabibackend/.walletwasabi/backend/Logs.txt"
-    )
-  '';
-}
