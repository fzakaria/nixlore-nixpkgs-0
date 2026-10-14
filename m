From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/56] nixos/fluxer: do not propagate settings by way of option type
Date: Wed, 14 Oct 2026 17:11:19 +0000
Message-ID: <574069.patch.1eafd34c734e@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/1eafd34c734e38f3d5900446f725d6386c2ff61d
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/fluxer/admin.nix        |  3 ++
 .../modules/services/web-apps/fluxer/api.nix  |  3 ++
 .../services/web-apps/fluxer/app-proxy.nix    |  3 ++
 .../services/web-apps/fluxer/default.nix      | 38 ++++++++++------
 .../services/web-apps/fluxer/gateway.nix      | 16 ++++---
 .../services/web-apps/fluxer/media-proxy.nix  | 18 +++++---
 .../modules/services/web-apps/fluxer/push.nix |  3 ++
 .../modules/services/web-apps/fluxer/svc.nix  | 44 ++++++++++++-------
 8 files changed, 84 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/web-apps/fluxer/admin.nix b/nixos/modules/services/web-apps/fluxer/admin.nix
index 2d8fb6004e3e..bca6fa6cc17d 100644
--- a/nixos/modules/services/web-apps/fluxer/admin.nix
+++ b/nixos/modules/services/web-apps/fluxer/admin.nix
@@ -2,6 +2,7 @@
   settingsToEnvVars,
   loadCredential,
   standardSystemdSettings,
