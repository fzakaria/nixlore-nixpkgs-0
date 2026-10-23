From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] picom: move the configuration options to the package
Date: Fri, 23 Oct 2026 14:13:21 +0000
Message-ID: <577887.patch.33291aa0fcb7@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/33291aa0fcb7b1b4692606420be86d7b759ef0ea
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the options that make `picom.conf` in `pkgs/by-name/pi/picom/config-module.nix`, so that NixOS and other systems share them.

The NixOS module gets the `extraConfig` option, because `settings` cannot express libconfig lists of groups. The generated file now has spaces around the separators and a newline at the end. These changes do not change how picom reads the file.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/misc/documentation.nix    |   1 +
 nixos/modules/services/x11/picom.nix    | 417 ++++--------------------
 pkgs/by-name/pi/picom/config-files.nix  |   5 +
 pkgs/by-name/pi/picom/config-module.nix | 353 ++++++++++++++++++++
 pkgs/by-name/pi/picom/package.nix       |   3 +
 5 files changed, 424 insertions(+), 355 deletions(-)
 create mode 100644 pkgs/by-name/pi/picom/config-files.nix
 create mode 100644 pkgs/by-name/pi/picom/config-module.nix

diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index fb930accdbd1..29d2aba81bb1 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -122,6 +122,7 @@ let
         configFilesPackages = [
           "la/lact"
           "li/litellm"
+          "pi/picom"
         ];
         root = toString pkgs.path;
         prefixRegex = "^" + lib.strings.escapeRegex root + "($|/(modules|nixos|lib)($|/.*))";
diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
index 33d53930dff0..ec0a57b62434 100644
--- a/nixos/modules/services/x11/picom.nix
+++ b/nixos/modules/services/x11/picom.nix
@@ -1,385 +1,92 @@
 {
   config,
   lib,
-  options,
   pkgs,
   ...
 }:
 
-with lib;
-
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
-
-  toConf = attrs: concatStringsSep "\n" (mkAttrsString true cfg.settings);
+  # The options that only NixOS has.
+  nixosModule = {
+    # These are in the submodule, because a module outside it cannot declare
+    # options below the `services.picom` option.
+    imports = [
+      (lib.mkRemovedOptionModule [ "refreshRate" ] ''
+        This option corresponds to `refresh-rate`, which has been unused
+        since picom v6 and was subsequently removed by upstream.
+        See https://github.com/yshui/picom/commit/bcbc410
+      '')
+      (lib.mkRemovedOptionModule [ "experimentalBackends" ] ''
+        This option was removed by upstream since picom v10.
+      '')
+    ];
+
+    options = {
+      # The modules above set this. The configuration of the system reads it.
+      assertions = lib.mkOption {
+        type = lib.types.listOf lib.types.unspecified;
+        default = [ ];
+        internal = true;
+      };
 
-  configFile = pkgs.writeText "picom.conf" (toConf cfg.settings);
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether or not to enable Picom as the X.org composite manager.
+        '';
+      };
 
+      package = lib.mkPackageOption pkgs "picom" { };
+    };
+  };
 in
 {
-
   imports = [
-    (mkAliasOptionModule [ "services" "compton" ] [ "services" "picom" ])
-    (mkRemovedOptionModule [ "services" "picom" "refreshRate" ] ''
-      This option corresponds to `refresh-rate`, which has been unused
-      since picom v6 and was subsequently removed by upstream.
-      See https://github.com/yshui/picom/commit/bcbc410
-    '')
-    (mkRemovedOptionModule [ "services" "picom" "experimentalBackends" ] ''
-      This option was removed by upstream since picom v10.
-    '')
+    (lib.mkAliasOptionModule [ "services" "compton" ] [ "services" "picom" ])
   ];
 
-  options.services.picom = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether or not to enable Picom as the X.org composite manager.
-      '';
-    };
-
-    package = mkPackageOption pkgs "picom" { };
-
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
+  options.services.picom = lib.mkOption {
+    default = { };
+    description = "Configuration of the picom service.";
+
+    # The options that map the settings to the configuration file are next to
+    # the package, so that a system that does not use NixOS can use them too.
+    # The import by path does not evaluate the package, see `pkgs.configFiles`.
+    type = lib.types.submoduleWith {
+      modules = [
+        (pkgs.configFiles (import ../../../../pkgs/by-name/pi/picom/config-files.nix)).module
+        nixosModule
       ];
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
-      description = ''
-        Left and right offset for shadows (in pixels).
-      '';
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
     };
+  };
 
