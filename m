From: "Ivan Petkov" <ivanppetkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/photoprism: put photoprism-manage script on $PATH
Date: Sun, 20 Sep 2026 21:01:01 +0000
Message-ID: <565342.patch.2df03aa716e6@nixpkgs.nixlore.dev>
In-Reply-To: <565342@nixpkgs.nixlore.dev>
References: <565342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565342/commits/2df03aa716e6e47e48b28560dc2b498e9417d0fc
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/photoprism.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
index 0e2bc11de04e..497cc2117b59 100644
--- a/nixos/modules/services/web-apps/photoprism.nix
+++ b/nixos/modules/services/web-apps/photoprism.nix
@@ -16,7 +16,7 @@ let
   }
   // (lib.mapAttrs (_: toString) cfg.settings);
 
-  manage = pkgs.writeShellScript "manage" ''
+  photoprism-manage = pkgs.writeShellScriptBin "photoprism-manage" ''
     set -o allexport # Export the following env vars
     ${lib.toShellVars env}
     eval "$(${config.systemd.package}/bin/systemctl show -pUID,MainPID photoprism.service | ${pkgs.gnused}/bin/sed "s/UID/ServiceUID/")"
@@ -117,6 +117,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ photoprism-manage ];
     systemd.services.photoprism = {
       description = "Photoprism server";
 
@@ -170,7 +171,6 @@ in
       environment = env;
 
       preStart = ''
-        ln -sf ${manage} photoprism-manage
         ${lib.optionalString (cfg.passwordFile != null) ''
           export PHOTOPRISM_ADMIN_PASSWORD_FILE=$CREDENTIALS_DIRECTORY/PHOTOPRISM_ADMIN_PASSWORD_FILE
         ''}
