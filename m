From: "KaoriLovesCakes" <self.bqnguyen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kanata.services.default: init
Date: Wed, 25 Feb 2026 14:33:16 +0000
Message-ID: <494052.patch.50191cf849df@nixpkgs.nixlore.dev>
In-Reply-To: <494052@nixpkgs.nixlore.dev>
References: <494052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494052/commits/50191cf849df59569849dc527b38e663d6a5bcb8
X-GitHub-Login: KaoriLovedCakes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/documentation/modular-services.nix   |   1 +
 nixos/modules/services/hardware/arsenik.nix   |  38 ++--
 nixos/modules/services/hardware/kanata.nix    | 192 +---------------
 pkgs/by-name/ka/kanata/package.nix            |   9 +
 pkgs/by-name/ka/kanata/service.nix            | 215 ++++++++++++++++++
 5 files changed, 248 insertions(+), 207 deletions(-)
 create mode 100644 pkgs/by-name/ka/kanata/service.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 5e004d6a8332..91e2523de78e 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -21,6 +21,7 @@ let
     _file = "${__curPos.file}:${toString __curPos.line}";
     options = {
       "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
+      "<imports = [ pkgs.kanata.services.default ]>" = fakeSubmodule pkgs.kanata.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
     };
   };
diff --git a/nixos/modules/services/hardware/arsenik.nix b/nixos/modules/services/hardware/arsenik.nix
index aa6ad4795f8b..26623faa0e7e 100644
--- a/nixos/modules/services/hardware/arsenik.nix
+++ b/nixos/modules/services/hardware/arsenik.nix
@@ -85,7 +85,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-
     assertions = [
       {
         assertion = cfg.wide -> cfg.anglemod;
@@ -97,22 +96,25 @@ in
       }
     ];
 
-    services.kanata =
-      let
-        src = "${cfg.package}/share/arsenik";
-        defsrc = "${if cfg.mac then "mac" else "pc"}${if cfg.wide then "_wide" else ""}${
-          if cfg.anglemod then "_anglemod" else ""
-        }";
-        base = "base${if cfg.lt then "_lt" else ""}${if cfg.hrm then "_hrm" else ""}";
-        symbols = "symbols_${if cfg.lafayette then "lafayette" else "noop"}${
-          if cfg.num then "_num" else ""
-        }";
-        navigation = "navigation${if cfg.vim then "_vim" else ""}";
-        alias = "${cfg.layout}_${if cfg.mac then "mac" else "pc"}";
-      in
-      {
-        enable = true;
-        keyboards.arsenik.config = ''
+    services.kanata.enable = true;
+
+    system.services.arsenik = {
+      imports = [ pkgs.kanata.services.default ];
+
+      kanata.config =
+        let
+          src = "${cfg.package}/share/arsenik";
+          defsrc = "${if cfg.mac then "mac" else "pc"}${if cfg.wide then "_wide" else ""}${
+            if cfg.anglemod then "_anglemod" else ""
+          }";
+          base = "base${if cfg.lt then "_lt" else ""}${if cfg.hrm then "_hrm" else ""}";
+          symbols = "symbols_${if cfg.lafayette then "lafayette" else "noop"}${
+            if cfg.num then "_num" else ""
+          }";
+          navigation = "navigation${if cfg.vim then "_vim" else ""}";
+          alias = "${cfg.layout}_${if cfg.mac then "mac" else "pc"}";
+        in
+        ''
           (defvar
             tap_timeout ${toString cfg.tap_timeout}
             hold_timeout ${toString cfg.hold_timeout}
@@ -125,6 +127,6 @@ in
           (defalias run ${cfg.run})
           (include ${src}/defalias/${alias}.kbd)
         '';
-      };
+    };
   };
 }
diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
index 08829cdf0351..a6d23776bbe6 100644
--- a/nixos/modules/services/hardware/kanata.nix
+++ b/nixos/modules/services/hardware/kanata.nix
@@ -2,208 +2,22 @@
   config,
   lib,
   pkgs,