-    activeOpacity = mkOption {
-      type = types.numbers.between 0 1;
-      default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of active windows.
-      '';
-    };
+  config = lib.mkMerge [
+    { inherit (cfg) assertions; }
 
-    inactiveOpacity = mkOption {
-      type = types.numbers.between 0.1 1;
-      default = 1.0;
-      example = 0.8;
-      description = ''
-        Opacity of inactive windows.
-      '';
-    };
+    (lib.mkIf cfg.enable {
+      systemd.user.services.picom = {
+        description = "Picom composite manager";
+        wantedBy = [ "graphical-session.target" ];
+        partOf = [ "graphical-session.target" ];
 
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
-      default = {
-        popup_menu = {
-          opacity = cfg.menuOpacity;
-        };
-        dropdown_menu = {
-          opacity = cfg.menuOpacity;
+        # Temporarily fixes corrupt colours with Mesa 18
+        environment = lib.mkIf (cfg.backend == "glx") {
+          allow_rgb10_configs = "false";
         };
-      };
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
-    };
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
+        serviceConfig = {
+          ExecStart = "${lib.getExe cfg.package} --config ${cfg.portable.files."picom.conf".source}";
+          RestartSec = 3;
+          Restart = "always";
         };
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
-  };
-
-  config = mkIf cfg.enable {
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
-    systemd.user.services.picom = {
-      description = "Picom composite manager";
-      wantedBy = [ "graphical-session.target" ];
-      partOf = [ "graphical-session.target" ];
-
-      # Temporarily fixes corrupt colours with Mesa 18
-      environment = mkIf (cfg.backend == "glx") {
-        allow_rgb10_configs = "false";
       };
 
-      serviceConfig = {
-        ExecStart = "${getExe cfg.package} --config ${configFile}";
-        RestartSec = 3;
-        Restart = "always";
-      };
-    };
-
-    environment.systemPackages = [ cfg.package ];
-  };
+      environment.systemPackages = [ cfg.package ];
+    })
+  ];
 
   meta.maintainers = with lib.maintainers; [ rnhmjoj ];
-
 }
