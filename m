From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell-module
Date: Tue, 16 Sep 2025 19:21:27 +0000
Message-ID: <443544.patch.4048f036a2a6@nixpkgs.nixlore.dev>
In-Reply-To: <443544@nixpkgs.nixlore.dev>
References: <443544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443544/commits/4048f036a2a60cf5f8d1449c27c85e16540284ed
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |   1 +
 nixos/modules/programs/nushell.nix | 294 +++++++++++++++++++++++++++++
 2 files changed, 295 insertions(+)
 create mode 100644 nixos/modules/programs/nushell.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a439e0a9cf3e..7afdaebf46a5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -281,6 +281,7 @@
   ./programs/noisetorch.nix
   ./programs/npm.nix
   ./programs/ns-usbloader.nix
+  ./programs/nushell.nix
   ./programs/oblogout.nix
   ./programs/obs-studio.nix
   ./programs/oddjobd.nix
diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
new file mode 100644
index 000000000000..d6491d129d66
--- /dev/null
+++ b/nixos/modules/programs/nushell.nix
@@ -0,0 +1,294 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+  inherit (lib.hm.nushell) isNushellInline toNushell;
+  cfg = config.programs.nushell;
+
+  configDir =
+    if pkgs.stdenv.isDarwin && !config.xdg.enable then
+      "Library/Application Support/nushell"
+    else
+      "${config.xdg.configHome}/nushell";
+
+  linesOrSource =
+    name:
+    types.submodule (
+      { config, ... }:
+      {
+        options = {
+          text = lib.mkOption {
+            type = types.lines;
+            default = if config.source != null then builtins.readFile config.source else "";
+            defaultText = lib.literalExpression "if source is defined, the content of source, otherwise empty";
+            description = ''
+              Text of the nushell {file}`${name}` file.
+              If unset then the source option will be preferred.
+            '';
+          };
+
+          source = lib.mkOption {
+            type = types.nullOr types.path;
+            default = null;
+            description = ''
+              Path of the nushell {file}`${name}` file to use.
+              If the text option is set, it will be preferred.
+            '';
+          };
+        };
+      }
+    );
+in
+{
+  meta.maintainers = with lib.maintainers; [ guelakais ];
+
+  options.programs.nushell = {
+    enable = lib.mkEnableOption "nushell";
+
+    package = lib.mkPackageOption pkgs "nushell" { nullable = true; };
+
+    configFile = lib.mkOption {
+      type = types.nullOr (linesOrSource "config.nu");
+      default = null;
+      example = lib.literalExpression ''
+        {
+          text = '''
+            const NU_LIB_DIRS = $NU_LIB_DIRS ++ ''${
+              lib.hm.nushell.toNushell (lib.concatStringsSep ":" [ ./scripts ])
+            }
+            $env.config.filesize_metric = false
+            $env.config.table_mode = 'rounded'
+            $env.config.use_ls_colors = true
+          ''';
+        }
+      '';
+      description = ''
+        The configuration file to be used for nushell.
+
+        See <https://www.nushell.sh/book/configuration.html#configuration> for more information.
+      '';
+    };
+
+    envFile = lib.mkOption {
+      type = types.nullOr (linesOrSource "env.nu");
+      default = null;
+      example = ''
+        $env.FOO = 'BAR'
+      '';
+      description = ''
+        The environment variables file to be used for nushell.
+
+        See <https://www.nushell.sh/book/configuration.html#configuration> for more information.
+      '';
+    };
+
+    loginFile = lib.mkOption {
+      type = types.nullOr (linesOrSource "login.nu");
+      default = null;
+      example = ''
+        # Prints "Hello, World" upon logging into tty1
+        if (tty) == "/dev/tty1" {
+          echo "Hello, World"
+        }
+      '';
+      description = ''
+        The login file to be used for nushell upon logging in.
+
+        See <https://www.nushell.sh/book/configuration.html#configuring-nu-as-a-login-shell> for more information.
+      '';
+    };
+
+    extraConfig = lib.mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Additional configuration to add to the nushell configuration file.
+      '';
+    };
+
+    extraEnv = lib.mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Additional configuration to add to the nushell environment variables file.
+      '';
+    };
+
+    extraLogin = lib.mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Additional configuration to add to the nushell login file.
+      '';
+    };
+
+    plugins = lib.mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.nushellPlugins.formats ]";
+      description = ''
+        A list of nushell plugins to write to the plugin registry file.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = types.attrsOf lib.hm.types.nushellValue;
+      default = { };
+      example = {
+        show_banner = false;
+        history.format = "sqlite";
+      };
+      description = ''
+        Nushell settings. These will be flattened and assigned one by one to `$env.config` to avoid overwriting the default or existing options.
+
+        For example:
+        ```nix
+        {
+          show_banner = false;
+          completions.external = {
+            enable = true;
+            max_results = 200;
+          };
+        }
+        ```
+        becomes:
+        ```nushell
+        $env.config.completions.external.enable = true
+        $env.config.completions.external.max_results = 200
+        $env.config.show_banner = false
+        ```
+      '';
+    };
+
+    shellAliases = lib.mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = {
+        ll = "ls -l";
+        g = "git";
+      };
+      description = ''
+        An attribute set that maps aliases (the top level attribute names in
+        this option) to command strings or directly to build outputs.
+      '';
+    };
+
+    environmentVariables = lib.mkOption {
+      type = types.attrsOf lib.hm.types.nushellValue;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          FOO = "BAR";
+          LIST_VALUE = [ "foo" "bar" ];
+          PROMPT_COMMAND = lib.hm.nushell.mkNushellInline '''{|| "> "}''';
+          ENV_CONVERSIONS.PATH = {
+            from_string = lib.hm.nushell.mkNushellInline "{|s| $s | split row (char esep) }";
+            to_string = lib.hm.nushell.mkNushellInline "{|v| $v | str join (char esep) }";
+          };
+        }
+      '';
+      description = ''
+        Environment variables to be set.
+
+        Inline values can be set with `lib.hm.nushell.mkNushellInline`.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    warnings = lib.optional (cfg.package == null && cfg.plugins != [ ]) ''
+      You have configured `plugins` for `nushell` but have not set `package`.
+
+      The listed plugins will not be installed.
+    '';
+
+    home.packages = lib.mkIf (cfg.package != null) [ cfg.package ];
+
+    home.extraDependencies = cfg.plugins; # make sure the plugins are not garbage-collected
+
+    home.file = lib.mkMerge [
+      (
+        let
+          writeConfig =
+            cfg.configFile != null || cfg.extraConfig != "" || aliasesStr != "" || cfg.settings != { };
+
+          aliasesStr = lib.concatLines (
+            lib.mapAttrsToList (k: v: "alias ${toNushell { } k} = ${v}") cfg.shellAliases
+          );
+        in
+        lib.mkIf writeConfig {
+          "${configDir}/config.nu".text = lib.mkMerge [
+            (
+              let
+                hasEnvVars = cfg.environmentVariables != { };
+                envVarsStr = ''
+                  load-env ${toNushell { } cfg.environmentVariables}
+                '';
+              in
+              lib.mkIf hasEnvVars envVarsStr
+            )
+            (
+              let
+                flattenSettings =
+                  let
+                    joinDot = a: b: "${if a == "" then "" else "${a}."}${b}";
+                    unravel =
+                      prefix: value:
+                      if lib.isAttrs value && !isNushellInline value then
+                        lib.concatMap (key: unravel (joinDot prefix key) value.${key}) (builtins.attrNames value)
+                      else
+                        [ (lib.nameValuePair prefix value) ];
+                  in
+                  unravel "";
+                mkLine =
+                  { name, value }:
+                  ''
+                    $env.config.${name} = ${toNushell { } value}
+                  '';
+                settingsLines = lib.concatMapStrings mkLine (flattenSettings cfg.settings);
+
+              in
+              lib.mkIf (cfg.settings != { }) settingsLines
+            )
+            (lib.mkIf (cfg.configFile != null) cfg.configFile.text)
+            cfg.extraConfig
+            aliasesStr
+          ];
+        }
+      )
+
+      (lib.mkIf (cfg.envFile != null || cfg.extraEnv != "") {
+        "${configDir}/env.nu".text = lib.mkMerge [
+          (lib.mkIf (cfg.envFile != null) cfg.envFile.text)
+          cfg.extraEnv
+        ];
+      })
+      (lib.mkIf (cfg.loginFile != null || cfg.extraLogin != "") {
+        "${configDir}/login.nu".text = lib.mkMerge [
+          (lib.mkIf (cfg.loginFile != null) cfg.loginFile.text)
+          cfg.extraLogin
+        ];
+      })
+
+      (
+        let
+          msgPackz = pkgs.runCommand "nushellMsgPackz" { } ''
+            mkdir -p "$out"
+            ${lib.getExe cfg.package} \
+              --plugin-config "$out/plugin.msgpackz" \
+              --commands '${
+                lib.concatStringsSep "; " (map (plugin: "plugin add ${lib.getExe plugin}") cfg.plugins)
+              }'
+          '';
+        in
+        lib.mkIf ((cfg.package != null) && (cfg.plugins != [ ])) {
+          "${configDir}/plugin.msgpackz".source = "${msgPackz}/plugin.msgpackz";
+        }
+      )
+    ];
+  };
+}
