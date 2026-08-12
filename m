From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests/wg-access-server: check for version string in metrics
Date: Wed, 12 Aug 2026 11:05:04 +0000
Message-ID: <551823.patch.7a3544a42141@nixpkgs.nixlore.dev>
In-Reply-To: <551823@nixpkgs.nixlore.dev>
References: <551823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551823/commits/7a3544a4214124e4a75dbf21d77d47dbbe0f9e83
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/wg-access-server.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/nixos/tests/wg-access-server.nix b/nixos/tests/wg-access-server.nix
index cfd2c748ec1b..39b7b5c9a82b 100644
--- a/nixos/tests/wg-access-server.nix
+++ b/nixos/tests/wg-access-server.nix
@@ -1,34 +1,42 @@
 {
-  pkgs,
   lib,
-  kernelPackages ? null,
+  config,
   ...
 }:
+let
+  keys = import ./wireguard/snakeoil-keys.nix;
+in
 {
   name = "wg-access-server";
-  meta = with pkgs.lib.maintainers; {
+  meta = with lib.maintainers; {
     maintainers = [ xanderio ];
   };
 
   nodes = {
-    server = {
+    server = { pkgs, ... }: {
       services.wg-access-server = {
         enable = true;
         settings = {
           adminUsername = "admin";
+          enableMetadata = true;
         };
         secretsFile = (
           pkgs.writers.writeYAML "secrets.yaml" {
             adminPassword = "hunter2";
+            wireguard.privateKey = keys.peer0.privateKey;
           }
         );
       };
     };
   };
 
-  testScript = ''
-    start_all()
+  testScript =
+    # python
+    ''
+      start_all()
 
-    server.wait_for_unit("wg-access-server.service")
-  '';
+      server.wait_for_unit("wg-access-server.service")
+      server.wait_for_open_port(8000)
+      assert "${config.nodes.server.services.wg-access-server.package.version}" in server.succeed("curl -L http://localhost:8000/metrics | grep wg_access_server_build_info")
+    '';
 }
