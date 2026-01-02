From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mediawiki: enable apcu per default
Date: Fri, 02 Jan 2026 22:12:04 +0000
Message-ID: <476386.patch.ad8aed669d43@nixpkgs.nixlore.dev>
In-Reply-To: <476386@nixpkgs.nixlore.dev>
References: <476386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476386/commits/ad8aed669d430eadda24ae809fee91f5ac12df27
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mediawiki.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 085108df28c3..f85988598955 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -231,6 +231,9 @@ let
         $wgRightsText = "";
         $wgRightsIcon = "";
 
+        # Enable APCU caching
+        $wgMainCacheType = CACHE_ACCEL;
+
         # Enabled skins.
         ${concatStringsSep "\n" (mapAttrsToList (k: v: "wfLoadSkin('${k}');") cfg.skins)}
 
@@ -256,8 +259,10 @@ in
       package = mkPackageOption pkgs "mediawiki" { };
 
       # https://www.mediawiki.org/wiki/Compatibility#PHP
-      phpPackage = mkPackageOption pkgs "php" {
-        default = "php83";
+      phpPackage = mkPackageOption pkgs "php" { } // {
+        default = pkgs.php83.buildEnv {
+          extensions = { all, enabled }: enabled ++ (with all; [ apcu ]);
+        };
       };
 
       finalPackage = mkOption {
