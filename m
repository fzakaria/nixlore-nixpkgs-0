From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/outline: drop minio to simplify test; increase memorySize do to OOM error
Date: Thu, 25 Sep 2025 08:50:36 +0000
Message-ID: <445980.patch.27e30db5a4da@nixpkgs.nixlore.dev>
In-Reply-To: <445980@nixpkgs.nixlore.dev>
References: <445980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445980/commits/27e30db5a4da2b540aaaef4e6cd1c9ed6e1391ae
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8073392362ad5688ce0180e3de24c7a906b453f9)
---
 nixos/tests/outline.nix | 49 +++++++++--------------------------------
 1 file changed, 10 insertions(+), 39 deletions(-)

diff --git a/nixos/tests/outline.nix b/nixos/tests/outline.nix
index 52f46f533878..8fda8f0f1457 100644
--- a/nixos/tests/outline.nix
+++ b/nixos/tests/outline.nix
@@ -1,54 +1,25 @@
 import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-  let
-    accessKey = "BKIKJAA5BMMU2RHO6IBB";
-    secretKey = "V7f1CwQqAcwo80UEIJEjc5gVQUSSx5ohQ9GSrr12";
-    secretKeyFile = pkgs.writeText "outline-secret-key" ''
-      ${secretKey}
-    '';
-    rootCredentialsFile = pkgs.writeText "minio-credentials-full" ''
-      MINIO_ROOT_USER=${accessKey}
-      MINIO_ROOT_PASSWORD=${secretKey}
-    '';
-  in
+  { lib, ... }:
   {
     name = "outline";
 
     meta.maintainers = lib.teams.cyberus.members;
 
     nodes = {
-      outline =
-        { pkgs, config, ... }:
-        {
-          nixpkgs.config.allowUnfree = true;
-          environment.systemPackages = [ pkgs.minio-client ];
-          services.outline = {
-            enable = true;
-            forceHttps = false;
-            storage = {
-              inherit accessKey secretKeyFile;
-              uploadBucketUrl = "http://localhost:9000";
-              uploadBucketName = "outline";
-              region = config.services.minio.region;
-            };
-          };
-          services.minio = {
-            enable = true;
-            inherit rootCredentialsFile;
+      outline = {
+        virtualisation.memorySize = 2 * 1024;
+        nixpkgs.config.allowUnfree = true;
+        services.outline = {
+          enable = true;
+          forceHttps = false;
+          storage = {
+            storageType = "local";
           };
         };
+      };
     };
 
     testScript = ''
-      machine.wait_for_unit("minio.service")
-      machine.wait_for_open_port(9000)
-
-      # Create a test bucket on the server
-      machine.succeed(
-          "mc config host add minio http://localhost:9000 ${accessKey} ${secretKey} --api s3v4"
-      )
-      machine.succeed("mc mb minio/outline")
-
       outline.wait_for_unit("outline.service")
       outline.wait_for_open_port(3000)
       outline.succeed("curl --fail http://localhost:3000/")
