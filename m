From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] nixos/netbox: drop keycloak specific option
Date: Sat, 13 Jun 2026 19:52:08 +0000
Message-ID: <531455.patch.d6beee20afc4@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455/commits/d6beee20afc4f8878af0810f918f4c2e281c83c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The django-social-auth library supports a massive list of authentication
backends. Maintaining options at this granularity is just not great for
maintainability.

https://python-social-auth.readthedocs.io/en/latest/backends/index.html
---
 nixos/modules/services/web-apps/netbox.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 307681d46b0f..148a2e3ac3d5 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -10,6 +10,7 @@ let
     any
     attrValues
     mkChangedOptionModule
+    mkRemovedOptionModule
     optionalString
     ;
 
@@ -43,11 +44,7 @@ let
           '') cfg.apiTokenPepperFiles
         )}
       }
-    ''
-    + (lib.optionalString (cfg.keycloakClientSecret != null) ''
-      with open("${cfg.keycloakClientSecret}", "r") as file:
-          SOCIAL_AUTH_KEYCLOAK_SECRET = file.readline()
-    '');
+    '';
   };
 
   pkg =
@@ -89,6 +86,10 @@ in
         "1" = config.services.netbox.apiTokenPeppersFile;
       })
     )
+    (mkRemovedOptionModule
+      [ "services" "netbox" "keycloakClientSecret" ] ''
+        Too much granularity hurts maintainability. Please configure secret key loading via `services.netbox.extraConfig` instead.
+      '')
   ];
 
   options.services.netbox = {
@@ -306,14 +307,6 @@ in
         AUTH_LDAP_FIND_GROUP_PERMS = True
       '';
     };
-
-    keycloakClientSecret = lib.mkOption {
-      type = with lib.types; nullOr path;
-      default = null;
-      description = ''
-        File that contains the keycloak client secret.
-      '';
-    };
   };
 
   config = lib.mkIf cfg.enable {
