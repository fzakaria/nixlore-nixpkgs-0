From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos/netbird: fix embedded IDP configuration
Date: Thu, 05 Feb 2026 18:04:09 +0000
Message-ID: <487367.patch.823ec28ef7b3@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/823ec28ef7b38381b4d32f89bf284f12c5b5951e
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The management module set IdpManagerConfig.ManagerType to "integrated"
which is not a valid type in the netbird binary. The embedded IDP uses a
separate top-level EmbeddedIdP config section, not IdpManagerConfig.
Set ManagerType to "none" when embedded IDP is enabled and use the
correct EmbeddedIdP key with Enabled, LocalAddress, and nested
Storage.Config fields matching the upstream Go struct.
---
 .../networking/netbird/management.nix         | 60 +++++++------------
 1 file changed, 22 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/networking/netbird/management.nix b/nixos/modules/services/networking/netbird/management.nix
index db35678b2d98..a49922335ef9 100644
--- a/nixos/modules/services/networking/netbird/management.nix
+++ b/nixos/modules/services/networking/netbird/management.nix
@@ -104,39 +104,21 @@ let
       OIDCConfigEndpoint = cfg.oidcConfigEndpoint;
     };
 
-    IdpManagerConfig =
-      if cfg.idp.embedded.enable then
-        {
-          ManagerType = "integrated";
-          ClientConfig = {
-            Issuer = "https://${cfg.domain}/oauth2";
-            TokenEndpoint = "";
-            ClientID = "netbird";
-            ClientSecret = "";
-            GrantType = "client_credentials";
-          };
-          ExtraConfig = { };
-          Auth0ClientCredentials = null;
-          AzureClientCredentials = null;
-          KeycloakClientCredentials = null;
-          ZitadelClientCredentials = null;
-        }
-      else
-        {
-          ManagerType = "none";
-          ClientConfig = {
-            Issuer = "";
-            TokenEndpoint = "";
-            ClientID = "netbird";
-            ClientSecret = "";
-            GrantType = "client_credentials";
-          };
-          ExtraConfig = { };
-          Auth0ClientCredentials = null;
-          AzureClientCredentials = null;
-          KeycloakClientCredentials = null;
-          ZitadelClientCredentials = null;
-        };
+    IdpManagerConfig = {
+      ManagerType = "none";
+      ClientConfig = {
+        Issuer = if cfg.idp.embedded.enable then "https://${cfg.domain}/oauth2" else "";
+        TokenEndpoint = "";
+        ClientID = "netbird";
+        ClientSecret = "";
+        GrantType = "client_credentials";
+      };
+      ExtraConfig = { };
+      Auth0ClientCredentials = null;
+      AzureClientCredentials = null;
+      KeycloakClientCredentials = null;
+      ZitadelClientCredentials = null;
+    };
 
     DeviceAuthorizationFlow = {
       Provider = "none";
@@ -165,11 +147,13 @@ let
     };
   }
   // optionalAttrs cfg.idp.embedded.enable {
-    ProviderConfig = {
+    EmbeddedIdP = {
+      Enabled = true;
       Issuer = "https://${cfg.domain}/oauth2";
+      LocalAddress = "127.0.0.1:${toString cfg.port}";
       Storage = {
         Type = "sqlite3";
-        File = "${stateDir}/idp.db";
+        Config.File = "${stateDir}/idp.db";
       };
       DashboardRedirectURIs = [
         "https://${cfg.domain}/nb-auth"
@@ -354,10 +338,10 @@ in
     # Embedded IDP
     idp.embedded.enable = mkEnableOption ''
       the embedded identity provider.
-      When enabled, sets IdpManagerConfig.ManagerType to "integrated" and provides
-      default ProviderConfig values derived from the domain.
+      When enabled, configures the EmbeddedIdP section and provides
+      default EmbeddedIdP values derived from the domain.
       Customize the embedded IDP via the `settings` freeform option
-      (e.g. `settings.ProviderConfig.Owner.Email = "admin@example.com"`)
+      (e.g. `settings.EmbeddedIdP.Owner.Email = "admin@example.com"`)
     '';
 
     # Database backend configuration
