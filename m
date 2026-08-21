From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/modules/opencloud: document upstream does not support downgrades, help users make choice when choosing package
Date: Fri, 21 Aug 2026 10:22:36 +0000
Message-ID: <555011.patch.0231cda67904@nixpkgs.nixlore.dev>
In-Reply-To: <555011@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011/commits/0231cda67904fe8edcaa589369843ffcf614663e
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          | 3 +++
 nixos/modules/services/web-apps/opencloud.nix | 6 ++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ac9d47afdeeb..0e271dc6bd08 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -239,6 +239,9 @@
   for details.
 
 - `services.opencloud.package` now requires explicit package selection. Possibilities are `opencloud` (the previous default) and `opencloud-production` to reflect [upstream release cycle](https://docs.opencloud.eu/docs/admin/resources/lifecycle/).
+ - Users updating from `nixos-26.05` will prefer the new `opencloud-production` package.
+ - Users updating from `nixos-unstable` will prefer to keep using the existing `opencloud` package.
+ - Please note upstream does not support downgrading existing installations. Switching from `opencloud` to `opencloud-production` is considered a downgrade.
 
 - `makeSetupHook` now uses structured attributes and only makes substitutions based on the values of the `substitutions` argument - other derivation attributes are no longer considered.
 
diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
index d2789d0fedbb..cacb7ac7eb85 100644
--- a/nixos/modules/services/web-apps/opencloud.nix
+++ b/nixos/modules/services/web-apps/opencloud.nix
@@ -24,8 +24,10 @@ in
         extraDescription = ''
           OpenCloud has 2 release cycles, explained on https://docs.opencloud.eu/docs/admin/resources/lifecycle.
 
-          Use `pkgs.opencloud` package for the rolling release.
-          Use `pkgs.opencloud-production` package for the production release.
+          Use `pkgs.opencloud` package for the rolling release (every 3 weeks).
+          Use `pkgs.opencloud-production` package for the production release (about every 6 months).
+
+          OpenCloud does not support downgrading existing installations. Switching from `pkgs.opencloud` to `pkgs.opencloud-production` is considered a downgrade.
         '';
       };
       webPackage = lib.mkOption {
