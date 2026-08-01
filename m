From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.freescout.integration: run in nspawn
Date: Sat, 01 Aug 2026 22:20:02 +0000
Message-ID: <548244.patch.64027c4fdbc2@nixpkgs.nixlore.dev>
In-Reply-To: <548244@nixpkgs.nixlore.dev>
References: <548244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548244/commits/64027c4fdbc29b5edbe20b622fd8f97ad7340da9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/freescout/integration.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/freescout/integration.nix b/nixos/tests/freescout/integration.nix
index bc29d95badc0..c3226f8488a9 100644
--- a/nixos/tests/freescout/integration.nix
+++ b/nixos/tests/freescout/integration.nix
@@ -26,7 +26,6 @@ let
       ...
     }:
     {
-      virtualisation.memorySize = 1024;
       environment.systemPackages = with pkgs; [
         curl
         sendInitial
@@ -99,7 +98,7 @@ let
       };
     };
 
-  mkNode =
+  mkContainer =
     dbType:
     { config, pkgs, ... }:
     {
@@ -118,14 +117,14 @@ in
     e1mo
   ];
 
-  nodes = {
+  containers = {
     # This may lead to duplicate tests, but ensures that
     # it's always tested on the current default version
     # even if the tests are not updated
-    freescout_pgsql = mkNode "pgsql";
+    freescout-pgsql = mkContainer "pgsql";
 
     # Same as the freescout_pgsql_default node
-    freescout_mysql = mkNode "mysql";
+    freescout-mysql = mkContainer "mysql";
   };
 
   testScript = ''
