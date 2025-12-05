From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] nixos/ibus: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:19 +0000
Message-ID: <468214.patch.6293785a3f77@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/6293785a3f77d2b0b37ee55d4b36df55251a9595
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/ibus.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index 4d5535d63e3e..7eb45a4bebf7 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -84,13 +84,15 @@ in
       ibusPackage
     ];
 
-    environment.variables = {
-      XMODIFIERS = "@im=ibus";
-    }
-    // lib.optionalAttrs (!cfg.waylandFrontend) {
-      GTK_IM_MODULE = "ibus";
-      QT_IM_MODULE = "ibus";
-    };
+    environment.sessionVariables = lib.mkMerge [
+      {
+        XMODIFIERS = "@im=ibus";
+      }
+      (lib.optionalAttrs (!cfg.waylandFrontend) {
+        GTK_IM_MODULE = "ibus";
+        QT_IM_MODULE = "ibus";
+      })
+    ];
 
     xdg.portal.extraPortals = lib.mkIf config.xdg.portal.enable [
       ibusPackage
