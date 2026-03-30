From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tandoor-recipes: set ALLOWED_HOSTS to defined address
Date: Mon, 30 Mar 2026 18:38:18 +0000
Message-ID: <505070.patch.8e7a0ca8087b@nixpkgs.nixlore.dev>
In-Reply-To: <505070@nixpkgs.nixlore.dev>
References: <505070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505070/commits/8e7a0ca8087bdadee04da018b7849787bf468c24
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tandoor-recipes.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index 8f8267e294bc..af9c23cb254b 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -16,6 +16,7 @@ let
     DEBUG = "0";
     DEBUG_TOOLBAR = "0";
     MEDIA_ROOT = "${stateDir}${lib.optionalString useNewMediaRoot "/media"}";
+    ALLOWED_HOSTS = cfg.address;
   }
   // lib.optionalAttrs (config.time.timeZone != null) {
     TZ = config.time.timeZone;
