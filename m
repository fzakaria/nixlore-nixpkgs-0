From: "Aras14HD" <aras@aras14.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/automx2: add domains option To support multiple email domains Removes previous domain option
Date: Sat, 28 Nov 2026 11:59:40 +0000
Message-ID: <594550.patch.7935ace51dac@nixpkgs.nixlore.dev>
In-Reply-To: <594550@nixpkgs.nixlore.dev>
References: <594550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594550/commits/7935ace51dacd45f3ee04ad3563071fff412f49f
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 47 +++++++++++++++----------
 1 file changed, 28 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 2cfb5f491341..1ba3c23afef0 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -10,6 +10,14 @@ let
   format = pkgs.formats.json { };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "automx2"
+      "domain"
+    ] "Please use `services.automx2.domains` instead.")
+  ];
+
   options = {
     services.automx2 = {
       enable = lib.mkEnableOption "automx2";
@@ -19,11 +27,11 @@ in
         "automx2"
       ] { };
 
-      domain = lib.mkOption {
-        type = lib.types.str;
-        example = "example.com";
+      domains = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        example = [ "example.com" ];
         description = ''
-          E-Mail-Domain for which mail client autoconfig/autoconfigure should be set up.
+          E-Mail-Domains for which mail client autoconfig/autoconfigure should be set up.
           The `autoconfig` and `autodiscover` subdomains are automatically prepended and set up with ACME.
           The names of those domains are hardcoded in the mail clients and are not configurable.
         '';
@@ -44,25 +52,26 @@ in
       };
     };
   };
-
   config = lib.mkIf cfg.enable {
     services.nginx = {
       enable = true;
-      virtualHosts = {
-        "autoconfig.${cfg.domain}" = {
-          enableACME = true;
-          forceSSL = true;
-          serverAliases = [ "autodiscover.${cfg.domain}" ];
-          locations = {
-            "/".proxyPass = "http://127.0.0.1:${toString cfg.port}/";
-            "/initdb".extraConfig = ''
-              # Limit access to clients connecting from localhost
-              allow 127.0.0.1;
-              deny all;
-            '';
+      virtualHosts = lib.attrsets.mergeAttrsList (
+        lib.lists.forEach cfg.domains (domain: {
+          "autoconfig.${domain}" = {
+            enableACME = true;
+            forceSSL = true;
+            serverAliases = [ "autodiscover.${domain}" ];
+            locations = {
+              "/".proxyPass = "http://127.0.0.1:${toString cfg.port}/";
+              "/initdb".extraConfig = ''
+                # Limit access to clients connecting from localhost
+                allow 127.0.0.1;
+                deny all;
+              '';
+            };
           };
-        };
-      };
+        })
+      );
     };
 
     systemd.services.automx2 = {
