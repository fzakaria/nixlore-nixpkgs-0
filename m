From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/picom: refactor and improvements
Date: Tue, 23 Dec 2025 15:15:06 +0000
Message-ID: <473601.patch.abfc08fd50e8@nixpkgs.nixlore.dev>
In-Reply-To: <473601@nixpkgs.nixlore.dev>
References: <473601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473601/commits/abfc08fd50e8b7e3056a21032595f98c2e9e8460
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/picom: refactor and improvements

nixos/picom: refactor and simplify

nixos/picom: description and pairOf cleanup

nixos/picom: default backend needed for picom to function

nixos/picom: requested fixes
---
 nixos/modules/services/x11/picom.nix | 401 +++++----------------------
 1 file changed, 69 insertions(+), 332 deletions(-)

diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 33d53930dff0..3ca2aabc75b0 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  options,
   pkgs,
   ...
 }:
@@ -9,60 +8,16 @@
 with lib;
 
 let
-
   cfg = config.services.picom;
-  opt = options.services.picom;
-
-  pairOf =
-    x:
-    with types;
-    addCheck (listOf x) (y: length y == 2) // { description = "pair of ${x.description}"; };
-
-  mkDefaultAttrs = mapAttrs (n: v: mkDefault v);
-
-  # Basically a tinkered lib.generators.mkKeyValueDefault
-  # It either serializes a top-level definition "key: { values };"
-  # or an expression "key = { values };"
-  mkAttrsString =
-    top:
-    mapAttrsToList (
-      k: v:
-      let
-        sep = if (top && isAttrs v) then ":" else "=";
-      in
-      "${escape [ sep ] k}${sep}${mkValueString v};"
-    );
-
-  # This serializes a Nix expression to the libconfig format.
-  mkValueString =
-    v:
-    if types.bool.check v then
-      boolToString v
-    else if types.int.check v then
-      toString v
-    else if types.float.check v then
-      toString v
-    else if types.str.check v then
-      "\"${escape [ "\"" ] v}\""
-    else if builtins.isList v then
-      "[ ${concatMapStringsSep " , " mkValueString v} ]"
-    else if types.attrs.check v then
-      "{ ${concatStringsSep " " (mkAttrsString false v)} }"
-    else
-      throw ''
-        invalid expression used in option services.picom.settings:
-        ${v}
-      '';
 
