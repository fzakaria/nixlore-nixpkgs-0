From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tandoor-recipes: fix DB configuration
Date: Fri, 01 Aug 2025 14:49:18 +0000
Message-ID: <430139.patch.2f26f6f8b698@nixpkgs.nixlore.dev>
In-Reply-To: <430139@nixpkgs.nixlore.dev>
References: <430139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430139/commits/2f26f6f8b698d16c62679bed0f9fe9c7cfeb7b9f
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tandoor-recipes.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index 2ef2c5e02741..549b3ad5fa3d 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -184,7 +184,7 @@ in
       };
     };
 
-    services.paperless.settings = lib.mkIf cfg.database.createLocally {
+    services.tandoor-recipes.extraConfig = lib.mkIf cfg.database.createLocally {
       DB_ENGINE = "django.db.backends.postgresql";
       POSTGRES_HOST = "/run/postgresql";
       POSTGRES_USER = "tandoor_recipes";