-  utils,
   ...
 }:
 let
   cfg = config.services.kanata;
-
-  upstreamDoc = "See [the upstream documentation](https://github.com/jtroo/kanata/blob/main/docs/config.adoc) and [example config files](https://github.com/jtroo/kanata/tree/main/cfg_samples) for more information.";
-
-  keyboard =
-    { name, config, ... }:
-    {
-      options = {
-        devices = lib.mkOption {
-          type = lib.types.listOf lib.types.str;
-          default = [ ];
-          example = [ "/dev/input/by-id/usb-0000_0000-event-kbd" ];
-          description = ''
-            Paths to keyboard devices.
-
-            An empty list, the default value, lets kanata detect which
-            input devices are keyboards and intercept them all.
-          '';
-        };
-        config = lib.mkOption {
-          type = lib.types.lines;
-          example = ''
-            (defsrc
-              caps)
-
-            (deflayermap (default-layer)
-              ;; tap caps lock as caps lock, hold caps lock as left control
-              caps (tap-hold 100 100 caps lctl))
-          '';
-          description = ''
-            Configuration other than `defcfg`.
-
-            ${upstreamDoc}
-          '';
-        };
-        extraDefCfg = lib.mkOption {
-          type = lib.types.lines;
-          default = "";
-          example = "danger-enable-cmd yes";
-          description = ''
-            Configuration of `defcfg` other than `linux-dev` (generated
-            from the devices option) and
-            `linux-continue-if-no-devs-found` (hardcoded to be yes).
-
-            ${upstreamDoc}
-          '';
-        };
-        configFile = lib.mkOption {
-          type = lib.types.path;
-          default = mkConfig name config;
-          defaultText = "A config file generated by values from other kanata module options.";
-          description = ''
-            The config file.
-
-            By default, it is generated by values from other kanata
-            module options.
-
-            You can also set it to your own full config file which
-            overrides all other kanata module options.  ${upstreamDoc}
-          '';
-        };
-        extraArgs = lib.mkOption {
-          type = lib.types.listOf lib.types.str;
-          default = [ ];
-          description = "Extra command line arguments passed to kanata.";
-        };
-        port = lib.mkOption {
-          type = lib.types.nullOr lib.types.port;
-          default = null;
-          example = 6666;
-          description = ''
-            Port to run the TCP server on. `null` will not run the server.
-          '';
-        };
-      };
-    };
-
-  mkName = name: "kanata-${name}";
-
-  mkDevices =
-    devices:
-    let
-      devicesString = lib.pipe devices [
-        (map (device: "\"" + device + "\""))
-        (lib.concatStringsSep " ")
-      ];
-    in
-    lib.optionalString ((lib.length devices) > 0) "linux-dev (${devicesString})";
-
-  mkConfig =
-    name: keyboard:
-    pkgs.writeTextFile {
-      name = "${mkName name}-config.kdb";
-      text = ''
-        (defcfg
-          ${keyboard.extraDefCfg}
-          ${mkDevices keyboard.devices}
-          linux-continue-if-no-devs-found yes)
-
-        ${keyboard.config}
-      '';
-      # Only the config file generated by this module is checked.  A
-      # user-provided one is not checked because it may not be available
-      # at build time.  I think this is a good balance between module
-      # complexity and functionality.
-      checkPhase = ''
-        ${lib.getExe cfg.package} --cfg "$target" --check --debug
-      '';
-    };
-
-  mkService =
-    name: keyboard:
-    lib.nameValuePair (mkName name) {
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        Type = "notify";
-        ExecStart = ''
-          ${lib.getExe cfg.package} \
-            --cfg ${keyboard.configFile} \
-            --symlink-path ''${RUNTIME_DIRECTORY}/${name} \
-            ${lib.optionalString (keyboard.port != null) "--port ${toString keyboard.port}"} \
-            ${utils.escapeSystemdExecArgs keyboard.extraArgs}
-        '';
-
-        DynamicUser = true;
-        RuntimeDirectory = mkName name;
-        SupplementaryGroups = with config.users.groups; [
-          input.name
-          uinput.name
-        ];
-
-        # hardening
-        DeviceAllow = [
-          "/dev/uinput rw"
-          "char-input r"
-        ];
-        CapabilityBoundingSet = [ "" ];
-        DevicePolicy = "closed";
-        IPAddressAllow = lib.optional (keyboard.port != null) "localhost";
-        IPAddressDeny = [ "any" ];
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        PrivateNetwork = keyboard.port == null;
-        PrivateUsers = true;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        RestrictAddressFamilies = [ "AF_UNIX" ] ++ lib.optional (keyboard.port != null) "AF_INET";
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        SystemCallArchitectures = [ "native" ];
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-          "~@resources"
-        ];
-        UMask = "0077";
-      };
-    };
 in
 {
   options.services.kanata = {
     enable = lib.mkEnableOption "kanata, a tool to improve keyboard comfort and usability with advanced customization";
-    package = lib.mkPackageOption pkgs "kanata" {
-      example = [ "kanata-with-cmd" ];
-      extraDescription = ''
-        ::: {.note}
-        If {option}`danger-enable-cmd` is enabled in any of the keyboards, the
-        `kanata-with-cmd` package should be used.
-        :::
-      '';
-    };
-    keyboards = lib.mkOption {
-      type = lib.types.attrsOf (lib.types.submodule keyboard);
-      default = { };
-      description = "Keyboard configurations.";
-    };
   };
 
   config = lib.mkIf cfg.enable {
-    warnings =
-      let
-        keyboardsWithEmptyDevices = lib.filterAttrs (name: keyboard: keyboard.devices == [ ]) cfg.keyboards;
-        existEmptyDevices = lib.length (lib.attrNames keyboardsWithEmptyDevices) > 0;
-        moreThanOneKeyboard = lib.length (lib.attrNames cfg.keyboards) > 1;
-      in
-      lib.optional (existEmptyDevices && moreThanOneKeyboard)
-        "One device can only be intercepted by one kanata instance.  Setting services.kanata.keyboards.${lib.head (lib.attrNames keyboardsWithEmptyDevices)}.devices = [ ] and using more than one services.kanata.keyboards may cause a race condition.";
+    system.services.kanata = {
+      imports = [ pkgs.kanata.services.default ];
+    };
 
     hardware.uinput.enable = true;
-
-    systemd.services = lib.mapAttrs' mkService cfg.keyboards;
   };
 
   meta.maintainers = with lib.maintainers; [ linj ];
diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index 2cc8f653c30a..b027f25df1b2 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -13,6 +13,8 @@
   writeShellApplication,
   writeShellScriptBin,
   withCmd ? false,
+
+  writeTextFile,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanata";
@@ -65,6 +67,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
         })
       else
         null;
