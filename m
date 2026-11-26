From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixosTests.zammad: simplify, migrate to nspawn container
Date: Thu, 26 Nov 2026 15:20:52 +0000
Message-ID: <593683.patch.34500ebf3930@nixpkgs.nixlore.dev>
In-Reply-To: <593683@nixpkgs.nixlore.dev>
References: <593683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593683/commits/34500ebf3930ae3d809be1ff4b3a70aa1af71889
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ca2a2cece6d47351c698f6d0e0909fa104fded5)
---
 nixos/tests/zammad.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
index 340aaa3f1097..dcf17135663f 100644
--- a/nixos/tests/zammad.nix
+++ b/nixos/tests/zammad.nix
@@ -8,24 +8,19 @@
     netali
   ];
 
-  nodes.machine = {
-    virtualisation = {
-      memorySize = 2048;
+  containers.machine = {
+    services.zammad = {
+      enable = true;
+      secretKeyBaseFile = pkgs.writeText "secret" ''
+        52882ef142066e09ab99ce816ba72522e789505caba224a52d750ec7dc872c2c371b2fd19f16b25dfbdd435a4dd46cb3df9f82eb63fafad715056bdfe25740d6
+      '';
     };
-
-    services.zammad.enable = true;
-    services.zammad.secretKeyBaseFile = pkgs.writeText "secret" ''
-      52882ef142066e09ab99ce816ba72522e789505caba224a52d750ec7dc872c2c371b2fd19f16b25dfbdd435a4dd46cb3df9f82eb63fafad715056bdfe25740d6
-    '';
   };
 
   testScript = ''
     start_all()
-    machine.wait_for_unit("postgresql.target")
-    machine.wait_for_unit("redis-zammad.service")
     machine.wait_for_unit("zammad-web.service")
-    machine.wait_for_unit("zammad-websocket.service")
-    machine.wait_for_unit("zammad-worker.service")
+    machine.wait_for_open_port(3000)
 
     # without the grep the command does not produce valid utf-8 for some reason
     with subtest("welcome screen loads"):
