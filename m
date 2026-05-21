From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add options for new `--single-node` and `--default-bucket` flags.
Date: Thu, 21 May 2026 12:08:56 +0000
Message-ID: <522633.patch.2fa9fba95511@nixpkgs.nixlore.dev>
In-Reply-To: <522633@nixpkgs.nixlore.dev>
References: <522633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522633/commits/2fa9fba955113d0ccb9dff000fd7d2ce30f370c7
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These two optional launch flags were added in garage version 2.3.0, see https://garagehq.deuxfleurs.fr/documentation/quick-start/#launching-the-garage-server for more details.
---
 nixos/modules/services/web-servers/garage.nix | 21 ++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index 66996312865c..030c817b5035 100644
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
@@ -139,7 +156,9 @@ in
           isDefaultStateDirectory = lib.any isDefault paths;
         in
         {
-          ExecStart = "${cfg.package}/bin/garage server";
+          ExecStart = "${cfg.package}/bin/garage server"
+            + lib.optionalString cfg.singleNode " --single-node"
+            + lib.optionalString cfg.defaultBucket " --default-bucket";
 
           StateDirectory = lib.mkIf isDefaultStateDirectory "garage";
           DynamicUser = lib.mkDefault true;
