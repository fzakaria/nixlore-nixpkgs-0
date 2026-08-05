From: "Cody Allen" <cody@crumpy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/karakeep: remove meilisearch workaround for dumpless upgrade
Date: Wed, 05 Aug 2026 10:38:04 +0000
Message-ID: <549487.patch.35f17c1723c4@nixpkgs.nixlore.dev>
In-Reply-To: <549487@nixpkgs.nixlore.dev>
References: <549487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549487/commits/35f17c1723c44fae12c5453df8694a493c5a2d38
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Karakeep module previously set the `experimental_dumpless_upgrade`
setting, which was renamed in meilisearch 1.51.0, which is causing
meilisearch to fail to parse its config file and crash.

This setting was renamed for the meilisearch module in #548169, but the
Karakeep module was also configuring this setting. Per the karakeep
module's comment, this option was intended to be removed once dumpless
upgrades were the default in meilisearch, so I've removed this option.

Resolves #548609
---
 nixos/modules/services/web-apps/karakeep.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index 05a307b2e2c3..7d6589fa7bac 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -90,22 +90,6 @@ in
             required for text search.
           '';
         };
-
-        # TODO: remove when this is either handled by karakeep or becomes default
-        #       in services.meilisearch.
-        experimental_dumpless_upgrade = lib.mkOption {
-          default = true;
-          description = ''
-            Whether to enable (experimental) dumpless upgrade of the search index.
-            Allows upgrading Meilisearch without manually dumping and importing
-            the database.
-            {option}`services.meilisearch.settings.experimental_dumpless_upgrade`
-            overrides this option if set explicitly.
-
-            More information at <https://www.meilisearch.com/docs/learn/update_and_migration/updating#dumpless-upgrade>.
-          '';
-          type = lib.types.bool;
-        };
       };
     };
   };
@@ -121,7 +105,6 @@ in
 
     services.meilisearch = {
       enable = cfg.meilisearch.enable;
-      settings.experimental_dumpless_upgrade = lib.mkDefault cfg.meilisearch.experimental_dumpless_upgrade;
     };
 
     systemd.services.karakeep-init = {
