From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/modules/opencloud: require explicit package selection
Date: Fri, 21 Aug 2026 10:22:34 +0000
Message-ID: <555011.patch.d4fb4924f7da@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/d4fb4924f7dacf72c451d9aa4676b035855d2589
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

explain upstream release cycle
---
 doc/release-notes/rl-2611.section.md          |  2 ++
 nixos/modules/services/web-apps/opencloud.nix | 10 +++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ca55c9aecfd4..ac9d47afdeeb 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -238,6 +238,8 @@
   [pnpm `fetcherVersion` section](#javascript-pnpm-fetcherVersion) of the manual
   for details.
 
+- `services.opencloud.package` now requires explicit package selection. Possibilities are `opencloud` (the previous default) and `opencloud-production` to reflect [upstream release cycle](https://docs.opencloud.eu/docs/admin/resources/lifecycle/).
+
 - `makeSetupHook` now uses structured attributes and only makes substitutions based on the values of the `substitutions` argument - other derivation attributes are no longer considered.
 
 - `rebuilderd` has been updated to 0.27.0 introducing breaking changes. See upstream changelog for details: [0.26.0](https://github.com/kpcyrd/rebuilderd/releases/tag/v0.26.0), [0.27.0](https://github.com/kpcyrd/rebuilderd/releases/tag/v0.27.0)
diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
index 21b3a139ea6a..ae6609766704 100644
--- a/nixos/modules/services/web-apps/opencloud.nix
+++ b/nixos/modules/services/web-apps/opencloud.nix
@@ -19,7 +19,15 @@ in
     services.opencloud = {
       enable = lib.mkEnableOption "OpenCloud";
 
-      package = lib.mkPackageOption pkgs "opencloud" { };
+      package = lib.mkPackageOption pkgs "opencloud" {
+        default = null;
+        extraDescription = ''
+          OpenCloud has 2 release cycles, explained on https://docs.opencloud.eu/docs/admin/resources/lifecycle.
+
+          Use `pkgs.opencloud` package for the rolling release.
+          Use `pkgs.opencloud-production` package for the production release.
+        '';
+      };
       webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] { };
       idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] { };
 
