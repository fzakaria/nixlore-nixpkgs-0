From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/kanidm: require explicit version from all users
Date: Thu, 29 Jan 2026 14:50:28 +0000
Message-ID: <485066.patch.741dd145a175@nixpkgs.nixlore.dev>
In-Reply-To: <485066@nixpkgs.nixlore.dev>
References: <485066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485066/commits/741dd145a175b1c480de8f46f8794c063f688143
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 7483e1463e06..a846ed089993 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -238,8 +238,8 @@ in
     enablePam = mkEnableOption "the Kanidm PAM and NSS integration";
 
     package = mkPackageOption pkgs "kanidm" {
-      example = "kanidm_1_4";
-      extraDescription = "If not set will receive a specific version based on stateVersion. Set to `pkgs.kanidm` to always receive the latest version, with the understanding that this could introduce breaking changes.";
+      example = "kanidm_1_8";
+      extraDescription = "Must be set to an explicit version.";
     };
 
     serverSettings = mkOption {
@@ -874,16 +874,6 @@ in
         )
       );
 
-    services.kanidm.package =
-      let
-        pkg =
-          if lib.versionAtLeast config.system.stateVersion "24.11" then
-            pkgs.kanidm_1_4
-          else
-            lib.warn "No default kanidm package found for stateVersion = '${config.system.stateVersion}'. Using unpinned version. Consider setting `services.kanidm.package = pkgs.kanidm_1_x` to avoid upgrades introducing breaking changes." pkgs.kanidm;
-      in
-      lib.mkDefault pkg;
-
     environment.systemPackages = mkIf cfg.enableClient [ cfg.package ];
 
     systemd.tmpfiles.settings."10-kanidm" = mkIf enableServerBackup {