-  toConf = attrs: concatStringsSep "\n" (mkAttrsString true cfg.settings);
-
-  configFile = pkgs.writeText "picom.conf" (toConf cfg.settings);
+  libconfig = pkgs.formats.libconfig { };
 
 in
 {
-
   imports = [
     (mkAliasOptionModule [ "services" "compton" ] [ "services" "picom" ])
+
+    # Removed options
     (mkRemovedOptionModule [ "services" "picom" "refreshRate" ] ''
       This option corresponds to `refresh-rate`, which has been unused
       since picom v6 and was subsequently removed by upstream.
@@ -71,307 +26,92 @@ in
     (mkRemovedOptionModule [ "services" "picom" "experimentalBackends" ] ''
       This option was removed by upstream since picom v10.
     '')
+
+    # Refactored Options
+    (mkRenamedOptionModule [ "services" "picom" "fade" ] [ "services" "picom" "settings" "fading" ])
+    (mkRenamedOptionModule
+      [ "services" "picom" "fadeDelta" ]
+      [ "services" "picom" "settings" "fade-delta" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "fadeExclude" ]
+      [ "services" "picom" "settings" "fade-exclude" ]
+    )
+    (mkRenamedOptionModule [ "services" "picom" "shadow" ] [ "services" "picom" "settings" "shadow" ])
+    (mkRenamedOptionModule
+      [ "services" "picom" "shadowOpacity" ]
+      [ "services" "picom" "settings" "shadow-opacity" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "shadowExclude" ]
+      [ "services" "picom" "settings" "shadow-exclude" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "activeOpacity" ]
+      [ "services" "picom" "settings" "active-opacity" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "inactiveOpacity" ]
+      [ "services" "picom" "settings" "inactive-opacity" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "wintypes" ]
+      [ "services" "picom" "settings" "wintypes" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "opacityRules" ]
+      [ "services" "picom" "settings" "opacity-rule" ]
+    )
+    (mkRenamedOptionModule [ "services" "picom" "backend" ] [ "services" "picom" "settings" "backend" ])
+    (mkRenamedOptionModule [ "services" "picom" "vSync" ] [ "services" "picom" "settings" "vsync" ])
+    (mkRenamedOptionModule
+      [ "services" "picom" "menuOpacity" ]
+      [ "services" "picom" "settings" "wintypes" "menu" "opacity" ]
+    )
+
+    # List/Array Migrations
+    (mkRenamedOptionModule
+      [ "services" "picom" "fadeSteps" "0" ]
+      [ "services" "picom" "settings" "fade-in-step" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "fadeSteps" "1" ]
+      [ "services" "picom" "settings" "fade-out-step" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "shadowOffsets" "0" ]
+      [ "services" "picom" "settings" "shadow-offset-x" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "picom" "shadowOffsets" "1" ]
+      [ "services" "picom" "settings" "shadow-offset-y" ]
+    )
   ];
 
   options.services.picom = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether or not to enable Picom as the X.org composite manager.
-      '';
-    };
+    enable = mkEnableOption "Picom as the X.org composite manager";
 
     package = mkPackageOption pkgs "picom" { };
 
-    fade = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Fade windows in and out.
-      '';
-    };
-
-    fadeDelta = mkOption {
-      type = types.ints.positive;
-      default = 10;
-      example = 5;
-      description = ''
-        Time between fade animation step (in ms).
-      '';
-    };
-
-    fadeSteps = mkOption {
-      type = pairOf (types.numbers.between 0.01 1);
-      default = [
-        0.028
-        0.03
-      ];
-      example = [
-        0.04
-        0.04
-      ];
-      description = ''
-        Opacity change between fade steps (in and out).
-      '';
-    };
-
-    fadeExclude = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      example = [
-        "window_type *= 'menu'"
-        "name ~= 'Firefox$'"
-        "focused = 1"
-      ];
-      description = ''
-        List of conditions of windows that should not be faded.
-        See {manpage}`picom(1)` man page for more examples.
-      '';
-    };
-
-    shadow = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Draw window shadows.
-      '';
-    };
-
-    shadowOffsets = mkOption {
-      type = pairOf types.int;
-      default = [
-        (-15)
-        (-15)
-      ];
-      example = [
-        (-10)
-        (-15)
-      ];
+    settings = mkOption {
       description = ''
-        Left and right offset for shadows (in pixels).
+        Define picom configuration options here, a configuration file will be generated for use by picom.
       '';
-    };
-
-    shadowOpacity = mkOption {
-      type = types.numbers.between 0 1;
-      default = 0.75;
-      example = 0.8;
-      description = ''
-        Window shadows opacity.
-      '';
-    };
-
-    shadowExclude = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      example = [
-        "window_type *= 'menu'"
-        "name ~= 'Firefox$'"
-        "focused = 1"
-      ];
-      description = ''
-        List of conditions of windows that should have no shadow.
-        See {manpage}`picom(1)` man page for more examples.
-      '';
-    };
-
-    activeOpacity = mkOption {
-      type = types.numbers.between 0 1;
-      default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of active windows.
-      '';
-    };
-
-    inactiveOpacity = mkOption {
-      type = types.numbers.between 0.1 1;
-      default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of inactive windows.
-      '';
-    };
-
-    menuOpacity = mkOption {
-      type = types.numbers.between 0 1;
-      default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of dropdown and popup menu.
-      '';
-    };
-
-    wintypes = mkOption {
-      type = types.attrs;
+      type = libconfig.type;
       default = {
-        popup_menu = {
-          opacity = cfg.menuOpacity;
-        };
-        dropdown_menu = {
-          opacity = cfg.menuOpacity;
-        };
+        backend = "xrender";
       };
-      defaultText = literalExpression ''
-        {
-          popup_menu = { opacity = config.${opt.menuOpacity}; };
-          dropdown_menu = { opacity = config.${opt.menuOpacity}; };
-        }
-      '';
-      example = { };
-      description = ''
-        Rules for specific window types.
-      '';
-    };
-
-    opacityRules = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      example = [
-        "95:class_g = 'URxvt' && !_NET_WM_STATE@:32a"
-        "0:_NET_WM_STATE@:32a *= '_NET_WM_STATE_HIDDEN'"
-      ];
-      description = ''
-        Rules that control the opacity of windows, in format PERCENT:PATTERN.
-      '';
-    };
-
-    backend = mkOption {
-      type = types.enum [
-        "egl"
-        "glx"
-        "xrender"
-        "xr_glx_hybrid"
-      ];
-      default = "xrender";
-      description = ''
-        Backend to use: `egl`, `glx`, `xrender` or `xr_glx_hybrid`.
-      '';
     };