diff --git a/pkgs/by-name/pi/picom/config-files.nix b/pkgs/by-name/pi/picom/config-files.nix
new file mode 100644
index 000000000000..dc9fa4f21d8e
--- /dev/null
+++ b/pkgs/by-name/pi/picom/config-files.nix
@@ -0,0 +1,5 @@
+# The inputs of `pkgs.configFiles` for picom.
+{
+  name = "picom";
+  modules = [ ./config-module.nix ];
+}
diff --git a/pkgs/by-name/pi/picom/config-module.nix b/pkgs/by-name/pi/picom/config-module.nix
new file mode 100644
index 000000000000..e2b23bd3e12b
--- /dev/null
+++ b/pkgs/by-name/pi/picom/config-module.nix
@@ -0,0 +1,353 @@
+# Configuration of picom, as a module that maps the options to the file that
+# picom reads. `pkgs.picom.configFiles` exposes it, so that a system that does
+# not use NixOS can also evaluate it. This module needs no packages, thus it is
+# a plain module.
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+
+  pairOf =
+    x:
+    types.addCheck (types.listOf x) (y: lib.length y == 2)
+    // {
+      description = "pair of ${x.description}";
+    };
+
+  # Basically a tinkered lib.generators.mkKeyValueDefault
+  # It either serializes a top-level definition "key: { values };"
+  # or an expression "key = { values };"
+  mkAttrsString =
+    top:
+    lib.mapAttrsToList (
+      k: v:
+      let
+        sep = if (top && lib.isAttrs v) then ": " else " = ";
+      in
+      "${lib.escape [ sep ] k}${sep}${mkValueString v};"
+    );
+
+  # This serializes a Nix expression to the libconfig format.
+  mkValueString =
+    v:
+    if types.bool.check v then
+      lib.boolToString v
+    else if types.int.check v then
+      toString v
+    else if types.float.check v then
+      toString v
+    else if types.str.check v then
+      ''"${lib.escape [ ''"'' ] v}"''
+    else if builtins.isList v then
+      "[ ${lib.concatMapStringsSep " , " mkValueString v} ]"
+    else if types.attrs.check v then
+      "{ ${lib.concatStringsSep " " (mkAttrsString false v)} }"
+    else
+      throw ''
+        invalid expression used in option ${options.settings}:
+        ${v}
+      '';
+
+  toConf = attrs: lib.concatStringsSep "\n" (mkAttrsString true attrs);
+
+  scalar =
+    types.oneOf [
+      types.bool
+      types.int
+      types.float
+      types.str
+    ]
+    // {
+      description = "scalar types";
+    };
+
+  libConfig =
+    types.oneOf [
+      scalar
+      (types.listOf libConfig)
+      (types.attrsOf libConfig)
+    ]
+    // {
+      description = "libconfig type";
+    };
+
+  topLevel = types.attrsOf libConfig // {
+    description = ''
+      libconfig configuration. The format consists of an attributes
+      set (called a group) of settings. Each setting can be a scalar type
+      (boolean, integer, floating point number or string), a list of
+      scalars or a group itself
+    '';
+  };
+in
+{
+  options = {
+    fade = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Fade windows in and out.
+      '';
+    };
+
+    fadeDelta = mkOption {
+      type = types.ints.positive;
+      default = 10;
+      example = 5;
+      description = ''
+        Time between fade animation step (in ms).
+      '';
+    };
+
+    fadeSteps = mkOption {
+      type = pairOf (types.numbers.between 0.01 1);
+      default = [
+        0.028
+        0.03
+      ];
+      example = [
+        0.04
+        0.04
+      ];
+      description = ''
+        Opacity change between fade steps (in and out).
+      '';
+    };
+
+    fadeExclude = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "window_type *= 'menu'"
+        "name ~= 'Firefox$'"
+        "focused = 1"
+      ];
+      description = ''
+        List of conditions of windows that should not be faded.
+        See {manpage}`picom(1)` man page for more examples.
+      '';
+    };
+
+    shadow = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Draw window shadows.
+      '';
+    };
+
+    shadowOffsets = mkOption {
+      type = pairOf types.int;
+      default = [
+        (-15)
+        (-15)
+      ];
+      example = [
+        (-10)
+        (-15)
+      ];
+      description = ''
+        Left and right offset for shadows (in pixels).
+      '';
+    };
+
+    shadowOpacity = mkOption {
+      type = types.numbers.between 0 1;
+      default = 0.75;
+      example = 0.8;
+      description = ''
+        Window shadows opacity.
+      '';
+    };
+
+    shadowExclude = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "window_type *= 'menu'"
+        "name ~= 'Firefox$'"
+        "focused = 1"
+      ];
+      description = ''
+        List of conditions of windows that should have no shadow.
+        See {manpage}`picom(1)` man page for more examples.
+      '';
+    };
+
+    activeOpacity = mkOption {
+      type = types.numbers.between 0 1;
+      default = 1.0;
+      example = 0.8;
+      description = ''
+        Opacity of active windows.
+      '';
+    };
+
+    inactiveOpacity = mkOption {
+      type = types.numbers.between 0.1 1;
+      default = 1.0;
+      example = 0.8;
+      description = ''
+        Opacity of inactive windows.
+      '';
+    };
+
+    menuOpacity = mkOption {
+      type = types.numbers.between 0 1;
+      default = 1.0;
+      example = 0.8;
+      description = ''
+        Opacity of dropdown and popup menu.
+      '';
+    };
+
+    wintypes = mkOption {
+      type = types.attrs;
+      default = {
+        popup_menu = {
+          opacity = config.menuOpacity;
+        };
+        dropdown_menu = {
+          opacity = config.menuOpacity;
+        };
+      };
+      defaultText = lib.literalExpression ''
+        {
+          popup_menu = { opacity = config.${options.menuOpacity}; };
+          dropdown_menu = { opacity = config.${options.menuOpacity}; };
+        }
+      '';
+      example = { };
+      description = ''
+        Rules for specific window types.
+      '';
+    };
+
+    opacityRules = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "95:class_g = 'URxvt' && !_NET_WM_STATE@:32a"
+        "0:_NET_WM_STATE@:32a *= '_NET_WM_STATE_HIDDEN'"
+      ];
+      description = ''
+        Rules that control the opacity of windows, in format PERCENT:PATTERN.
+      '';
+    };
+
+    backend = mkOption {
+      type = types.enum [
+        "egl"
+        "glx"
+        "xrender"
+        "xr_glx_hybrid"
+      ];
+      default = "xrender";
+      description = ''
+        Backend to use: `egl`, `glx`, `xrender` or `xr_glx_hybrid`.
+      '';
+    };
+
+    vSync = mkOption {
+      type = types.either types.bool (
+        types.enum [
+          "none"
+          "drm"
+          "opengl"
+          "opengl-oml"
+          "opengl-swc"
+          "opengl-mswc"
+        ]
+      );
+      default = false;
+      apply =
+        x:
+        let
+          res = x != "none";
+          msg =
+            "The type of ${options.vSync} has changed to bool:"
+            + " interpreting ${x} as ${lib.boolToString res}";
+        in
+        if lib.isBool x then x else lib.warn msg res;
+
+      description = ''
+        Enable vertical synchronization. Chooses the best method
+        (drm, opengl, opengl-oml, opengl-swc, opengl-mswc) automatically.
+        The bool value should be used, the others are just for backwards compatibility.
+      '';
+    };
+
+    settings = mkOption {
+      type = topLevel;
+      default = { };
+      example = lib.literalExpression ''
+        blur =
+          { method = "gaussian";
+            size = 10;
+            deviation = 5.0;
+          };
+      '';
+      description = ''
+        Picom settings. Use this option to configure Picom settings that no
+        other option exposes, or to bypass an option. For the available options
+        see the CONFIGURATION FILES section at {manpage}`picom(1)`.
+      '';
+    };
+
+    extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      example = ''
+        animations = (
+          {
+            triggers = [ "open", "show" ];
+            preset = "slide-in";
+            direction = "up";
+            duration = 0.2;
+          }
+        )
+      '';
+      description = ''
+        Extra configuration lines to append to the picom configuration file.
+        Use this for values that `settings` cannot express, such as libconfig
+        lists of groups.
+      '';
+    };
+  };
+
+  config = {
+    settings = lib.mapAttrs (_: lib.mkDefault) {
+      # fading
+      fading = config.fade;
+      fade-delta = config.fadeDelta;
+      fade-in-step = lib.elemAt config.fadeSteps 0;
+      fade-out-step = lib.elemAt config.fadeSteps 1;
+      fade-exclude = config.fadeExclude;
+
+      # shadows
+      inherit (config) shadow;
+      shadow-offset-x = lib.elemAt config.shadowOffsets 0;
+      shadow-offset-y = lib.elemAt config.shadowOffsets 1;
+      shadow-opacity = config.shadowOpacity;
+      shadow-exclude = config.shadowExclude;
+
+      # opacity
+      active-opacity = config.activeOpacity;
+      inactive-opacity = config.inactiveOpacity;
+      opacity-rule = config.opacityRules;
+
+      # other options
+      inherit (config) backend wintypes;
+      vsync = config.vSync;
+    };
+
+    portable.files."picom.conf".text = lib.concatStringsSep "\n" [
+      (toConf config.settings)
+      config.extraConfig
+    ];
+  };
+}
diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index 6eb2ec459018..0dec9186f4c3 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -1,5 +1,6 @@
 {
   asciidoctor,
+  configFiles,
   dbus,
   docbook_xml_dtd_45,
   docbook_xsl,
@@ -108,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
+    configFiles = configFiles (import ./config-files.nix);
+    configModule = ./config-module.nix;
     updateScript = nix-update-script { };
   };
 
