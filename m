From: "daimond113" <contact@daimond113.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/oauth2-proxy: add support for -file options
Date: Sun, 14 Dec 2025 16:24:26 +0000
Message-ID: <470783.patch.79bfd80c0cda@nixpkgs.nixlore.dev>
In-Reply-To: <470783@nixpkgs.nixlore.dev>
References: <470783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470783/commits/79bfd80c0cda9e79ab31a14a1a0e1aa4a29fef46
X-GitHub-Login: daimond113
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/security/oauth2-proxy.nix        | 39 ++++++++++++++++---
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/oauth2-proxy.nix b/nixos/modules/services/security/oauth2-proxy.nix
index 658a356cc51c..954ba7485535 100644
--- a/nixos/modules/services/security/oauth2-proxy.nix
+++ b/nixos/modules/services/security/oauth2-proxy.nix
@@ -47,6 +47,7 @@ let
       basic-auth-password = basicAuthPassword;
       client-id = clientID;
       client-secret = clientSecret;
+      client-secret-file = if clientSecretFile != null then "%d/client-secret" else null;
       custom-templates-dir = customTemplatesDir;
       email-domain = email.domains;
       http-address = httpAddress;
@@ -74,6 +75,7 @@ let
           secret
           refresh
           ;
+        secret-file = if cookie.secretFile != null then "%d/cookie-secret" else null;
         httponly = cookie.httpOnly;
       };
       set-xauthrequest = setXauthrequest;
@@ -181,6 +183,15 @@ in
       '';
     };
 
+    clientSecretFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Alternative to `clientSecret`: path to a file containing the OAuth Client Secret.
+      '';
+      example = "/run/keys/oauth2-client-secret";
+    };
+
     skipAuthRegexes = lib.mkOption {
       type = lib.types.listOf lib.types.str;
       default = [ ];
@@ -430,6 +441,15 @@ in
         '';
       };
 
+      secretFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        description = ''
+          Alternative to `secret`: path to a file containing the cookie secret.
+        '';
+        example = "/run/keys/oauth2-cookie-secret";
+      };
+
       secure = lib.mkOption {
         type = lib.types.bool;
         default = true;
@@ -598,11 +618,17 @@ in
   ];
 
   config = lib.mkIf cfg.enable {
-    services.oauth2-proxy = lib.mkIf (cfg.keyFile != null) {
-      clientID = lib.mkDefault null;
-      clientSecret = lib.mkDefault null;
-      cookie.secret = lib.mkDefault null;
-    };
+    services.oauth2-proxy = lib.mkMerge [
+      (lib.mkIf (cfg.keyFile != null || cfg.clientSecretFile != null) {
+        clientSecret = lib.mkDefault null;
+      })
+      (lib.mkIf (cfg.keyFile != null || cfg.cookie.secretFile != null) {
+        cookie.secret = lib.mkDefault null;
+      })
+      (lib.mkIf (cfg.keyFile != null) {
+        clientID = lib.mkDefault null;
+      })
+    ];
 
     users.users.oauth2-proxy = {
       description = "OAuth2 Proxy";
@@ -633,6 +659,9 @@ in
           Restart = "always";
           ExecStart = "${lib.getExe cfg.package} ${configString}";
           EnvironmentFile = lib.mkIf (cfg.keyFile != null) cfg.keyFile;
+          LoadCredential =
+            lib.optional (cfg.clientSecretFile != null) "client-secret:${cfg.clientSecretFile}"
+            ++ lib.optional (cfg.cookie.secretFile != null) "cookie-secret:${cfg.cookie.secretFile}";
         };
       };
   };
