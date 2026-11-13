From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/lasuite-docs: don't require POSTGRES= to be set
Date: Fri, 13 Nov 2026 23:18:17 +0000
Message-ID: <587885.patch.d35a1dabc990@nixpkgs.nixlore.dev>
In-Reply-To: <587885@nixpkgs.nixlore.dev>
References: <587885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587885/commits/d35a1dabc990d9e56055c44a437cb79c5264c056
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lasuite-docs.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index 9406a703cf0e..fc9a94e9bc9e 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -211,12 +211,9 @@ in
         default = { };
         type = types.submodule {
           freeformType = types.attrsOf types.str;
-          config = {
-            POSTGRES = lib.mkIf (cfg.postgresql.createLocally) (lib.mkOptionDefault "");
-          };
           options = {
             POSTGRES = mkOption {
-              type = types.str;
+              type = types.nullOr types.str;
               description = ''
                 Connection URL to PostgreSQL.
                 See the [upstream docs on the format](https://github.com/suitenumerique/docs/tree/v6.0.0/src/yhub-server#database-schema-yarn-init-db) for more information.
