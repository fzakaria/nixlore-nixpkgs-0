From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/garage: add options for new --single-node and --default-bucket flags
Date: Wed, 01 Jul 2026 10:23:03 +0000
Message-ID: <537352.patch.70e410419470@nixpkgs.nixlore.dev>
In-Reply-To: <537352@nixpkgs.nixlore.dev>
References: <537352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537352/commits/70e4104194705cf8e73c4517379b803a745e50c8
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two optional launch flags were added in garage version 2.3.0, see https://garagehq.deuxfleurs.fr/documentation/quick-start/#launching-the-garage-server for more details.
---
 nixos/modules/services/web-servers/garage.nix | 22 ++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index 66996312865c..4ac25c251256 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -22,6 +22,16 @@ in
   };
 
   options.services.garage = {
+    defaultBucket = mkOption {
+      default = false;
+      example = true;
+      description = ''
+        Starts garage with the `--default-bucket` flag, available since version `2.3.0`. See <https://garagehq.deuxfleurs.fr/documentation/quick-start/#launching-the-garage-server>.
+        To function properly, the environment variables `GARAGE_DEFAULT_ACCESS_KEY`, `GARAGE_DEFAULT_SECRET_KEY` and `GARAGE_DEFAULT_BUCKET` need to be set. See <https://garagehq.deuxfleurs.fr/documentation/quick-start/#configuring-initial-access-credentials>.
+      '';
+      type = lib.types.bool;
+    };
+
     enable = mkEnableOption "Garage Object Storage (S3 compatible)";
 
     extraEnvironment = mkOption {
@@ -82,6 +92,13 @@ in
       description = "Garage configuration, see <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/> for reference.";
     };
 
+    singleNode = mkOption {
+      default = false;
+      example = true;
+      description = "Starts garage with the `--single-node` flag, available since version `2.3.0`. See <https://garagehq.deuxfleurs.fr/documentation/quick-start/#launching-the-garage-server>.";
+      type = lib.types.bool;
+    };
+
     package = mkOption {
       type = types.package;
       description = "Garage package to use, needs to be set explicitly. If you are upgrading from a major version, please read NixOS and Garage release notes for upgrade instructions.";
@@ -139,7 +156,10 @@ in
           isDefaultStateDirectory = lib.any isDefault paths;
         in
         {
-          ExecStart = "${cfg.package}/bin/garage server";
+          ExecStart =
+            "${cfg.package}/bin/garage server"
+            + lib.optionalString cfg.singleNode " --single-node"
+            + lib.optionalString cfg.defaultBucket " --default-bucket";
 
           StateDirectory = lib.mkIf isDefaultStateDirectory "garage";
           DynamicUser = lib.mkDefault true;