+
+    services.default = {
+      imports = [
+        (lib.modules.importApply ./service.nix { inherit writeTextFile; })
+      ];
+      kanata.package = lib.mkDefault finalAttrs.finalPackage;
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/ka/kanata/service.nix b/pkgs/by-name/ka/kanata/service.nix
new file mode 100644
index 000000000000..cfe429a864aa
--- /dev/null
+++ b/pkgs/by-name/ka/kanata/service.nix
@@ -0,0 +1,215 @@
+{
+  writeTextFile,
+}:
+{
+  config,
+  lib,
+  name,
+  options,
+  ...
+}:
+
+let
+  cfg = config.kanata;
+
+  upstreamDoc = "See [the upstream documentation](https://github.com/jtroo/kanata/blob/main/docs/config.adoc) and [example config files](https://github.com/jtroo/kanata/tree/main/cfg_samples) for more information.";
+
+in
+{
+  _class = "service";
+
+  options.kanata = {
+    package = lib.mkOption {
+      example = [ "kanata-with-cmd" ];
+      type = lib.types.package;
+      description = ''
+        The kanata package to use.
+
+        ::: {.note}
+        If {option}`danger-enable-cmd` is enabled in any of the keyboards, the
+        `kanata-with-cmd` package should be used.
+        :::
+      '';
+    };
+
+    devices = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "/dev/input/by-id/usb-0000_0000-event-kbd" ];
+      description = ''
+        Paths to keyboard devices.
+
+        An empty list, the default value, lets kanata detect which
+        input devices are keyboards and intercept them all.
+      '';
+    };
+
+    config = lib.mkOption {
+      type = lib.types.lines;
+      default = ''
+        (defsrc
+        )
+
+        (deflayer default
+        )
+      '';
+      example = ''
+        (defsrc
+          caps)
+
+        (deflayermap (default-layer)
+          ;; tap caps lock as caps lock, hold caps lock as left control
+          caps (tap-hold 100 100 caps lctl))
+      '';
+      description = ''
+        Configuration other than `defcfg`.
+
+        ${upstreamDoc}
+      '';
+    };
+
+    extraDefCfg = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      example = "danger-enable-cmd yes";
+      description = ''
+        Configuration of `defcfg` other than `linux-dev` (generated
+        from the devices option) and
+        `linux-continue-if-no-devs-found` (hardcoded to be yes).
+
+        ${upstreamDoc}
+      '';
+    };
+
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      defaultText = "A config file generated by values from other kanata module options.";
+      description = ''
+        The config file.
+
+        By default, it is generated by values from other kanata
+        module options.
+
+        You can also set it to your own full config file which
+        overrides all other kanata module options.  ${upstreamDoc}
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      description = "Extra command line arguments passed to kanata.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.nullOr lib.types.port;
+      default = null;
+      example = 6666;
+      description = ''
+        Port to run the TCP server on. `null` will not run the server.
+      '';
+    };
+
+    groups = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [
+        "input"
+        "uinput"
+      ];
+      description = "SupplementaryGroup for systemd service.";
+    };
+  };
+
+  config = {
+    kanata.configFile = lib.mkDefault (writeTextFile {
+      name = "kanata-${name}.kdb";
+      text =
+        let
+          mkDevices =
+            devices:
+            let
+              devicesString = lib.pipe devices [
+                (map (device: "\"" + device + "\""))
+                (lib.concatStringsSep " ")
+              ];
+            in
+            lib.optionalString ((lib.length devices) > 0) "linux-dev (${devicesString})";
+        in
+        ''
+          (defcfg
+            ${cfg.extraDefCfg}
+            ${mkDevices cfg.devices}
+            linux-continue-if-no-devs-found yes)
+
+          ${lib.optionalString (cfg.config != null) cfg.config}
+        '';
+      # Only the config file generated by this module is checked.  A
+      # user-provided one is not checked because it may not be available
+      # at build time.  I think this is a good balance between module
+      # complexity and functionality.
+      checkPhase = ''
+        ${lib.getExe cfg.package} --cfg "$target" --check --debug
+      '';
+    });
+
+    process = {
+      argv = [
+        (lib.getExe cfg.package)
+        "--cfg=${cfg.configFile}"
+        "--symlink-path=\${RUNTIME_DIRECTORY}/${name}"
+      ]
+      ++ lib.optional (cfg.port != null) "--port=${cfg.port}"
+      ++ cfg.extraArgs;
+    };
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd = {
+      mainExecStart = lib.concatStringsSep " " config.process.argv;
+      service = {
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "notify";
+
+          DynamicUser = true;
+          RuntimeDirectory = name;
+          SupplementaryGroups = cfg.groups;
+
+          # hardening
+          DeviceAllow = [
+            "/dev/uinput rw"
+            "char-input r"
+          ];
+          CapabilityBoundingSet = [ "" ];
+          DevicePolicy = "closed";
+          IPAddressAllow = lib.optional (cfg.port != null) "localhost";
+          IPAddressDeny = [ "any" ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          PrivateNetwork = cfg.port == null;
+          PrivateUsers = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          RestrictAddressFamilies = [ "AF_UNIX" ] ++ lib.optional (cfg.port != null) "AF_INET";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          SystemCallArchitectures = [ "native" ];
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
+          UMask = "0077";
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ linj ];
+}
