From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/matrix-conduit: add secretFile option
Date: Fri, 08 Aug 2025 13:27:19 +0000
Message-ID: <432008.patch.c106c288587b@nixpkgs.nixlore.dev>
In-Reply-To: <432008@nixpkgs.nixlore.dev>
References: <432008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432008/commits/c106c288587b7adb62b303ad5e107e5ee9af4065
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/conduit.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/matrix/conduit.nix b/nixos/modules/services/matrix/conduit.nix
index 18b86de86e55..ea699393ede6 100644
--- a/nixos/modules/services/matrix/conduit.nix
+++ b/nixos/modules/services/matrix/conduit.nix
@@ -26,6 +26,22 @@ in
 
     package = lib.mkPackageOption pkgs "matrix-conduit" { };
 
+    secretFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/matrix-conduit.env";
+      description = ''
+        Path to file containing sensitive environment variables.
+        Some variables that can be considered secrets are:
+
+        - CONDUIT_JWT_SECRET:
+          The secret used in the JWT to enable JWT login without it a 400 error will be returned
+
+        - CONDUIT_TURN_SECRET:
+          The TURN secret
+      '';
+    };
+
     settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType = format.type;
@@ -112,6 +128,7 @@ in
         <https://docs.conduit.rs/configuration.html>
         for details on supported values.
         Note that database_path can not be edited because the service's reliance on systemd StateDir.
+        For secrets use secretFile option instead.
       '';
     };
   };
@@ -158,6 +175,9 @@ in
         Restart = "on-failure";
         RestartSec = 10;
         UMask = "077";
+      }
+      // lib.optionalAttrs (cfg.secretFile != null) {
+        EnvironmentFile = cfg.secretFile;
       };
       unitConfig = {
         StartLimitBurst = 5;
