From: "N4CH723HR3R" <n4ch7@n3831.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] nixos/i2pd: add one-d-wide and N4CH723HR3R (me) as maintainer
Date: Thu, 22 Jan 2026 18:31:32 +0000
Message-ID: <482771.patch.0d06e509248d@nixpkgs.nixlore.dev>
In-Reply-To: <482771@nixpkgs.nixlore.dev>
References: <482771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482771/commits/0d06e509248d6c8e175aa107f4f91447e8b2e684
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also use more conventions and fix a bug
---
 nixos/modules/services/networking/i2pd.nix | 32 ++++++++++++++--------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 4cca3348ba96..b0e2e08c6725 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -7,6 +7,7 @@
 
 with lib;
 let
+  cfg = config.services.i2pd;
   # Similar to types.enum of `attrNames attrset` but maps merged result to `attrset.${value}`
   attrEnum =
     attrset:
@@ -51,12 +52,19 @@ let
   };
 in
 {
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      N4CH723HR3R
+      one-d-wide
+    ];
+  };
   ###### Interface #####
 
   options.services.i2pd =
     let
       # Type for free-form configuration options
-      format = rec {
+      settingsFormat = rec {
         type =
           with types;
           let
@@ -145,13 +153,14 @@ in
         default = true;
         description = mdDoc "If true, i2pd will be restarted on failure (does not affect clean exit)";
       };
-      config = mkOption {
+      settings = mkOption {
         description = mdDoc ''
           Free-form main i2pd configuration. Options are passed to `i2pd.conf`.
           See `https://i2pd.readthedocs.io/en/latest/user-guide/configuration/`
         '';
+        default = { };
         type = types.submodule {
-          freeformType = format.type;
+          freeformType = settingsFormat.type;
           options = {
             loglevel = mkOption {
               type = types.enum [
@@ -217,7 +226,7 @@ in
         '';
         type = types.attrsOf (
           types.submodule {
-            freeformType = format.type;
+            freeformType = settingsFormat.type;
             options = {
               host = mkOption {
                 type = types.either types.str credential.type;
@@ -246,7 +255,7 @@ in
         '';
         type = types.attrsOf (
           types.submodule {
-            freeformType = format.type;
+            freeformType = settingsFormat.type;
             options = {
               port = mkOption {
                 type = types.port;
@@ -298,7 +307,7 @@ in
           { config, ... }:
           {
             config.assertions = forEach options (option: {
-              assertion = !hasAttrByPath (splitString "." option) config;
+              assertion = (!hasAttrByPath (splitString "." option) config);
               message = "The option definition `config.${option}` no longer has any effect; please remove it.\n${message}";
             });
           }
@@ -306,7 +315,7 @@ in
       ];
     in
     deprecate "This option is defined by the `i2pd` module implementation." (
-      map (v: "services.i2pd.config.${v}") [
+      map (v: "services.i2pd.settings.${v}") [
         "conf"
         "tunconf"
         "pidfile"
@@ -322,7 +331,6 @@ in
 
   config =
     let
-      cfg = config.services.i2pd;
 
       /*
         Configuration generator
@@ -330,7 +338,7 @@ in
         *   * Out-of-section options are allowed and printed on top of a file.
         *   * Nested sub-values (`a.b.c = ...`) coerced to (`"a.b.c" = ...`).
       */
-      format =
+      settingsFormat =
         let
           print =
             v: if isList v then concatMapStringsSep "," print v else generators.mkValueStringDefault { } v;
@@ -402,7 +410,7 @@ in
           scan = attrs: forEach (collect (credential.type.check) attrs) (getAttr credential.attributeName);
         in
         concatMap scan [
-          cfg.config
+          cfg.settings
           cfg.clientTunnels
           cfg.serverTunnels
         ];
@@ -454,11 +462,11 @@ in
               (
                 "%T/conf="
                 # "%T" is temporary directory (usually `/tmp`)
-                + validate.config (format.config.generate "i2pd.conf" (credential.finalize cfg.config))
+                + validate.config (settingsFormat.config.generate "i2pd.conf" (credential.finalize cfg.config))
               )
               (
                 "%T/tunconf="
-                + format.tunnels.generate "i2pd-tunnels.conf" (
+                + settingsFormat.tunnels.generate "i2pd-tunnels.conf" (
                   mapAttrs' (k: v: nameValuePair "client-${k}" (v // { "type" = "client"; })) (
                     credential.finalize cfg.clientTunnels
                   )
