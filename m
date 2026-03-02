From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/roundcube: remove deprecated password option
Date: Mon, 02 Mar 2026 02:31:53 +0000
Message-ID: <495685.patch.0d5b19814cc4@nixpkgs.nixlore.dev>
In-Reply-To: <495685@nixpkgs.nixlore.dev>
References: <495685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495685/commits/0d5b19814cc42afc7b0292e56441e9fb82a5e75d
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecated by 20.03:
52cf727a53ff1805da0da9ef86ecc27e20c3d335
---
 nixos/modules/services/mail/roundcube.nix | 21 ++++++++-------------
 nixos/tests/roundcube.nix                 |  2 +-
 2 files changed, 9 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index fe1eacafebbd..da6fb416823a 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -16,6 +16,14 @@ let
   };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "roundcube" "database" "postgresql" "password" ] ''
+      Use `services.roundcube.database.passwordFile` instead.
+
+      As with all `password` options, it was insecure: the value was stored as world readable in the Nix store.
+    '')
+  ];
+
   options.services.roundcube = {
     enable = lib.mkOption {
       type = lib.types.bool;
@@ -58,11 +66,6 @@ in
           permissions.
         '';
       };
-      password = lib.mkOption {
-        type = lib.types.str;
-        description = "Password for the postgresql connection. Do not use: the password will be stored world readable in the store; use `passwordFile` instead.";
-        default = "";
-      };
       passwordFile = lib.mkOption {
         type = lib.types.path;
         example = lib.literalExpression ''
@@ -132,14 +135,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    # backward compatibility: if password is set but not passwordFile, make one.
-    services.roundcube.database.passwordFile = lib.mkIf (!localDB && cfg.database.password != "") (
-      lib.mkDefault "${pkgs.writeText "roundcube-password" cfg.database.password}"
-    );
-    warnings =
-      lib.optional (!localDB && cfg.database.password != "")
-        "services.roundcube.database.password is deprecated and insecure; use services.roundcube.database.passwordFile instead";
-
     environment.etc."roundcube/config.inc.php".text = ''
       <?php
 
diff --git a/nixos/tests/roundcube.nix b/nixos/tests/roundcube.nix
index fd9c72915943..bd0ac224b575 100644
--- a/nixos/tests/roundcube.nix
+++ b/nixos/tests/roundcube.nix
@@ -12,7 +12,7 @@
         services.roundcube = {
           enable = true;
           hostName = "roundcube";
-          database.password = "not production";
+          database.passwordFile = pkgs.writeText "roundcube-test-password.txt" "not production";
           package = pkgs.roundcube.withPlugins (plugins: [ plugins.persistent_login ]);
           plugins = [ "persistent_login" ];
           dicts = with pkgs.aspellDicts; [
