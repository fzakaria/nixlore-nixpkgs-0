From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmscon: RFC42 treatment
Date: Mon, 25 May 2026 10:54:41 +0000
Message-ID: <523955.patch.ed25c2d39a43@nixpkgs.nixlore.dev>
In-Reply-To: <523955@nixpkgs.nixlore.dev>
References: <523955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523955/commits/ed25c2d39a43fc71cf781faa327ce278526daa55
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/kmscon.nix | 161 +++++++++++++++++++------
 nixos/tests/kmscon.nix                 |   2 +-
 2 files changed, 127 insertions(+), 36 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 85b47e1b62ce..e7d213c7f3bb 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -19,10 +19,21 @@ let
 
   gettyCfg = config.services.getty;
 
+  mkKeyValue =
+    k: v:
+    if true == v then
+      k + "\n"
+    else if false == v then
+      "no-" + k + "\n"
+    else
+      lib.generators.mkKeyValueDefault { } "=" k v + "\n";
+
   configDir = pkgs.writeTextFile {
     name = "kmscon-config";
     destination = "/kmscon.conf";
-    text = cfg.extraConfig;
+    text = lib.concatStrings (
+      lib.mapAttrsToList mkKeyValue (lib.filterAttrsRecursive (_: v: v != null) cfg.config)
+    );
   };
 
   baseLoginOptions = "-p";
@@ -55,6 +66,10 @@ in
 
       Check `services.getty.autologinUser` instead.
     '')
+
+    (lib.mkRenamedOptionModule [ "services" "kmscon" "extraConfig" ] [ "services" "kmscon" "config" ])
+
+    (lib.mkRenamedOptionModule [ "services" "kmscon" "term" ] [ "services" "kmscon" "config" "term" ])
   ];
 
   options = {
@@ -95,18 +110,117 @@ in
 
       useXkbConfig = mkEnableOption "configure keymap from xserver keyboard settings.";
 
-      term = mkOption {
-        description = "Value for the TERM environment variable.";
-        type = types.nullOr types.str;
-        default = null;
-        example = "xterm-256color";
-      };
+      config = mkOption {
+        description = ''
+          Configuration for kmscon. See {manpage}`kmscon.conf(5)`
+          for available options.
+        '';
+        default = { };
+        type = types.submodule {
+          freeformType =
+            with types;
+            attrsOf (oneOf [
+              bool
+              int
+              str
+            ]);
 
-      extraConfig = mkOption {
-        description = "Extra contents of the kmscon.conf file.";
-        type = types.lines;
-        default = "";
-        example = "font-size=14";
+          options = {
+            font-name = mkOption {
+              type = types.nullOr types.str;
+              default = if cfg.fonts != null then lib.concatMapStringsSep ", " (f: f.name) cfg.fonts else null;
+              defaultText = lib.literalExpression ''
+                if config.services.kmscon.fonts != null then
+                  lib.concatMapStringsSep ", " (f: f.name) config.services.kmscon.fonts
+                else
+                  null
+              '';
+              description = "Font name to use.";
+            };
+
+            hwaccel = mkOption {
+              type = types.nullOr types.bool;
+              default = if cfg.hwRender then true else null;
+              defaultText = lib.literalExpression ''
+                if config.services.kmscon.hwRender then true else null
+              '';
+              description = "Use 3D hardware-acceleration if available.";
+            };
+
+            drm = mkOption {
+              type = types.nullOr types.bool;
+              default = if cfg.hwRender then true else null;
+              defaultText = lib.literalExpression ''
+                if config.services.kmscon.hwRender then true else null
+              '';
+              description = "Use DRM if available.";
+            };
+
+            xkb-layout = mkOption {
+              type = types.nullOr types.str;
+              default =
+                if cfg.useXkbConfig && config.services.xserver.xkb.layout != "" then
+                  config.services.xserver.xkb.layout
+                else
+                  null;
+              defaultText = lib.literalExpression ''
+                if config.services.kmscon.useXkbConfig && config.services.xserver.xkb.layout != "" then
+                  config.services.xserver.xkb.layout
+                else
+                  null
+              '';
+              description = "Set XkbLayout for input devices.";
+            };
+
+            xkb-model = mkOption {
+              type = types.nullOr types.str;
+              default =
+                if cfg.useXkbConfig && config.services.xserver.xkb.model != "" then
+                  config.services.xserver.xkb.model
+                else
+                  null;
+              defaultText = lib.literalExpression ''
+                if config.services.kmscon.useXkbConfig && config.services.xserver.xkb.model != "" then
+                  config.services.xserver.xkb.model
+                else
+                  null
+              '';
+              description = "Set XkbModel for input devices.";
+            };
+
+            xkb-options = mkOption {
+              type = types.nullOr types.str;
+              default =
+                if cfg.useXkbConfig && config.services.xserver.xkb.options != "" then
+                  config.services.xserver.xkb.options
+                else
+                  null;
+              defaultText = lib.literalExpression ''
+                if config.services.kmscon.useXkbConfig && config.services.xserver.xkb.options != "" then
+                  config.services.xserver.xkb.options
+                else
+                  null
+              '';
+              description = "Set XkbOptions for input devices.";
+            };
+
+            xkb-variant = mkOption {
+              type = types.nullOr types.str;
+              default =
+                if cfg.useXkbConfig && config.services.xserver.xkb.variant != "" then
+                  config.services.xserver.xkb.variant
+                else
+                  null;
+              defaultText = lib.literalExpression ''
+                if config.services.kmscon.useXkbConfig && config.services.xserver.xkb.variant != "" then
+                  config.services.xserver.xkb.variant
+                else
+                  null
+              '';
+              description = "Set XkbVariant for input devices.";
+            };
+          };
+        };
       };
 
       extraOptions = mkOption {
@@ -162,29 +276,6 @@ in
 
     systemd.suppressedSystemUnits = [ "getty@.service" ];
 
-    services.kmscon.extraConfig = lib.concatLines (
-      optionals cfg.useXkbConfig (
-        lib.mapAttrsToList (n: v: "xkb-${n}=${v}") (
-          lib.filterAttrs (
-            n: v:
-            builtins.elem n [
-              "layout"
-              "model"
-              "options"
-              "variant"
-            ]
-            && v != ""
-          ) config.services.xserver.xkb
-        )
-      )
-      ++ optionals cfg.hwRender [
-        "drm"
-        "hwaccel"
-      ]
-      ++ optional (cfg.fonts != null) "font-name=${lib.concatMapStringsSep ", " (f: f.name) cfg.fonts}"
-      ++ optional (cfg.term != null) "term=${cfg.term}"
-    );
-
     hardware.graphics.enable = mkIf cfg.hwRender true;
 
     fonts = mkIf (cfg.fonts != null) {
diff --git a/nixos/tests/kmscon.nix b/nixos/tests/kmscon.nix
index f0fb27d9b0d5..31d2ba5e9d45 100644
--- a/nixos/tests/kmscon.nix
+++ b/nixos/tests/kmscon.nix
@@ -23,7 +23,7 @@
             package = pkgs.nerd-fonts.jetbrains-mono;
           }
         ];
-        term = "xterm-256color";
+        config.term = "xterm-256color";
         package = pkgs.kmscon;
       };
     };