+  propagateDefaults,
   ...
 }:
 {
@@ -16,6 +17,8 @@ let
 in
 {
   config = {
+    services.fluxer.admin.settings = propagateDefaults 1500 cfg.settings;
+
     systemd.services.fluxer-admin = mkIf (cfg.enable && cfg.admin.enable) (
       lib.mkMerge [
         standardSystemdSettings
diff --git a/nixos/modules/services/web-apps/fluxer/api.nix b/nixos/modules/services/web-apps/fluxer/api.nix
index 02e5001e1810..bfe8b9a58405 100644
--- a/nixos/modules/services/web-apps/fluxer/api.nix
+++ b/nixos/modules/services/web-apps/fluxer/api.nix
@@ -2,6 +2,7 @@
   settingsToEnvVars,
   loadCredential,
   standardSystemdSettings,
+  propagateDefaults,
   ...
 }:
 {
@@ -16,6 +17,8 @@ let
 in
 {
   config = {
+    services.fluxer.api.settings = propagateDefaults 1500 cfg.settings;
+
     users = mkIf (cfg.enable && cfg.api.enable && cfg.api.user == "fluxer") {
       users.fluxer = {
         isSystemUser = true;
diff --git a/nixos/modules/services/web-apps/fluxer/app-proxy.nix b/nixos/modules/services/web-apps/fluxer/app-proxy.nix
index a8e6c701eaf3..0cd8602dd2dc 100644
--- a/nixos/modules/services/web-apps/fluxer/app-proxy.nix
+++ b/nixos/modules/services/web-apps/fluxer/app-proxy.nix
@@ -2,6 +2,7 @@
   settingsToEnvVars,
   loadCredential,
   standardSystemdSettings,
+  propagateDefaults,
   ...
 }:
 {
@@ -16,6 +17,8 @@ let
 in
 {
   config = {
+    services.fluxer.app-proxy.settings = propagateDefaults 1500 cfg.settings;
+
     systemd.services.fluxer-app-proxy = mkIf (cfg.enable && cfg.app-proxy.enable) (
       lib.mkMerge [
         standardSystemdSettings
diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index a1c23748f1dd..259262aa1424 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -16,6 +16,7 @@ let
 
   cfg = config.services.fluxer;
   settingsType = (pkgs.formats.json { }).type; # Not really json but a useful shorthand for supported values
+
   mkPartEnableOption =
     name:
     lib.mkOption {
@@ -24,8 +25,9 @@ let
       default = cfg.enable;
       defaultText = "config.services.fluxer.enable";
     };
+
   mkPartSettingsOptions =
-    name: default:
+    name:
     lib.mkOption {
       description = ''
         Configuration for ${name}. See https://docs.fluxer.app/operator/configuration/
@@ -43,30 +45,30 @@ let
       '';
       type = types.submodule {
         freeformType = settingsType;
-        config = default; # Put here so we don't accidentally overwrite the entirety of the defaults
       };
       default = { };
     };
+
   mkSvcOptions = name: {
-    settings = mkPartSettingsOptions name cfg.settings;
+    settings = mkPartSettingsOptions name;
     router = {
       enable = mkPartEnableOption "fluxer-${name} router";
-      settings = mkPartSettingsOptions "fluxer-${name} router" cfg.${name}.settings;
+      settings = mkPartSettingsOptions "fluxer-${name} router";
     };
     shard = {
       enable = mkPartEnableOption "fluxer-${name} shard";
-      settings = mkPartSettingsOptions "fluxer-${name} shard" cfg.${name}.settings;
+      settings = mkPartSettingsOptions "fluxer-${name} shard";
     };
   };
   mkSvcOptionsWithUser = name: {
-    settings = mkPartSettingsOptions name cfg.settings;
+    settings = mkPartSettingsOptions name;
     router = {
       enable = mkPartEnableOption "${name} router";
-      settings = mkPartSettingsOptions "${name} router" cfg.${name}.settings;
+      settings = mkPartSettingsOptions "${name} router";
     };
     shard = {
       enable = mkPartEnableOption "${name} shard";
-      settings = mkPartSettingsOptions "${name} shard" cfg.${name}.settings;
+      settings = mkPartSettingsOptions "${name} shard";
       user = mkOption {
         description = ''
           The user to run the fluxer-messages shard service as.
@@ -111,6 +113,7 @@ let
       RUST_LOG = mkIf (cfg.log_level != null) cfg.log_level;
       DISCOVERY_UPSTREAM_URL = "${cfg.settings.internal.api_endpoint}/.well-known/fluxer";
     };
+
   collectSecrets =
     pathSoFar: value:
     if lib.isDerivation value || !builtins.isAttrs value then
@@ -122,12 +125,14 @@ let
       }
     else
       lib.flatten (lib.mapAttrsToList (name: inner: collectSecrets (pathSoFar ++ [ name ]) inner) value);
+
   loadCredential =
     attrs:
     let
       secrets = collectSecrets [ ] attrs;
     in
     map ({ path, value }: "${pathToEnvVar path}:${value}") secrets;
+
   remapSecretEnvVars =
     attrs:
     let
@@ -187,11 +192,16 @@ let
     };
   };
 
+  propagateDefaults =
+    prio: attrs:
+    lib.mapAttrsRecursiveCond (v: !lib.isDerivation v) (_path: v: lib.mkOverride prio v) attrs;
+
   settingsTools = {
     inherit
       settingsToEnvVars
       loadCredential
       standardSystemdSettings
+      propagateDefaults
       ;
   };
 
@@ -584,27 +594,27 @@ in
         default = if cfg.aux.pgsql.enable then "fluxer" else null;
         defaultText = "'fluxer', if automatic postgres is enabled, otherwise null";
       };
-      settings = mkPartSettingsOptions "fluxer-api" cfg.settings;
+      settings = mkPartSettingsOptions "fluxer-api";
     };
     admin = {
       enable = mkPartEnableOption "fluxer-admin";
-      settings = mkPartSettingsOptions "fluxer-admin" cfg.settings;
+      settings = mkPartSettingsOptions "fluxer-admin";
     };
     gateway = {
       enable = mkPartEnableOption "fluxer-gateway";
-      settings = mkPartSettingsOptions "fluxer-gateway" cfg.settings;
+      settings = mkPartSettingsOptions "fluxer-gateway";
     };
     media-proxy = {
       enable = mkPartEnableOption "fluxer-media-proxy";
-      settings = mkPartSettingsOptions "fluxer-media-proxy" cfg.settings;
+      settings = mkPartSettingsOptions "fluxer-media-proxy";
     };
     push = {
       enable = mkPartEnableOption "fluxer-push";
-      settings = mkPartSettingsOptions "fluxer-push" cfg.settings;
+      settings = mkPartSettingsOptions "fluxer-push";
     };
     app-proxy = {
       enable = mkPartEnableOption "fluxer-app-proxy";
-      settings = mkPartSettingsOptions "fluxer-app-proxy" cfg.settings;
+      settings = mkPartSettingsOptions "fluxer-app-proxy";
     };
 
     gifs = mkSvcOptions "gifs";
diff --git a/nixos/modules/services/web-apps/fluxer/gateway.nix b/nixos/modules/services/web-apps/fluxer/gateway.nix
index 43068a47eeb3..e70b1c69d44e 100644
--- a/nixos/modules/services/web-apps/fluxer/gateway.nix
+++ b/nixos/modules/services/web-apps/fluxer/gateway.nix
@@ -2,6 +2,7 @@
   settingsToEnvVars,
   loadCredential,
   standardSystemdSettings,
+  propagateDefaults,
   ...
 }:
 {
@@ -16,12 +17,15 @@ let
 in
 {
   config = {
-    services.fluxer.gateway.settings = {
-      gateway = {
-        media_proxy_endpoint = cfg.settings.media.endpoint;
-        static_cdn_endpoint = cfg.settings.static_cdn.endpoint or cfg.settings.public_origin;
-      };
-    };
+    services.fluxer.gateway.settings = lib.mkMerge [
+      (propagateDefaults 1500 cfg.settings)
+      {
+        gateway = {
+          media_proxy_endpoint = cfg.settings.media.endpoint;
+          static_cdn_endpoint = cfg.settings.static_cdn.endpoint or cfg.settings.public_origin;
+        };
+      }
+    ];
 
     systemd.services.fluxer-gateway = mkIf (cfg.enable && cfg.gateway.enable) (
       lib.mkMerge [
diff --git a/nixos/modules/services/web-apps/fluxer/media-proxy.nix b/nixos/modules/services/web-apps/fluxer/media-proxy.nix
index a8759591234d..998c160d2277 100644
--- a/nixos/modules/services/web-apps/fluxer/media-proxy.nix
+++ b/nixos/modules/services/web-apps/fluxer/media-proxy.nix
@@ -2,6 +2,7 @@
   settingsToEnvVars,
   loadCredential,
   standardSystemdSettings,
+  propagateDefaults,
   ...
 }:
 {
@@ -16,13 +17,16 @@ let
 in
 {
   config = {
-    services.fluxer.media-proxy.settings = {
-      media_proxy = {
-        host = "127.0.0.1"; # TODO verify
-        mode = lib.mkDefault "upload";
-        storage_backend = lib.mkDefault "s3";
-      };
-    };
+    services.fluxer.media-proxy.settings = lib.mkMerge [
+      (propagateDefaults 1500 cfg.settings)
+      {
+        media_proxy = {
+          host = "127.0.0.1"; # TODO verify
+          mode = lib.mkDefault "upload";
+          storage_backend = lib.mkDefault "s3";
+        };
+      }
+    ];
 
     systemd.services.fluxer-media-proxy = mkIf (cfg.enable && cfg.media-proxy.enable) (
       lib.mkMerge [
diff --git a/nixos/modules/services/web-apps/fluxer/push.nix b/nixos/modules/services/web-apps/fluxer/push.nix
index ede0840f023a..73014562a8b4 100644
--- a/nixos/modules/services/web-apps/fluxer/push.nix
+++ b/nixos/modules/services/web-apps/fluxer/push.nix
@@ -2,6 +2,7 @@
   settingsToEnvVars,
   loadCredential,
   standardSystemdSettings,
+  propagateDefaults,
   ...
 }:
 {
@@ -16,6 +17,8 @@ let
 in
 {
   config = {
+    services.fluxer.push.settings = propagateDefaults 1500 cfg.settings;
+
     systemd.services.fluxer-push = mkIf (cfg.enable && cfg.push.enable) (
       lib.mkMerge [
         standardSystemdSettings
diff --git a/nixos/modules/services/web-apps/fluxer/svc.nix b/nixos/modules/services/web-apps/fluxer/svc.nix
index 04e424c98e56..b463eb8d5d79 100644
--- a/nixos/modules/services/web-apps/fluxer/svc.nix
+++ b/nixos/modules/services/web-apps/fluxer/svc.nix
@@ -2,6 +2,7 @@
   settingsToEnvVars,
   loadCredential,
   standardSystemdSettings,
+  propagateDefaults,
   ...
 }:
 {
@@ -25,23 +26,32 @@ in
 {
   config = {
     services.fluxer.${name} = {
-      settings = {
-        svc = {
-          name = name;
-          shard_count = lib.mkDefault 1;
-          listen_host = lib.mkDefault "127.0.0.1";
-          nats.url = cfg.settings.nats.url;
-        };
-      };
-      router.settings = {
-        svc.mode = "router";
-        svc.port = lib.mkDefault defaultPort;
-      };
-      shard.settings = {
-        svc.mode = "shard";
-        svc.shard_id = 0;
-        svc.port = lib.mkDefault (defaultPort + 1);
-      };
+      settings = lib.mkMerge [
+        (propagateDefaults 1500 cfg.settings)
+        {
+          svc = {
+            name = name;
+            shard_count = lib.mkDefault 1;
+            listen_host = lib.mkDefault "127.0.0.1";
+            nats.url = cfg.settings.nats.url;
+          };
+        }
+      ];
+      router.settings = lib.mkMerge [
+        (propagateDefaults 1500 cfg.${name}.settings)
+        {
+          svc.mode = "router";
+          svc.port = lib.mkDefault defaultPort;
+        }
+      ];
+      shard.settings = lib.mkMerge [
+        (propagateDefaults 1500 cfg.${name}.settings)
+        {
+          svc.mode = "shard";
+          svc.shard_id = 0;
+          svc.port = lib.mkDefault (defaultPort + 1);
+        }
+      ];
     };
 
     users = mkIf (hasFluxerUserDef && cfg.enable && cfg.${name}.shard.enable) {
