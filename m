From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/bulwark: freeform & removing some unimportant options
Date: Fri, 27 Mar 2026 18:59:57 +0000
Message-ID: <504200.patch.a6ec8aafe9e6@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200/commits/a6ec8aafe9e6bdedcd574bb017217b9aa55445e4
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 35 +++++----------------
 1 file changed, 8 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 0a68d683dc79..6978b56429f0 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -146,6 +146,8 @@ in
           };
           jmapServers = mkOption {
             type = attrsOf (submodule {
+              freeformType = format.type;
+
               options = {
                 label = mkOption {
                   type = str;
@@ -188,16 +190,10 @@ in
             '';
           };
 
-          searchEngineIndexing = mkOption {
-            type = bool;
-            default = false;
-            description = ''
-              Allow search engines to index this webmail. Off (the default) sends noindex/nofollow in the page head, recommended for private deployments.
-            '';
-          };
-
           oauth = mkOption {
             type = submodule {
+              freeformType = format.type;
+
               options = {
                 enabled = mkOption {
                   type = bool;
@@ -252,7 +248,7 @@ in
               config = mkIf config.enabled { };
             };
             default = { };
-            description = "OAuth / OpenID Connect";
+            description = "OAuth / OpenID Connect. Options are prefixed with `oauth` and the `oauth` submodule is flattened, so `oauth.clientId` turns to `oauthClientId`.";
           };
 
           autoSsoEnabled = mkOption {
@@ -260,23 +256,6 @@ in
             default = false;
             description = "Automatically redirect to SSO provider on load.";
           };
-          cookieSameSite = mkOption {
-            type = enum [
-              "lax"
-              "strict"
-              "none"
-            ];
-            default = "lax";
-            description = "Value of the `SameSite` attribute for the session cookie.";
-          };
-          allowedFrameAncestors = mkOption {
-            type = nullOr str;
-            description = "Specifiy the CSP `frame-ancestors` directive.";
-          };
-          parentOrigin = mkOption {
-            type = nullOr str;
-            description = "Parent Origin for embedded mode communication";
-          };
 
           sessionSecretFile = mkOption {
             type = nullOr str;
@@ -369,11 +348,13 @@ in
         };
       };
       default = { };
-      description = "Bulwark configuration";
+      description = "Bulwark configuration. Check [the example env configuration](https://github.com/bulwarkmail/webmail/blob/1.8.1/.env.example) for more configuration options, keys are written in camel case. ";
     };
 
     admin = mkOption {
       type = nullOr (submodule {
+        freeformType = format.type;
+
         options = {
           passwordHashFile = mkOption {
             type = str;
