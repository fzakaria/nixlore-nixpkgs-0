From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dms-shell: rename to dux-shell, 1.6.3 -> 2.0.0
Date: Wed, 21 Oct 2026 06:48:41 +0000
Message-ID: <576705.patch.477c1bdb0ac3@nixpkgs.nixlore.dev>
In-Reply-To: <576705@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705/commits/477c1bdb0ac3b74925682806419417b778f25866
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   6 +-
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/programs/wayland/dms-shell.nix  | 172 -----------------
 nixos/modules/programs/wayland/dux-shell.nix  | 173 ++++++++++++++++++
 .../services/display-managers/dms-greeter.nix |  28 +--
 pkgs/by-name/dm/dms-shell/package.nix         | 123 -------------
 pkgs/by-name/du/dux-shell/package.nix         | 125 +++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 8 files changed, 318 insertions(+), 312 deletions(-)
 delete mode 100644 nixos/modules/programs/wayland/dms-shell.nix
 create mode 100644 nixos/modules/programs/wayland/dux-shell.nix
 delete mode 100644 pkgs/by-name/dm/dms-shell/package.nix
 create mode 100644 pkgs/by-name/du/dux-shell/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 25d312b17660..ca7927cb769a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -417,8 +417,10 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
-- The `programs.dms-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dms-shell.excludePackages`. Networking and calendar backends are configured separately.
-- `programs.dms-shell` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
+- Use `pkgs.dux-shell` instead of `pkgs.dms-shell`. Replace `programs.dms-shell` with `programs.dux-shell` in your configuration. Dux Shell 2.0.0 replaces DankMaterialShell and keeps compatibility aliases for the old names. The command remains `dms`, and the systemd user service remains `dms.service`. The greeter's `configHome` option reads configuration from `~/.config/dms`, `~/.local/state/dms`, and `~/.cache/dms`.
+
+- The `programs.dux-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dux-shell.excludePackages`. Networking and calendar backends are configured separately.
+- `programs.dux-shell` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
 
 - `services.porn-vault.settings.persistence.libraryPath` needs to be appended with "/library" for existing users using a non-default value for that option, due to upstream changes.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3014fe4973ea..cf9545801167 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -363,7 +363,7 @@
   ./programs/vivid.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
-  ./programs/wayland/dms-shell.nix
+  ./programs/wayland/dux-shell.nix
   ./programs/wayland/dwl.nix
   ./programs/wayland/gtklock.nix
   ./programs/wayland/hyprland.nix
diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
deleted file mode 100644
index ab65d81c1020..000000000000
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ /dev/null
@@ -1,172 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  utils,
-  ...
-}:
-
-let
-  inherit (lib)
-    mkEnableOption
-    mkOption
-    mkIf
-    mkPackageOption
-    types
-    mapAttrs
-    mapAttrs'
-    filterAttrs
-    ;
-
-  cfg = config.programs.dms-shell;
-
-  path = [
-    "programs"
-    "dms-shell"
-  ];
-
-  builtInRemovedMsg = "This is now built-in in DMS and doesn't need additional dependencies.";
-in
-{
-  imports = [
-    (lib.mkRemovedOptionModule (path ++ [ "enableBrightnessControl" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableColorPicker" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (
-      path ++ [ "enableSystemSound" ]
-    ) "qtmultimedia is now included on dms-shell package.")
-    (lib.mkRemovedOptionModule (path ++ [ "enableClipboard" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableSystemMonitoring" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableClipboardPaste" ]) builtInRemovedMsg)
-    (lib.mkRemovedOptionModule (path ++ [ "enableVPN" ])
-      "Networking backends are detected by DMS at runtime. Configure the desired networking service separately."
-    )
-    (lib.mkRemovedOptionModule (path ++ [ "enableDynamicTheming" ])
-      "matugen is included in the default DMS environment. Use programs.dms-shell.excludePackages to exclude it."
-    )
-    (lib.mkRemovedOptionModule (path ++ [ "enableAudioWavelength" ])
-      "cava is included in the default DMS environment. Use programs.dms-shell.excludePackages to exclude it."
-    )
-    (lib.mkRemovedOptionModule (
-      path ++ [ "enableCalendarEvents" ]
-    ) "Install a supported calendar backend separately and select it in DMS settings.")
-  ];
-
-  options.programs.dms-shell = {
-    enable = mkEnableOption "DankMaterialShell, a complete desktop shell for Wayland compositors";
-
-    package = mkPackageOption pkgs "dms-shell" { };
-
-    excludePackages = mkOption {
-      type = types.listOf types.package;
-      default = [ ];
-      description = "Which packages DMS should exclude from its default environment.";
-    };
-
-    systemd = {
-      enable = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to enable DankMaterialShell systemd startup service.
-        '';
-      };
-
-      target = mkOption {
-        type = types.str;
-        default = "graphical-session.target";
-        description = ''
-          The systemd target that will automatically start the DankMaterialShell service.
-
-          Common targets include:
-          - `graphical-session.target` for most desktop environments
-          - `wayland-session.target` for Wayland-specific sessions
-        '';
-      };
-
-      restartIfChanged = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to restart the dms.service when the DankMaterialShell package or
-          configuration changes. This ensures the latest version is always running
-          after a system rebuild.
-        '';
-      };
-    };
-
-    quickshell = {
-      package = mkPackageOption pkgs "quickshell" { };
-    };
-
-    plugins = mkOption {
-      type = types.attrsOf (
-        types.submodule {
-          options = {
-            enable = mkOption {
-              type = types.bool;
-              default = true;
-              description = "Whether to enable this plugin";
-            };
-            src = mkOption {
-              type = types.either types.package types.path;
-              description = "Source of the plugin package or path";
-            };
-          };
-        }
-      );
-      default = { };
-      description = "DMS Plugins to install and enable";
-      example = lib.literalExpression ''
-        {
-          DockerManager = {
-            src = pkgs.fetchFromGitHub {
-              owner = "LuckShiba";
-              repo = "DmsDockerManager";
-              rev = "v1.2.0";
-              sha256 = "sha256-VoJCaygWnKpv0s0pqTOmzZnPM922qPDMHk4EPcgVnaU=";
-            };
-          };
-          AnotherPlugin = {
-            enable = true;
-            src = pkgs.another-plugin;
-          };
-        }
-      '';
-    };
-  };
-
-  config = mkIf cfg.enable {
-    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
-
-    systemd.user.services.dms = lib.mkIf cfg.systemd.enable {
-      wantedBy = [ cfg.systemd.target ];
-      restartIfChanged = cfg.systemd.restartIfChanged;
-      path = lib.mkForce [ ];
-    };
-
-    environment.systemPackages = utils.removePackagesByName [
-      cfg.package
-      cfg.quickshell.package
-      pkgs.matugen
-      pkgs.cava
-    ] cfg.excludePackages;
-
-    environment.etc =
-      mapAttrs'
-        (name: value: {
-          name = "xdg/quickshell/dms-plugins/${name}";
-          inherit value;
-        })
-        (
-          mapAttrs (name: plugin: {
-            source = plugin.src;
-          }) (filterAttrs (n: v: v.enable) cfg.plugins)
-        );
-
-    services.accounts-daemon.enable = lib.mkDefault true;
-    hardware.i2c.enable = lib.mkDefault true;
-    hardware.graphics.enable = lib.mkDefault true;
-  };
-
-  meta.teams = [ lib.teams.danklinux ];
-}
diff --git a/nixos/modules/programs/wayland/dux-shell.nix b/nixos/modules/programs/wayland/dux-shell.nix
new file mode 100644
index 000000000000..75df5ccf0720
--- /dev/null
+++ b/nixos/modules/programs/wayland/dux-shell.nix
@@ -0,0 +1,173 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkIf
+    mkPackageOption
+    types
+    mapAttrs
+    mapAttrs'
+    filterAttrs
+    ;
+
+  cfg = config.programs.dux-shell;
+
+  path = [
+    "programs"
+    "dux-shell"
+  ];
+
+  builtInRemovedMsg = "This is now built-in in DMS and doesn't need additional dependencies.";
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "dms-shell" ] [ "programs" "dux-shell" ])
+    (lib.mkRemovedOptionModule (path ++ [ "enableBrightnessControl" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableColorPicker" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableSystemSound" ]
+    ) "qtmultimedia is now included on dux-shell package.")
+    (lib.mkRemovedOptionModule (path ++ [ "enableClipboard" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableSystemMonitoring" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableClipboardPaste" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableVPN" ])
+      "Networking backends are detected by DMS at runtime. Configure the desired networking service separately."
+    )
+    (lib.mkRemovedOptionModule (path ++ [ "enableDynamicTheming" ])
+      "matugen is included in the default DMS environment. Use programs.dux-shell.excludePackages to exclude it."
+    )
+    (lib.mkRemovedOptionModule (path ++ [ "enableAudioWavelength" ])
+      "cava is included in the default DMS environment. Use programs.dux-shell.excludePackages to exclude it."
+    )
+    (lib.mkRemovedOptionModule (
+      path ++ [ "enableCalendarEvents" ]
+    ) "Install a supported calendar backend separately and select it in DMS settings.")
+  ];
+
+  options.programs.dux-shell = {
+    enable = mkEnableOption "Dux Shell, a complete desktop shell for Wayland compositors";
+
+    package = mkPackageOption pkgs "dux-shell" { };
+
+    excludePackages = mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      description = "Which packages DMS should exclude from its default environment.";
+    };
+
+    systemd = {
+      enable = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to enable Dux Shell systemd startup service.
+        '';
+      };
+
+      target = mkOption {
+        type = types.str;
+        default = "graphical-session.target";
+        description = ''
+          The systemd target that will automatically start the Dux Shell service.
+
+          Common targets include:
+          - `graphical-session.target` for most desktop environments
+          - `wayland-session.target` for Wayland-specific sessions
+        '';
+      };
+
+      restartIfChanged = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to restart the dms.service when the Dux Shell package or
+          configuration changes. This ensures the latest version is always running
+          after a system rebuild.
+        '';
+      };
+    };
+
+    quickshell = {
+      package = mkPackageOption pkgs "quickshell" { };
+    };
+
+    plugins = mkOption {
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            enable = mkOption {
+              type = types.bool;
+              default = true;
+              description = "Whether to enable this plugin";
+            };
+            src = mkOption {
+              type = types.either types.package types.path;
+              description = "Source of the plugin package or path";
+            };
+          };
+        }
+      );
+      default = { };
+      description = "DMS Plugins to install and enable";
+      example = lib.literalExpression ''
+        {
+          DockerManager = {
+            src = pkgs.fetchFromGitHub {
+              owner = "LuckShiba";
+              repo = "DmsDockerManager";
+              rev = "v1.2.0";
+              sha256 = "sha256-VoJCaygWnKpv0s0pqTOmzZnPM922qPDMHk4EPcgVnaU=";
+            };
+          };
+          AnotherPlugin = {
+            enable = true;
+            src = pkgs.another-plugin;
+          };
+        }
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
+
+    systemd.user.services.dms = lib.mkIf cfg.systemd.enable {
+      wantedBy = [ cfg.systemd.target ];
+      restartIfChanged = cfg.systemd.restartIfChanged;
+      path = lib.mkForce [ ];
+    };
+
+    environment.systemPackages = utils.removePackagesByName [
+      cfg.package
+      cfg.quickshell.package
+      pkgs.matugen
+      pkgs.cava
+    ] cfg.excludePackages;
+
+    environment.etc =
+      mapAttrs'
+        (name: value: {
+          name = "xdg/quickshell/dms-plugins/${name}";
+          inherit value;
+        })
+        (
+          mapAttrs (name: plugin: {
+            source = plugin.src;
+          }) (filterAttrs (n: v: v.enable) cfg.plugins)
+        );
+
+    services.accounts-daemon.enable = lib.mkDefault true;
+    hardware.i2c.enable = lib.mkDefault true;
+    hardware.graphics.enable = lib.mkDefault true;
+  };
+
+  meta.teams = [ lib.teams.danklinux ];
+}
diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
index 53996b3f064f..5250234c40ba 100644
--- a/nixos/modules/services/display-managers/dms-greeter.nix
+++ b/nixos/modules/services/display-managers/dms-greeter.nix
@@ -19,7 +19,7 @@ let
     ;
 
   cfg = config.services.displayManager.dms-greeter;
