From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/oauth2-proxy: require secure secret passing
Date: Sun, 14 Dec 2025 16:24:28 +0000
Message-ID: <470783.patch.fcba91360a9d@nixpkgs.nixlore.dev>
In-Reply-To: <470783@nixpkgs.nixlore.dev>
References: <470783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470783/commits/fcba91360a9d574382d4758ba0d6fb35881e2b45
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/security/oauth2-proxy.nix        | 52 +++++++++----------
 1 file changed, 24 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
index 452c61b60b54..f33c572c484a 100644
--- a/nixos/modules/services/security/oauth2-proxy.nix
+++ b/nixos/modules/services/security/oauth2-proxy.nix
@@ -46,7 +46,6 @@ let
       approval-prompt = approvalPrompt;
       basic-auth-password = basicAuthPassword;
       client-id = clientID;
-      client-secret = clientSecret;
       client-secret-file = if clientSecretFile != null then "%d/client-secret" else null;
       custom-templates-dir = customTemplatesDir;
       email-domain = email.domains;
@@ -72,7 +71,6 @@ let
           secure
           expire
           name
-          secret
           refresh
           ;
         secret-file = if cookie.secretFile != null then "%d/cookie-secret" else null;
@@ -161,6 +159,7 @@ in
 
     clientID = lib.mkOption {
       type = lib.types.nullOr lib.types.str;
+      default = null;
       description = ''
         The OAuth Client ID.
       '';
@@ -176,18 +175,11 @@ in
       example = "https://login.microsoftonline.com/{TENANT_ID}/v2.0";
     };
 
-    clientSecret = lib.mkOption {
-      type = lib.types.nullOr lib.types.str;
-      description = ''
-        The OAuth Client Secret.
-      '';
-    };
-
     clientSecretFile = lib.mkOption {
       type = lib.types.nullOr lib.types.path;
       default = null;
       description = ''
-        Alternative to `clientSecret` and `keyFile`: path to a file containing the OAuth Client Secret.
+        The path to a file containing the OAuth Client Secret.
       '';
       example = "/run/keys/oauth2-client-secret";
     };
@@ -434,18 +426,11 @@ in
         example = "168h0m0s";
       };
 
-      secret = lib.mkOption {
-        type = lib.types.nullOr lib.types.str;
-        description = ''
-          The seed string for secure cookies.
-        '';
-      };
-
       secretFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
-          Alternative to `secret` and `keyFile`: path to a file containing the cookie secret.
+          The path to a file containing the seed string for secure cookies.
         '';
         example = "/run/keys/oauth2-cookie-secret";
       };
@@ -615,19 +600,30 @@ in
 
   imports = [
     (lib.mkRenamedOptionModule [ "services" "oauth2_proxy" ] [ "services" "oauth2-proxy" ])
+    (lib.mkRemovedOptionModule [ "services" "oauth2-proxy" "clientSecret" ] ''
+      This option has been removed as it made the client secret world-readable.
+      Use services.oauth2-proxy.clientSecretFile instead.
+    '')
+    (lib.mkRemovedOptionModule [ "services" "oauth2-proxy" "cookie" "secret" ] ''
+      This option has been removed as it made the cookie secret world-readable.
+      Use services.oauth2-proxy.cookie.secretFile instead.
+    '')
   ];
 
   config = lib.mkIf cfg.enable {
-    services.oauth2-proxy = lib.mkMerge [
-      (lib.mkIf (cfg.keyFile != null || cfg.clientSecretFile != null) {
-        clientSecret = lib.mkDefault null;
-      })
-      (lib.mkIf (cfg.keyFile != null || cfg.cookie.secretFile != null) {
-        cookie.secret = lib.mkDefault null;
-      })
-      (lib.mkIf (cfg.keyFile != null) {
-        clientID = lib.mkDefault null;
-      })
+    assertions = [
+      {
+        assertion = cfg.clientID != null || cfg.keyFile != null;
+        message = "Either services.oauth2-proxy.clientID or services.oauth2-proxy.keyFile must be specified.";
+      }
+      {
+        assertion = cfg.clientSecretFile != null || cfg.keyFile != null;
+        message = "Either services.oauth2-proxy.clientSecretFile or services.oauth2-proxy.keyFile must be specified.";
+      }
+      {
+        assertion = cfg.cookie.secretFile != null || cfg.keyFile != null;
+        message = "Either services.oauth2-proxy.cookie.secretFile or services.oauth2-proxy.keyFile must be specified.";
+      }
     ];
 
     users.users.oauth2-proxy = {
