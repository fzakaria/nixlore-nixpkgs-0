From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] lemmy: follow packaging and module guidelines
Date: Sat, 07 Nov 2026 17:48:37 +0000
Message-ID: <584605.patch.db7f028a644a@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/db7f028a644aa5b09fd186d989486df9473fb3af
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the module-level `with lib`. Require settings.hostname
instead of defaulting a string option to null. Fix package
meta.description and remove unused derivation attrs.

Assisted-by: Grok Build (xAI Grok 4.6)
(cherry picked from commit 4527cad2dcc5625c9f9c9c67f2f574fce7402938)
---
 nixos/modules/services/web-apps/lemmy.nix | 98 +++++++++++------------
 pkgs/servers/web-apps/lemmy/server.nix    | 18 +++--
 pkgs/servers/web-apps/lemmy/ui.nix        |  5 +-
 3 files changed, 60 insertions(+), 61 deletions(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index 3eed7f1c431b..accfe8a892bc 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -5,21 +5,20 @@
   utils,
   ...
 }:
-with lib;
 let
   cfg = config.services.lemmy;
   settingsFormat = pkgs.formats.json { };
 in
 {
-  meta.maintainers = with maintainers; [
+  meta.maintainers = with lib.maintainers; [
     happysalada
     lucasew
   ];
-  meta.teams = [ teams.ngi ];
+  meta.teams = [ lib.teams.ngi ];
   meta.doc = ./lemmy.md;
 
   imports = [
-    (mkRemovedOptionModule [
+    (lib.mkRemovedOptionModule [
       "services"
       "lemmy"
       "jwtSecretPath"
@@ -28,92 +27,93 @@ in
 
   options.services.lemmy = {
 
-    enable = mkEnableOption "lemmy a federated alternative to reddit in rust";
+    enable = lib.mkEnableOption "Lemmy, a federated alternative to Reddit";
 
     server = {
-      package = mkPackageOption pkgs "lemmy-server" { };
+      package = lib.mkPackageOption pkgs "lemmy-server" { };
     };
 
     ui = {
-      package = mkPackageOption pkgs "lemmy-ui" { };
+      package = lib.mkPackageOption pkgs "lemmy-ui" { };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 1234;
         description = "Port where lemmy-ui should listen for incoming requests.";
       };
     };
 
-    caddy.enable = mkEnableOption "exposing lemmy with the caddy reverse proxy";
-    nginx.enable = mkEnableOption "exposing lemmy with the nginx reverse proxy";
+    caddy.enable = lib.mkEnableOption "exposing Lemmy with the Caddy reverse proxy";
+    nginx.enable = lib.mkEnableOption "exposing Lemmy with the nginx reverse proxy";
 
     database = {
-      createLocally = mkEnableOption "creation of database on the instance";
+      createLocally = lib.mkEnableOption "creation of a local PostgreSQL database";
 
-      uri = mkOption {
-        type = with types; nullOr str;
+      uri = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
+        example = "postgres:///lemmy?host=/run/postgresql&user=lemmy";
         description = "The connection URI to use. Takes priority over the configuration file if set.";
       };
 
-      uriFile = mkOption {
-        type = with types; nullOr path;
+      uriFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = "File which contains the database uri.";
       };
     };
 
-    pictrsApiKeyFile = mkOption {
-      type = with types; nullOr path;
+    pictrsApiKeyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = "File which contains the value of `pictrs.api_key`.";
     };
 
-    smtpPasswordFile = mkOption {
-      type = with types; nullOr path;
+    smtpPasswordFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = "File which contains the value of `email.smtp_password`.";
     };
 
-    adminPasswordFile = mkOption {
-      type = with types; nullOr path;
+    adminPasswordFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
       default = null;
       description = "File which contains the value of `setup.admin_password`.";
     };
 
-    settings = mkOption {
+    settings = lib.mkOption {
       default = { };
       description = "Lemmy configuration";
 
-      type = types.submodule {
+      type = lib.types.submodule {
         freeformType = settingsFormat.type;
 
-        options.hostname = mkOption {
-          type = types.str;
-          default = null;
-          description = "The domain name of your instance (eg 'lemmy.ml').";
+        options.hostname = lib.mkOption {
+          type = lib.types.str;
+          example = "lemmy.ml";
+          description = "Public domain name of the instance.";
         };
 
-        options.port = mkOption {
-          type = types.port;
+        options.port = lib.mkOption {
+          type = lib.types.port;
           default = 8536;
-          description = "Port where lemmy should listen for incoming requests.";
+          description = "Port where Lemmy should listen for incoming requests.";
         };
 
         options.captcha = {
-          enabled = mkOption {
-            type = types.bool;
+          enabled = lib.mkOption {
+            type = lib.types.bool;
             default = true;
-            description = "Enable Captcha.";
+            description = "Whether to enable captcha.";
           };
-          difficulty = mkOption {
-            type = types.enum [
+          difficulty = lib.mkOption {
+            type = lib.types.enum [
               "easy"
               "medium"
               "hard"
             ];
             default = "medium";
-            description = "The difficultly of the captcha to solve.";
+            description = "Difficulty of the captcha to solve.";
           };
         };
       };
@@ -158,7 +158,7 @@ in
       services.lemmy.settings =
         lib.attrsets.recursiveUpdate
           (
-            mapAttrs (name: mkDefault) {
+            lib.mapAttrs (name: lib.mkDefault) {
               bind = "127.0.0.1";
               tls_enabled = true;
               pictrs = {
@@ -176,7 +176,7 @@ in
               rate_limit.image_per_second = 3600;
             }
             // {
-              database = mapAttrs (name: mkDefault) {
+              database = lib.mapAttrs (name: lib.mkDefault) {
                 user = "lemmy";
                 host = "/run/postgresql";
                 port = 5432;
@@ -193,7 +193,7 @@ in
           );
       # the option name is the id of the credential loaded by LoadCredential
 
-      services.postgresql = mkIf cfg.database.createLocally {
+      services.postgresql = lib.mkIf cfg.database.createLocally {
         enable = true;
         ensureDatabases = [ cfg.settings.database.database ];
         ensureUsers = [
@@ -206,8 +206,8 @@ in
 
       services.pict-rs.enable = true;
 
-      services.caddy = mkIf cfg.caddy.enable {
-        enable = mkDefault true;
+      services.caddy = lib.mkIf cfg.caddy.enable {
+        enable = lib.mkDefault true;
         virtualHosts."${cfg.settings.hostname}" = {
           extraConfig = ''
             handle_path /static/* {
@@ -244,8 +244,8 @@ in
         };
       };
 
-      services.nginx = mkIf cfg.nginx.enable {
-        enable = mkDefault true;
+      services.nginx = lib.mkIf cfg.nginx.enable {
+        enable = lib.mkDefault true;
         virtualHosts."${cfg.settings.hostname}".locations =
           let
             ui = "http://127.0.0.1:${toString cfg.ui.port}";
@@ -295,8 +295,8 @@ in
         }
         {
           assertion =
-            (!(hasAttrByPath [ "federation" ] cfg.settings))
-            && (!(hasAttrByPath [ "federation" "enabled" ] cfg.settings));
+            (!(lib.hasAttrByPath [ "federation" ] cfg.settings))
+            && (!(lib.hasAttrByPath [ "federation" "enabled" ] cfg.settings));
           message = "`services.lemmy.settings.federation` was removed in 0.17.0 and no longer has any effect";
         }
         {
@@ -319,7 +319,7 @@ in
               if cfg.database.uri != null then
                 cfg.database.uri
               else
-                (mkIf (cfg.database.createLocally) "postgres:///lemmy?host=/run/postgresql&user=lemmy");
+                (lib.mkIf cfg.database.createLocally "postgres:///lemmy?host=/run/postgresql&user=lemmy");
           };
 
           documentation = [
@@ -335,7 +335,7 @@ in
 
           # substitute secrets and prevent others from reading the result
           # if somehow $CREDENTIALS_DIRECTORY is not set we fail
-          preStart = mkIf (secrets != { }) ''
+          preStart = lib.mkIf (secrets != { }) ''
             set -u
             umask u=rw,g=,o=
             cd "$CREDENTIALS_DIRECTORY"
@@ -381,7 +381,7 @@ in
         serviceConfig = {
           DynamicUser = true;
           WorkingDirectory = "${cfg.ui.package}";
-          ExecStart = "${pkgs.lib.getExe pkgs.nodejs-slim} ${cfg.ui.package}/dist/js/server.js";
+          ExecStart = "${lib.getExe pkgs.nodejs-slim} ${cfg.ui.package}/dist/js/server.js";
         };
       };
     };
diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
index 5a6a0b71f916..472b4036854b 100644
--- a/pkgs/servers/web-apps/lemmy/server.nix
+++ b/pkgs/servers/web-apps/lemmy/server.nix
@@ -14,20 +14,20 @@ let
   pinData = lib.importJSON ./pin.json;
   version = pinData.serverVersion;
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   inherit version;
   pname = "lemmy-server";
 
   src = fetchFromGitHub {
     owner = "LemmyNet";
     repo = "lemmy";
-    rev = version;
+    tag = finalAttrs.version;
     hash = pinData.serverHash;
     fetchSubmodules = true;
   };
 
   preConfigure = ''
-    echo 'pub const VERSION: &str = "${version}";' > crates/utils/src/version.rs
+    echo 'pub const VERSION: &str = "${finalAttrs.version}";' > crates/utils/src/version.rs
   '';
 
   cargoHash = pinData.serverCargoHash;
@@ -69,15 +69,17 @@ rustPlatform.buildRustPackage rec {
 
   # This gets installed automatically by cargoInstallHook,
   # but we don't actually need it, and it leaks a reference to rustc.
-  postInstall = lib.optionals (!stdenv.hostPlatform.isDarwin) ''
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     rm $out/lib/libhtml2md.so
   '';
 
-  passthru.updateScript = ./update.py;
-  passthru.tests.lemmy-server = nixosTests.lemmy;
+  passthru = {
+    updateScript = ./update.py;
+    tests.lemmy-server = nixosTests.lemmy;
+  };
 
   meta = {
-    description = "🐀 Building a federated alternative to reddit in rust";
+    description = "Federated link aggregator and forum";
     homepage = "https://join-lemmy.org/";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
@@ -89,4 +91,4 @@ rustPlatform.buildRustPackage rec {
     teams = [ lib.teams.ngi ];
     mainProgram = "lemmy_server";
   };
-}
+})
diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
index d4defcff2447..d0ef5b80d54c 100644
--- a/pkgs/servers/web-apps/lemmy/ui.nix
+++ b/pkgs/servers/web-apps/lemmy/ui.nix
@@ -39,7 +39,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     vips
   ];
 
-  extraBuildInputs = [ libsass ];
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
@@ -75,15 +74,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     done
   '';
 
-  distPhase = "true";
-
   passthru = {
     updateScript = ./update.py;
     tests.lemmy-ui = nixosTests.lemmy;
   };
 
   meta = {
-    description = "Building a federated alternative to reddit in rust";
+    description = "Web frontend for a federated link aggregator";
     homepage = "https://join-lemmy.org/";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
