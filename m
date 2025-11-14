From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ipa: remove top-level with lib
Date: Fri, 14 Nov 2025 17:36:27 +0000
Message-ID: <461646.patch.55429caa64ad@nixpkgs.nixlore.dev>
In-Reply-To: <461646@nixpkgs.nixlore.dev>
References: <461646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461646/commits/55429caa64adc130cfa9e9e448e228c390dae2a9
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ipa.nix | 68 +++++++++++++++++-----------------
 1 file changed, 34 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index cd67f9d8516c..f1308877bedd 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -4,7 +4,7 @@
   pkgs,
   ...
 }:
-with lib;
+
 let
   cfg = config.security.ipa;
 
@@ -30,17 +30,17 @@ in
 {
   options = {
     security.ipa = {
-      enable = mkEnableOption "FreeIPA domain integration";
+      enable = lib.mkEnableOption "FreeIPA domain integration";
 
-      certificate = mkOption {
-        type = types.package;
+      certificate = lib.mkOption {
+        type = lib.types.package;
         description = ''
           IPA server CA certificate.
 
           Use `nix-prefetch-url http://$server/ipa/config/ca.crt` to
           obtain the file and the hash.
         '';
-        example = literalExpression ''
+        example = lib.literalExpression ''
           pkgs.fetchurl {
             url = "http://ipa.example.com/ipa/config/ca.crt";
             hash = lib.fakeHash;
@@ -48,87 +48,87 @@ in
         '';
       };
 
-      domain = mkOption {
-        type = types.str;
+      domain = lib.mkOption {
+        type = lib.types.str;
         example = "example.com";
         description = "Domain of the IPA server.";
       };
 
-      realm = mkOption {
-        type = types.str;
+      realm = lib.mkOption {
+        type = lib.types.str;
         example = "EXAMPLE.COM";
         description = "Kerberos realm.";
       };
 
-      server = mkOption {
-        type = types.str;
+      server = lib.mkOption {
+        type = lib.types.str;
         example = "ipa.example.com";
         description = "IPA Server hostname.";
       };
 
-      basedn = mkOption {
-        type = types.str;
+      basedn = lib.mkOption {
+        type = lib.types.str;
         example = "dc=example,dc=com";
         description = "Base DN to use when performing LDAP operations.";
       };
 
-      offlinePasswords = mkOption {
-        type = types.bool;
+      offlinePasswords = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Whether to store offline passwords when the server is down.";
       };
 
-      cacheCredentials = mkOption {
-        type = types.bool;
+      cacheCredentials = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Whether to cache credentials.";
       };
 
-      ipaHostname = mkOption {
-        type = types.str;
+      ipaHostname = lib.mkOption {
+        type = lib.types.str;
         example = "myworkstation.example.com";
         default =
           if config.networking.domain != null then
             config.networking.fqdn
           else
             "${config.networking.hostName}.${cfg.domain}";
-        defaultText = literalExpression ''
+        defaultText = lib.literalExpression ''
           if config.networking.domain != null then config.networking.fqdn
           else "''${networking.hostName}.''${security.ipa.domain}"
         '';
         description = "Fully-qualified hostname used to identify this host in the IPA domain.";
       };
 
-      ifpAllowedUids = mkOption {
-        type = types.listOf types.str;
+      ifpAllowedUids = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [ "root" ];
         description = "A list of users allowed to access the ifp dbus interface.";
       };
 
       dyndns = {
-        enable = mkOption {
-          type = types.bool;
+        enable = lib.mkOption {
+          type = lib.types.bool;
           default = true;
           description = "Whether to enable FreeIPA automatic hostname updates.";
         };
 
-        interface = mkOption {
-          type = types.str;
+        interface = lib.mkOption {
+          type = lib.types.str;
           example = "eth0";
           default = "*";
           description = "Network interface to perform hostname updates through.";
         };
       };
 
-      chromiumSupport = mkOption {
-        type = types.bool;
+      chromiumSupport = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = "Whether to whitelist the FreeIPA domain in Chromium.";
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         assertion = !config.security.krb5.enable;
@@ -194,7 +194,7 @@ in
 
       "ldap.conf".source = ldapConf;
 
-      "chromium/policies/managed/freeipa.json" = mkIf cfg.chromiumSupport {
+      "chromium/policies/managed/freeipa.json" = lib.mkIf cfg.chromiumSupport {
         text = builtins.toJSON {
           AuthServerWhitelist = "*.${cfg.domain}";
         };
@@ -251,7 +251,7 @@ in
 
           cache_credentials = cfg.cacheCredentials;
           krb5_store_password_if_offline = cfg.offlinePasswords;
-          krb5_realm = lib.mkIf ((toLower cfg.domain) != (toLower cfg.realm)) cfg.realm;
+          krb5_realm = lib.mkIf ((lib.toLower cfg.domain) != (lib.toLower cfg.realm)) cfg.realm;
 
           dyndns_update = cfg.dyndns.enable;
           dyndns_iface = cfg.dyndns.interface;
@@ -282,13 +282,13 @@ in
 
         ifp = {
           user_attributes = "+mail, +telephoneNumber, +givenname, +sn, +lock";
-          allowed_uids = concatStringsSep ", " cfg.ifpAllowedUids;
+          allowed_uids = lib.concatStringsSep ", " cfg.ifpAllowedUids;
         };
       };
     };
 
-    networking.timeServers = singleton cfg.server;
+    networking.timeServers = lib.singleton cfg.server;
 
-    security.pki.certificateFiles = singleton cfg.certificate;
+    security.pki.certificateFiles = lib.singleton cfg.certificate;
   };
 }