-  cfgDms = config.programs.dms-shell;
+  cfgDms = config.programs.dux-shell;
   cfgAutoLogin = config.services.displayManager.autoLogin;
   sessionData = config.services.displayManager.sessionData;
 
@@ -101,9 +101,9 @@ let
   configFilesFromHome =
     if cfg.configHome != null then
       [
-        "${cfg.configHome}/.config/DankMaterialShell/settings.json"
-        "${cfg.configHome}/.local/state/DankMaterialShell/session.json"
-        "${cfg.configHome}/.cache/DankMaterialShell/dms-colors.json"
+        "${cfg.configHome}/.config/dms/settings.json"
+        "${cfg.configHome}/.local/state/dms/session.json"
+        "${cfg.configHome}/.cache/dms/dms-colors.json"
       ]
     else
       [ ];
@@ -171,12 +171,12 @@ in
       default = [ ];
       example = literalExpression ''
         [
-          "/home/user/.config/DankMaterialShell/settings.json"
-          "/home/user/.local/state/DankMaterialShell/session.json"
+          "/home/user/.config/dms/settings.json"
+          "/home/user/.local/state/dms/session.json"
         ]
       '';
       description = ''
-        List of DankMaterialShell configuration files to copy into the greeter
+        List of Dux Shell configuration files to copy into the greeter
         data directory at `/var/lib/dms-greeter`.
 
         This is useful for preserving user preferences like wallpapers, themes,
