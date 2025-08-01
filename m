From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/oci-containers: remove overuse of `literalExpression`
Date: Fri, 01 Aug 2025 08:39:34 +0000
Message-ID: <430058.patch.79b1189b5d7f@nixpkgs.nixlore.dev>
In-Reply-To: <430058@nixpkgs.nixlore.dev>
References: <430058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430058/commits/79b1189b5d7f842fd6d76e123512db144e1352a9
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This forced examples to be typeset with extraneous linebreaks,
as well as failed to detect syntax errors in examples.
---
 .../modules/virtualisation/oci-containers.nix | 64 +++++++------------
 1 file changed, 24 insertions(+), 40 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index ef1dc1a90da6..8641528e4f87 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -98,20 +98,16 @@ let
           type = with types; listOf str;
           default = [ ];
           description = "Commandline arguments to pass to the image's entrypoint.";
-          example = literalExpression ''
-            ["--port=9000"]
-          '';
+          example = [ "--port=9000" ];
         };
 
         labels = mkOption {
           type = with types; attrsOf str;
           default = { };
           description = "Labels to attach to the container at runtime.";
-          example = literalExpression ''
-            {
-              "traefik.https.routers.example.rule" = "Host(`example.container`)";
-            }
-          '';
+          example = {
+            "traefik.https.routers.example.rule" = "Host(`example.container`)";
+          };
         };
 
         entrypoint = mkOption {
@@ -125,24 +121,20 @@ let
           type = with types; attrsOf str;
           default = { };
           description = "Environment variables to set for this container.";
-          example = literalExpression ''
-            {
-              DATABASE_HOST = "db.example.com";
-              DATABASE_PORT = "3306";
-            }
-          '';
+          example = {
+            DATABASE_HOST = "db.example.com";
+            DATABASE_PORT = "3306";
+          };
         };
 
         environmentFiles = mkOption {
           type = with types; listOf path;
           default = [ ];
           description = "Environment files for this container.";
-          example = literalExpression ''
-            [
-              /path/to/.env
-              /path/to/.env.secret
-            ]
-          '';
+          example = [
+            /path/to/.env
+            /path/to/.env.secret
+          ];
         };
 
         log-driver = mkOption {
@@ -223,12 +215,10 @@ let
             field; please refer to the
             [docker engine documentation](https://docs.docker.com/engine/storage/volumes/) for details.
           '';
-          example = literalExpression ''
-            [
-              "volume_name:/path/inside/container"
-              "/path/on/host:/path/inside/container"
-            ]
-          '';
+          example = [
+            "volume_name:/path/inside/container"
+            "/path/on/host:/path/inside/container"
+          ];
         };
 
         workdir = mkOption {
@@ -277,9 +267,7 @@ let
           type = with types; listOf str;
           default = [ ];
           description = "Extra options for {command}`${defaultBackend} run`.";
-          example = literalExpression ''
-            ["--network=host"]
-          '';
+          example = [ "--network=host" ];
         };
 
         autoStart = mkOption {
@@ -352,12 +340,10 @@ let
             When set to false, capability is dropped from the container.
             When null, default runtime settings apply.
           '';
-          example = literalExpression ''
-            {
-              SYS_ADMIN = true;
-              SYS_WRITE = false;
-            {
-          '';
+          example = {
+            SYS_ADMIN = true;
+            SYS_WRITE = false;
+          };
         };
 
         devices = mkOption {
@@ -366,11 +352,9 @@ let
           description = ''
             List of devices to attach to this container.
           '';
-          example = literalExpression ''
-            [
-              "/dev/dri:/dev/dri"
-            ]
-          '';
+          example = [
+            "/dev/dri:/dev/dri"
+          ];
         };
 
         privileged = mkOption {