-
-    vSync = mkOption {
-      type =
-        with types;
-        either bool (enum [
-          "none"
-          "drm"
-          "opengl"
-          "opengl-oml"
-          "opengl-swc"
-          "opengl-mswc"
-        ]);
-      default = false;
-      apply =
-        x:
-        let
-          res = x != "none";
-          msg =
-            "The type of services.picom.vSync has changed to bool:"
-            + " interpreting ${x} as ${boolToString res}";
-        in
-        if isBool x then x else warn msg res;
-
-      description = ''
-        Enable vertical synchronization. Chooses the best method
-        (drm, opengl, opengl-oml, opengl-swc, opengl-mswc) automatically.
-        The bool value should be used, the others are just for backwards compatibility.
-      '';
-    };
-
-    settings =
-      with types;
-      let
-        scalar =
-          oneOf [
-            bool
-            int
-            float
-            str
-          ]
-          // {
-            description = "scalar types";
-          };
-
-        libConfig =
-          oneOf [
-            scalar
-            (listOf libConfig)
-            (attrsOf libConfig)
-          ]
-          // {
-            description = "libconfig type";
-          };
-
-        topLevel = attrsOf libConfig // {
-          description = ''
-            libconfig configuration. The format consists of an attributes
-            set (called a group) of settings. Each setting can be a scalar type
-            (boolean, integer, floating point number or string), a list of
-            scalars or a group itself
-          '';
-        };
-
-      in
-      mkOption {
-        type = topLevel;
-        default = { };
-        example = literalExpression ''
-          blur =
-            { method = "gaussian";
-              size = 10;
-              deviation = 5.0;
-            };
-        '';
-        description = ''
-          Picom settings. Use this option to configure Picom settings not exposed
-          in a NixOS option or to bypass one.  For the available options see the
-          CONFIGURATION FILES section at {manpage}`picom(1)`.
-        '';
-      };
   };
 
   config = mkIf cfg.enable {
-    services.picom.settings = mkDefaultAttrs {
-      # fading
-      fading = cfg.fade;
-      fade-delta = cfg.fadeDelta;
-      fade-in-step = elemAt cfg.fadeSteps 0;
-      fade-out-step = elemAt cfg.fadeSteps 1;
-      fade-exclude = cfg.fadeExclude;
-
-      # shadows
-      shadow = cfg.shadow;
-      shadow-offset-x = elemAt cfg.shadowOffsets 0;
-      shadow-offset-y = elemAt cfg.shadowOffsets 1;
-      shadow-opacity = cfg.shadowOpacity;
-      shadow-exclude = cfg.shadowExclude;
-
-      # opacity
-      active-opacity = cfg.activeOpacity;
-      inactive-opacity = cfg.inactiveOpacity;
-
-      wintypes = cfg.wintypes;
-
-      opacity-rule = cfg.opacityRules;
-
-      # other options
-      backend = cfg.backend;
-      vsync = cfg.vSync;
-    };
-
     systemd.user.services.picom = {
       description = "Picom composite manager";
       wantedBy = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
 
-      # Temporarily fixes corrupt colours with Mesa 18
-      environment = mkIf (cfg.backend == "glx") {
-        allow_rgb10_configs = "false";
-      };
-
       serviceConfig = {
-        ExecStart = "${getExe cfg.package} --config ${configFile}";
+        ExecStart = "${getExe cfg.package} --config ${libconfig.generate "picom.conf" cfg.settings}";
         RestartSec = 3;
         Restart = "always";
       };
@@ -379,7 +119,4 @@ in
 
     environment.systemPackages = [ cfg.package ];
   };
-
-  meta.maintainers = with lib.maintainers; [ rnhmjoj ];
-
 }
