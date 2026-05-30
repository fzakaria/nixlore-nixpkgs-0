From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/pangolin: render default settings in option search
Date: Sat, 30 May 2026 22:15:17 +0000
Message-ID: <526147.patch.32876ee7a302@nixpkgs.nixlore.dev>
In-Reply-To: <526147@nixpkgs.nixlore.dev>
References: <526147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526147/commits/32876ee7a3021738b4b4412099b5913f4714dcf8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df7bd84cc51a1bc056c3b97f39644eebf7666f46)
---
 .../modules/services/networking/pangolin.nix  | 60 ++++++++++++-------
 1 file changed, 39 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 1dce42fdb2ad..354e496cab02 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -9,7 +9,7 @@
 let
   cfg = config.services.pangolin;
   format = pkgs.formats.yaml { };
-  finalSettings = lib.attrsets.recursiveUpdate pangolinConf cfg.settings;
+  finalSettings = lib.attrsets.recursiveUpdate options.services.pangolin.settings.default cfg.settings;
   cfgFile = format.generate "config.yml" finalSettings;
   # override the type to allow for optionality
   nullOrOpt = t: lib.types.nullOr t // { _optional = true; };
@@ -33,25 +33,6 @@ let
       fi
     '';
   };
-
-  pangolinConf = {
-    app.dashboard_url = "https://${cfg.dashboardDomain}";
-    domains.domain1 = {
-      base_domain = cfg.baseDomain;
-      prefer_wildcard_cert = false;
-    };
-    server = {
-      external_port = 3000;
-      internal_port = 3001;
-      next_port = 3002;
-      integration_port = 3003;
-      # needs to be set, otherwise this fails silently
-      # see https://github.com/fosrl/newt/issues/37
-      internal_hostname = "localhost";
-    };
-    gerbil.base_endpoint = cfg.dashboardDomain;
-    flags.enable_integration_api = false;
-  };
 in
 {
   options.services = {
@@ -61,7 +42,44 @@ in
 
       settings = lib.mkOption {
         inherit (format) type;
-        default = { };
+        default = {
+          app.dashboard_url = "https://${cfg.dashboardDomain}";
+          domains.domain1 = {
+            base_domain = cfg.baseDomain;
+            prefer_wildcard_cert = false;
+          };
+          server = {
+            external_port = 3000;
+            internal_port = 3001;
+            next_port = 3002;
+            integration_port = 3003;
+            # needs to be set, otherwise this fails silently
+            # see https://github.com/fosrl/newt/issues/37
+            internal_hostname = "localhost";
+          };
+          gerbil.base_endpoint = cfg.dashboardDomain;
+          flags.enable_integration_api = false;
+        };
+        defaultText = lib.literalExpression ''
+          {
+            app.dashboard_url = "https://''${config.services.pangolin.dashboardDomain}";
+            domains.domain1 = {
+              base_domain = cfg.baseDomain;
+              prefer_wildcard_cert = false;
+            };
+            server = {
+              external_port = 3000;
+              internal_port = 3001;
+              next_port = 3002;
+              integration_port = 3003;
+              # needs to be set, otherwise this fails silently
+              # see https://github.com/fosrl/newt/issues/37
+              internal_hostname = "localhost";
+            };
+            gerbil.base_endpoint = config.services.pangolin.dashboardDomain;
+            flags.disable_signup_without_invite = true;
+          }
+        '';
         description = ''
           Additional attributes to be merged with the configuration options and written to Pangolin's {file}`config.yml` file.
         '';
