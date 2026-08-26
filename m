From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/selfoss: Avoid `with` expression
Date: Wed, 26 Aug 2026 09:27:49 +0000
Message-ID: <556683.patch.e72b010254c1@nixpkgs.nixlore.dev>
In-Reply-To: <556683@nixpkgs.nixlore.dev>
References: <556683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556683/commits/e72b010254c1db149aa9aede9bc98a0f562199fb
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/selfoss.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index acb7892b6fa9..38acd58883bf 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -4,8 +4,17 @@
   pkgs,
   ...
 }:
-with lib;
+
 let
+  inherit (lib)
+    mapAttrs
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+
   cfg = config.services.selfoss;
 
   poolName = "selfoss_pool";
