From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mtprotoproxy: use rfc-042 style settings
Date: Wed, 10 Jun 2026 11:49:42 +0000
Message-ID: <530320.patch.285333051390@nixpkgs.nixlore.dev>
In-Reply-To: <530320@nixpkgs.nixlore.dev>
References: <530320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530320/commits/285333051390785e7b978f613e171fe5d848dbb1
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../services/networking/mtprotoproxy.nix      | 156 ++++++++----------
 2 files changed, 73 insertions(+), 85 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0e6e53e62a83..ced163ab049a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -506,6 +506,8 @@
 
 - `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
 
+- `services.mtprotoproxy.extraConfig`, `services.mtprotoproxy.adTag`, `services.mtprotoproxy.users` and `services.mtprotoproxy.port` have been removed in favor of [`services.mtprotoproxy.settings`](#opt-services.mtprotoproxy.settings).
+
 - `services.sickbeard` has been removed because all remaining compatible forks were removed from Nixpkgs due to security concerns. See [#560697](https://github.com/NixOS/nixpkgs/issues/560697) for details.
 
 - `services.nginx` has a new option to set the number of worker processes to launch. It's set by default to `auto` instead of the previous default `1`. Make sure to remove `worker_processes` from your own config (e.g. `services.nginx.appendConfig`) as nginx doesn't allow more than one definition.
diff --git a/nixos/modules/services/networking/mtprotoproxy.nix b/nixos/modules/services/networking/mtprotoproxy.nix
index 2efe5af6f4b2..382645a60e6c 100644
--- a/nixos/modules/services/networking/mtprotoproxy.nix
+++ b/nixos/modules/services/networking/mtprotoproxy.nix
@@ -4,110 +4,98 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
+  inherit (lib)
+    types
+    mkEnableOption
+    mkOption
+    mkIf
+    mkRemovedOptionModule
+    ;
 
   cfg = config.services.mtprotoproxy;
 
-  configOpts = {
-    PORT = cfg.port;
-    USERS = cfg.users;
-    SECURE_ONLY = cfg.secureOnly;
-  }
-  // lib.optionalAttrs (cfg.adTag != null) { AD_TAG = cfg.adTag; }
-  // cfg.extraConfig;
-
-  convertOption =
-    opt:
-    if isString opt || isInt opt then
-      builtins.toJSON opt
-    else if isBool opt then
-      if opt then "True" else "False"
-    else if isList opt then
-      "[" + concatMapStringsSep "," convertOption opt + "]"
-    else if isAttrs opt then
-      "{"
-      + concatStringsSep "," (
-        mapAttrsToList (name: opt: "${builtins.toJSON name}: ${convertOption opt}") opt
-      )
-      + "}"
-    else
-      throw "Invalid option type";
-
-  configFile = pkgs.writeText "config.py" (
-    concatStringsSep "\n" (mapAttrsToList (name: opt: "${name} = ${convertOption opt}") configOpts)
-  );
-
+  settingsFormat = pkgs.formats.pythonVars { };
+  configFile = settingsFormat.generate "config.py" cfg.settings;
 in
-
 {
-
-  ###### interface
+  imports = [
+    (mkRemovedOptionModule [ "services" "mtprotoproxy" "port" ] ''
+      The mtprotoproxy module now uses RFC-42-style settings, please use
+      `services.mtprotoproxy.settings.PORT` instead.
+    '')
+    (mkRemovedOptionModule [ "services" "mtprotoproxy" "adTag" ] ''
+      The mtprotoproxy module now uses RFC-42-style settings, please use
+      `services.mtprotoproxy.settings.AD_TAG` instead.
+    '')
+    (mkRemovedOptionModule [ "services" "mtprotoproxy" "users" ] ''
+      The mtprotoproxy module now uses RFC-42-style settings, please use
+      `services.mtprotoproxy.settings.USERS` instead.
+    '')
+    (mkRemovedOptionModule [ "services" "mtprotoproxy" "secureOnly" ] ''
+      The mtprotoproxy module now uses RFC-42-style settings, please use
+      `services.mtprotoproxy.settings.SECURE_ONLY` instead.
+    '')
+  ];
 
   options = {
-
     services.mtprotoproxy = {
-
       enable = mkEnableOption "mtprotoproxy";
 
-      port = mkOption {
-        type = types.port;
-        default = 3256;
-        description = ''
-          TCP port to accept mtproto connections on.
-        '';
-      };
-
-      users = mkOption {
-        type = types.attrsOf types.str;
-        example = {
-          tg = "00000000000000000000000000000000";
-          tg2 = "0123456789abcdef0123456789abcdef";
+      settings = mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+
+          options = {
+            PORT = mkOption {
+              type = types.port;
+              default = 3256;
+              description = ''
+                TCP port to accept mtproto connections on.
+              '';
+            };
+
+            USERS = mkOption {
+              type = types.attrsOf types.str;
+              example = {
+                tg = "00000000000000000000000000000000";
+                tg2 = "0123456789abcdef0123456789abcdef";
+              };
+              description = ''
+                Allowed users and their secrets. A secret is a 32 characters long hex string.
+              '';
+            };
+
+            SECURE_ONLY = mkOption {
+              type = types.bool;
+              default = true;
+              description = ''
+                Don't allow users to connect in non-secure mode (without random padding).
+              '';
+            };
+
+            AD_TAG = mkOption {
+              type = types.str;
+              default = "";
+              # Taken from mtproxyproto's repo.
+              example = "3c09c680b76ee91a4c25ad51f742267d";
+              description = ''
+                Tag for advertising that can be obtained from @MTProxybot.
+              '';
+            };
+          };
         };
-        description = ''
-          Allowed users and their secrets. A secret is a 32 characters long hex string.
-        '';
-      };
 
-      secureOnly = mkOption {
-        type = types.bool;
-        default = true;
         description = ''
-          Don't allow users to connect in non-secure mode (without random padding).
-        '';
-      };
+          Python variables to set for the service.
 
-      adTag = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        # Taken from mtproxyproto's repo.
-        example = "3c09c680b76ee91a4c25ad51f742267d";
-        description = ''
-          Tag for advertising that can be obtained from @MTProxybot.
+          Refer to <https://github.com/alexbers/mtprotoproxy/blob/master/config.py> for a example config.
         '';
       };
-
-      extraConfig = mkOption {
-        type = types.attrs;
-        default = { };
-        example = {
-          STATS_PRINT_PERIOD = 600;
-        };
-        description = ''
-          Extra configuration options for mtprotoproxy.
-        '';
-      };
-
     };
-
   };
 
-  ###### implementation
-
   config = mkIf cfg.enable {
-
     systemd.services.mtprotoproxy = {
       description = "MTProto Proxy Daemon";
       wantedBy = [ "multi-user.target" ];
@@ -116,7 +104,5 @@ in
         DynamicUser = true;
       };
     };
-
   };
-
 }