@@ -194,13 +194,13 @@ in
       default = null;
       example = "/home/alice";
       description = ''
-        Path to a user's home directory from which to copy DankMaterialShell
+        Path to a user's home directory from which to copy Dux Shell
         configuration files.
 
         When set, the following files will be automatically copied to the greeter:
-        - `~/.config/DankMaterialShell/settings.json`
-        - `~/.local/state/DankMaterialShell/session.json`
-        - `~/.cache/DankMaterialShell/dms-colors.json`
+        - `~/.config/dms/settings.json`
+        - `~/.local/state/dms/session.json`
+        - `~/.cache/dms/dms-colors.json`
 
         If your configuration files are in non-standard locations, use the
         {option}`configFiles` option instead.
@@ -212,14 +212,14 @@ in
         type = types.package;
         default = if cfgDms.enable then cfgDms.quickshell.package else pkgs.quickshell;
         defaultText = literalExpression ''
-          if config.programs.dms-shell.enable
-          then config.programs.dms-shell.quickshell.package
+          if config.programs.dux-shell.enable
+          then config.programs.dux-shell.quickshell.package
           else pkgs.quickshell;
         '';
         description = ''
           The Quickshell package to use for the greeter.
 
-          Defaults to the quickshell package from `programs.dms-shell` if it is enabled,
+          Defaults to the quickshell package from `programs.dux-shell` if it is enabled,
           otherwise defaults to `pkgs.quickshell`.
         '';
       };
diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
deleted file mode 100644
index 91e268881f79..000000000000
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  makeWrapper,
-  nix-update-script,
-  coreutils,
-  fprintd,
-  kdePackages,
-  pam,
-  pam_u2f,
-  qt6,
-}:
-
-buildGoModule (
-  finalAttrs:
-  let
-    qmlPkgs = with kdePackages; [
-      kirigami.unwrapped
-      sonnet
-      qtmultimedia
-      qtimageformats
-      kimageformats
-    ];
-
-    qmlImportPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtQmlPrefix}") qmlPkgs);
-    qtPluginPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtPluginPrefix}") qmlPkgs);
-  in
-  {
-    pname = "dms-shell";
-    version = "1.6.3";
-
-    src = fetchFromGitHub {
-      owner = "AvengeMedia";
-      repo = "DankMaterialShell";
-      tag = "v${finalAttrs.version}";
-      fetchSubmodules = true;
-      hash = "sha256-WRgr/uTGEQ6YWwFxOHqHU9+5s2ktAyfzrVd2gdTuShs=";
-    };
-
-    sourceRoot = "${finalAttrs.src.name}/core";
-
-    vendorHash = "sha256-ejDi+TzstUtxtWpcl5yYw4UZuTnZraOsIdJuXPKxJ6s=";
-
-    tags = [ "withshell" ];
-
-    ldflags = [
-      "-s"
-      "-w"
-      "-X main.Version=${finalAttrs.version}"
-    ];
-
-    subPackages = [ "cmd/dms" ];
-
-    nativeBuildInputs = [
-      installShellFiles
-      makeWrapper
-    ];
-
-    preBuild = ''
-      chmod -R u+w ../quickshell
-
-      substituteInPlace ../quickshell/assets/pam/fprint \
-        --replace-fail pam_fprintd.so ${fprintd}/lib/security/pam_fprintd.so \
-        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
-        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
-
-      substituteInPlace ../quickshell/assets/pam/u2f \
-        --replace-fail pam_u2f.so ${pam_u2f}/lib/security/pam_u2f.so \
-        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
-        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
-
-      substituteInPlace ../quickshell/assets/pam/other \
-        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so
-
-      make sync-shell
-    '';
-
-    postInstall = ''
-      install -D ${finalAttrs.src}/assets/dms-open.desktop \
-        $out/share/applications/dms-open.desktop
-      install -D ${finalAttrs.src}/assets/com.danklinux.dms.desktop \
-        $out/share/applications/com.danklinux.dms.desktop
-      install -D ${finalAttrs.src}/assets/com.danklinux.dms.notepad.desktop \
-        $out/share/applications/com.danklinux.dms.notepad.desktop
-      install -D ${finalAttrs.src}/core/assets/danklogo.svg \
-        $out/share/icons/hicolor/scalable/apps/danklogo.svg
-
-      wrapProgram $out/bin/dms \
-        --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
-        --run 'export DMS_ORIG_QT_PLUGIN_PATH="''${QT_PLUGIN_PATH:-}"' \
-        --prefix "NIXPKGS_QT6_QML_IMPORT_PATH" ":" "${qmlImportPath}" \
-        --prefix "QT_PLUGIN_PATH" ":" "${qtPluginPath}"
-
-      install -Dm644 ${finalAttrs.src}/assets/systemd/dms.service \
-        $out/lib/systemd/user/dms.service
-
-      substituteInPlace $out/lib/systemd/user/dms.service \
-        --replace-fail /usr/bin/dms $out/bin/dms \
-        --replace-fail /bin/kill ${coreutils}/bin/kill
-
-      installShellCompletion --cmd dms \
-        --bash <($out/bin/dms completion bash) \
-        --fish <($out/bin/dms completion fish) \
-        --zsh <($out/bin/dms completion zsh)
-    '';
-
-    passthru = {
-      updateScript = nix-update-script { };
-    };
-
-    meta = {
-      description = "DankMaterialShell - Desktop shell for wayland compositors built with Quickshell & GO";
-      homepage = "https://danklinux.com";
-      changelog = "https://github.com/AvengeMedia/DankMaterialShell/releases/tag/v${finalAttrs.version}";
-      license = lib.licenses.mit;
-      teams = [ lib.teams.danklinux ];
-      mainProgram = "dms";
-      platforms = lib.platforms.linux;
-    };
-  }
-)
diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
new file mode 100644
index 000000000000..1a23780c2978
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  nix-update-script,
+  coreutils,
+  fprintd,
+  kdePackages,
+  pam,
+  pam_u2f,
+  qt6,
+}:
+
+buildGo127Module (
+  finalAttrs:
+  let
+    qmlPkgs = with kdePackages; [
+      kirigami.unwrapped
+      sonnet
+      qtmultimedia
+      qtimageformats
+      kimageformats
+    ];
+
+    qmlImportPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtQmlPrefix}") qmlPkgs);
+    qtPluginPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtPluginPrefix}") qmlPkgs);
+  in
+  {
+    pname = "dux-shell";
+    version = "2.0.0";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "duxlabs-dev";
+      repo = "dux-shell";
+      tag = "v${finalAttrs.version}";
+      fetchSubmodules = true;
+      hash = "sha256-TLb0rbQlxBJOFTVzp7PMEZiKytWn4UnJE2Gfpa+wrbk=";
+    };
+
+    sourceRoot = "${finalAttrs.src.name}/core";
+
+    vendorHash = "sha256-fN7v7DuWaqhtD28cTr0FZUIyW7nUqhQoVuatsL2fuo4=";
+
+    tags = [ "withshell" ];
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.Version=${finalAttrs.version}"
+    ];
+
+    subPackages = [ "cmd/dms" ];
+
+    nativeBuildInputs = [
+      installShellFiles
+      makeWrapper
+    ];
+
+    preBuild = ''
+      chmod -R u+w ../quickshell
+
+      substituteInPlace ../quickshell/assets/pam/fprint \
+        --replace-fail pam_fprintd.so ${fprintd}/lib/security/pam_fprintd.so \
+        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
+        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
+
+      substituteInPlace ../quickshell/assets/pam/u2f \
+        --replace-fail pam_u2f.so ${pam_u2f}/lib/security/pam_u2f.so \
+        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
+        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
+
+      substituteInPlace ../quickshell/assets/pam/other \
+        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so
+
+      make sync-shell
+    '';
+
+    postInstall = ''
+      install -D ${finalAttrs.src}/assets/dms-open.desktop \
+        $out/share/applications/dms-open.desktop
+      install -D ${finalAttrs.src}/assets/dev.duxlabs.shell.desktop \
+        $out/share/applications/dev.duxlabs.shell.desktop
+      install -D ${finalAttrs.src}/assets/dev.duxlabs.shell.notepad.desktop \
+        $out/share/applications/dev.duxlabs.shell.notepad.desktop
+      install -D ${finalAttrs.src}/assets/dev.duxlabs.shell.svg \
+        $out/share/icons/hicolor/scalable/apps/dev.duxlabs.shell.svg
+
+      wrapProgram $out/bin/dms \
+        --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
+        --run 'export DMS_ORIG_QT_PLUGIN_PATH="''${QT_PLUGIN_PATH:-}"' \
+        --prefix "NIXPKGS_QT6_QML_IMPORT_PATH" ":" "${qmlImportPath}" \
+        --prefix "QT_PLUGIN_PATH" ":" "${qtPluginPath}"
+
+      install -Dm644 ${finalAttrs.src}/assets/systemd/dms.service \
+        $out/lib/systemd/user/dms.service
+
+      substituteInPlace $out/lib/systemd/user/dms.service \
+        --replace-fail /usr/bin/dms $out/bin/dms \
+        --replace-fail /bin/kill ${coreutils}/bin/kill
+
+      installShellCompletion --cmd dms \
+        --bash <($out/bin/dms completion bash) \
+        --fish <($out/bin/dms completion fish) \
+        --zsh <($out/bin/dms completion zsh)
+    '';
+
+    passthru = {
+      updateScript = nix-update-script { };
+    };
+
+    meta = {
+      description = "Desktop shell for Wayland compositors built with Quickshell and Go";
+      homepage = "https://duxlabs.dev";
+      changelog = "https://github.com/duxlabs-dev/dux-shell/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.mit;
+      teams = [ lib.teams.danklinux ];
+      mainProgram = "dms";
+      platforms = lib.platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fcf98252f1f1..9d4b5f0d06ff 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -731,6 +731,7 @@ mapAliases {
   dleyna-core = throw "'dleyna-core' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-server = throw "'dleyna-server' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
+  dms-shell = warnAlias "'dms-shell' has been renamed to 'dux-shell'" dux-shell; # Added 2026-10-21
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
   dnslink-std-go = throw "'dnslink-std-go' has been removed as it is broken, unmaintained, and upstream archived the project in July 2026"; # Added 2026-09-18
   dnsmon-go = throw "'dnsmon-go' has been removed because upstream archived the project in August 2025."; # Added 2026-09-02
