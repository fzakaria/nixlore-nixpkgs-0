From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dank-greeter: rename to dux-greeter, 1.6.2 -> 2.0.0
Date: Wed, 21 Oct 2026 06:48:42 +0000
Message-ID: <576705.patch.7a59369f0074@nixpkgs.nixlore.dev>
In-Reply-To: <576705@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705/commits/7a59369f0074d4d9ac6193c112876d0643c4b2f2
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 .../services/display-managers/dms-greeter.nix | 375 -----------------
 .../services/display-managers/dux-greeter.nix | 382 ++++++++++++++++++
 pkgs/by-name/dm/dms-greeter/package.nix       |  63 ---
 pkgs/by-name/du/dux-greeter/package.nix       |  64 +++
 pkgs/top-level/aliases.nix                    |   1 +
 7 files changed, 450 insertions(+), 439 deletions(-)
 delete mode 100644 nixos/modules/services/display-managers/dms-greeter.nix
 create mode 100644 nixos/modules/services/display-managers/dux-greeter.nix
 delete mode 100644 pkgs/by-name/dm/dms-greeter/package.nix
 create mode 100644 pkgs/by-name/du/dux-greeter/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ca7927cb769a..486df0b55b87 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -417,6 +417,8 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
+- Use `pkgs.dux-greeter` instead of `pkgs.dms-greeter`. Replace `services.displayManager.dms-greeter` with `services.displayManager.dux-greeter` in your configuration. Version 2.0.0 keeps compatibility aliases for the old names. The command remains `dms-greeter`. The greeter retains its `dms-greeter` system user and `/var/lib/dms-greeter` data directory.
+
 - Use `pkgs.dux-shell` instead of `pkgs.dms-shell`. Replace `programs.dms-shell` with `programs.dux-shell` in your configuration. Dux Shell 2.0.0 replaces DankMaterialShell and keeps compatibility aliases for the old names. The command remains `dms`, and the systemd user service remains `dms.service`. The greeter's `configHome` option reads configuration from `~/.config/dms`, `~/.local/state/dms`, and `~/.cache/dms`.
 
 - The `programs.dux-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default DMS environment and can be excluded with `programs.dux-shell.excludePackages`. Networking and calendar backends are configured separately.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cf9545801167..c8d0422ccb21 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -652,7 +652,7 @@
   ./services/display-managers/airlock.nix
   ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/default.nix
-  ./services/display-managers/dms-greeter.nix
+  ./services/display-managers/dux-greeter.nix
   ./services/display-managers/gdm.nix
   ./services/display-managers/generic.nix
   ./services/display-managers/greetd.nix
diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
deleted file mode 100644
index 5250234c40ba..000000000000
--- a/nixos/modules/services/display-managers/dms-greeter.nix
+++ /dev/null
@@ -1,375 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  inherit (lib)
-    types
-    mkEnableOption
-    mkOption
-    mkIf
-    mkDefault
-    literalExpression
-    getExe
-    makeBinPath
-    optionalString
-    escapeShellArgs
-    ;
-
-  cfg = config.services.displayManager.dms-greeter;
-  cfgDms = config.programs.dux-shell;
-  cfgAutoLogin = config.services.displayManager.autoLogin;
-  sessionData = config.services.displayManager.sessionData;
-
-  # Miracle WM is nested under `programs.wayland.miracle-wm` unlike the rest
-  compositorOption =
-    if cfg.compositor.name == "miracle-wm" then "wayland.miracle-wm" else "${cfg.compositor.name}";
-  cacheDir = "/var/lib/dms-greeter";
-
-  # Not all compositor packages match the name they use and Miracle does not have a package option
-  compositorPkg =
-    if cfg.compositor.name == "miracle-wm" then
-      pkgs.miracle-wm
-    else
-      lib.attrByPath [
-        "programs"
-        cfg.compositor.name
-        "package"
-      ] null config;
-
-  greeterScript = pkgs.writeShellScriptBin "dms-greeter-start" ''
-    export PATH=$PATH:${
-      makeBinPath [
-        cfg.quickshell.package
-        compositorPkg
-        pkgs.glib # provides gdbus, used by the fprintd hardware probe and portal reads
-      ]
-    }
-    ${
-      escapeShellArgs (
-        [
-          "${cfg.package}/bin/dms-greeter"
-          "--cache-dir"
-          cacheDir
-          "--command"
-          cfg.compositor.name
-        ]
-        ++ lib.optionals (cfg.compositor.customConfig != "") [
-          "-C"
-          "${pkgs.writeText "dmsgreeter-compositor-config" cfg.compositor.customConfig}"
-        ]
-      )
-    } ${optionalString cfg.logs.save "> ${cfg.logs.path} 2>&1"}
-  '';
-
-  autoLoginCommand =
-    pkgs.runCommand "dms-greeter-autologin-command"
-      {
-        nativeBuildInputs = [
-          pkgs.gnugrep
-          pkgs.coreutils
-        ];
-      }
-      ''
-        set -euo pipefail
-
-        session="${sessionData.autologinSession}"
-        desktops="${sessionData.desktops}"
-
-        for sessionFile in \
-          "$desktops/share/wayland-sessions/$session.desktop" \
-          "$desktops/share/xsessions/$session.desktop"
-        do
-          if [ -f "$sessionFile" ]; then
-            command="$(grep -m1 '^Exec=' "$sessionFile" | cut -d= -f2- || true)"
-
-            if [ -n "$command" ]; then
-              printf '%s\n' "$command" > "$out"
-              exit 0
-            fi
-          fi
-        done
-
-        echo "dms-greeter autologin: could not resolve Exec for session '$session'" >&2
-        exit 1
-      '';
-
-  jq = getExe pkgs.jq;
-
-  configFilesFromHome =
-    if cfg.configHome != null then
-      [
-        "${cfg.configHome}/.config/dms/settings.json"
-        "${cfg.configHome}/.local/state/dms/session.json"
-        "${cfg.configHome}/.cache/dms/dms-colors.json"
-      ]
-    else
-      [ ];
-in
-{
-  options.services.displayManager.dms-greeter = {
-    enable = mkEnableOption "DankMaterialShell greeter";
-
-    package = lib.mkPackageOption pkgs "dms-greeter" { };
-
-    compositor = {
-      name = mkOption {
-        type = types.enum [
-          "niri"
-          "hyprland"
-          "sway"
-          "mangowc"
-          "miracle-wm"
-          "labwc"
-        ];
-        example = "niri";
-        description = ''
-          The Wayland compositor to run the greeter in.
-
-          The specified compositor must be enabled via its corresponding
-          `programs.<compositor>.enable` option.
-
-          Supported compositors:
-          - niri: A scrollable-tiling Wayland compositor
-          - hyprland: A dynamic tiling Wayland compositor
-          - sway: An i3-compatible Wayland compositor
-          - mango: A dwm-inspired Wayland compositor with modern config options and multiple layouts
-          - miracle-wm: A keyboard-driven Wayland compositor with smooth animations and extensibility
-          - labwc: Lightweight stacking Wayland compositor inspired by Openbox
-        '';
-      };
-
-      customConfig = mkOption {
-        type = types.lines;
-        default = "";
-        example = ''
-          # Niri example
-          input {
-              keyboard {
-                  xkb {
-                      layout "us"
-                  }
-              }
-          }
-        '';
-        description = ''
-          Custom compositor configuration to use for the greeter session.
-
-          This configuration is written to a file and passed to the compositor
-          when launching the greeter. The format and available options depend
-          on the selected compositor.
-
-          Leave empty to use the system's default compositor configuration.
-        '';
-      };
-    };
-
-    configFiles = mkOption {
-      type = types.listOf types.path;
-      default = [ ];
-      example = literalExpression ''
-        [
-          "/home/user/.config/dms/settings.json"
-          "/home/user/.local/state/dms/session.json"
-        ]
-      '';
-      description = ''
-        List of Dux Shell configuration files to copy into the greeter
-        data directory at `/var/lib/dms-greeter`.
-
-        This is useful for preserving user preferences like wallpapers, themes,
-        and other settings in the greeter screen.
-
-        ::: {.tip}
-        Use {option}`configHome` instead if your configuration files are in
-        standard XDG locations.
-        :::
-      '';
-    };
-
-    configHome = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      example = "/home/alice";
-      description = ''
-        Path to a user's home directory from which to copy Dux Shell
-        configuration files.
-
-        When set, the following files will be automatically copied to the greeter:
-        - `~/.config/dms/settings.json`
-        - `~/.local/state/dms/session.json`
-        - `~/.cache/dms/dms-colors.json`
-
-        If your configuration files are in non-standard locations, use the
-        {option}`configFiles` option instead.
-      '';
-    };
-
-    quickshell = {
-      package = mkOption {
-        type = types.package;
-        default = if cfgDms.enable then cfgDms.quickshell.package else pkgs.quickshell;
-        defaultText = literalExpression ''
-          if config.programs.dux-shell.enable
-          then config.programs.dux-shell.quickshell.package
-          else pkgs.quickshell;
-        '';
-        description = ''
-          The Quickshell package to use for the greeter.
-
-          Defaults to the quickshell package from `programs.dux-shell` if it is enabled,
-          otherwise defaults to `pkgs.quickshell`.
-        '';
-      };
-    };
-
-    logs = {
-      save = mkEnableOption "saving logs from the DMS greeter to a file";
-
-      path = mkOption {
-        type = types.path;
-        default = "/tmp/dms-greeter.log";
-        example = "/var/log/dms-greeter.log";
-        description = ''
-          File path where DMS greeter logs will be saved.
-
-          This is useful for debugging greeter issues. Logs will include
-          output from both the greeter and the compositor.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion =
-          # Assemble the full attribute structure because miracle-wm is not nested in the same location as the others
-          lib.attrByPath (
-            [ "programs" ] ++ lib.splitString "." compositorOption ++ [ "enable" ]
-          ) false config;
-        message = ''
-          DankMaterialShell greeter: The compositor "${cfg.compositor.name}" is not enabled.
-
-          Please enable the compositor via:
-            programs.${compositorOption}.enable = true;
-        '';
-      }
-      {
-        assertion = cfgAutoLogin.enable -> sessionData.autologinSession != null;
-        message = ''
-          dms-greeter auto-login requires services.displayManager.defaultSession to be set,
-          or at least one session in services.displayManager.sessionPackages.
-        '';
-      }
-    ];
-
-    services.greetd = {
-      enable = mkDefault true;
-      settings = {
-        default_session = {
-          user = "dms-greeter";
-          command = getExe greeterScript;
-        };
-        initial_session = mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
-          inherit (cfgAutoLogin) user;
-          command = ''${getExe pkgs.bash} -lc "${config.systemd.package}/bin/systemd-cat $(<${autoLoginCommand})"'';
-        };
-      };
-    };
-
-    environment.systemPackages = [ cfg.package ];
-
-    fonts.packages = with pkgs; [
-      fira-code
-      inter
-      material-symbols
-    ];
-
-    systemd.tmpfiles.settings."10-dms-greeter".${cacheDir}.d = {
-      user = "dms-greeter";
-      group = "dms-greeter";
-      mode = "0750";
-    };
-
-    systemd.services.greetd.preStart =
-      let
-        allConfigFiles = cfg.configFiles ++ configFilesFromHome;
-      in
-      ''
-        cd ${cacheDir}
-        ${lib.concatStringsSep "\n" (
-          lib.map (f: ''
-            if [ -f "${f}" ]; then
-                cp "${f}" .
-            fi
-          '') allConfigFiles
-        )}
-
-        if [ -f session.json ]; then
-            copy_wallpaper() {
-                local path=$(${jq} -r ".$1 // empty" session.json)
-                if [ -f "$path" ]; then
-                    cp "$path" "$2"
-                    ${jq} ".$1 = \"${cacheDir}/$2\"" session.json > session.tmp
-                    mv session.tmp session.json
-                fi
-            }
-
-            copy_monitor_wallpapers() {
-                ${jq} -r ".$1 // {} | to_entries[] | .key + \":\" + .value" session.json 2>/dev/null | while IFS=: read monitor path; do
-                    local dest="$2-$(echo "$monitor" | tr -c '[:alnum:]' '-')"
-                    if [ -f "$path" ]; then
-                        cp "$path" "$dest"
-                        ${jq} --arg m "$monitor" --arg p "${cacheDir}/$dest" ".$1[\$m] = \$p" session.json > session.tmp
-                        mv session.tmp session.json
-                    fi
-                done
-            }
-
-            copy_wallpaper "wallpaperPath" "wallpaper"
-            copy_wallpaper "wallpaperPathLight" "wallpaper-light"
-            copy_wallpaper "wallpaperPathDark" "wallpaper-dark"
-            copy_monitor_wallpapers "monitorWallpapers" "wallpaper-monitor"
-            copy_monitor_wallpapers "monitorWallpapersLight" "wallpaper-monitor-light"
-            copy_monitor_wallpapers "monitorWallpapersDark" "wallpaper-monitor-dark"
-        fi
-
-        if [ -f settings.json ]; then
-            theme_file="$(${jq} -r '.customThemeFile // empty' settings.json)"
-            if [ -f "$theme_file" ] && [ -r "$theme_file" ]; then
-                cp "$theme_file" custom-theme.json
-                mv settings.json settings.orig.json
-                ${jq} '.customThemeFile = "${cacheDir}/custom-theme.json"' settings.orig.json > settings.json
-            fi
-        fi
-
-        mv dms-colors.json colors.json || :
-        chown dms-greeter:dms-greeter * || :
-      '';
-
-    services.displayManager.dms-greeter.configFiles = lib.mkIf (
-      cfg.configHome != null
-    ) configFilesFromHome;
-
-    users.groups.dms-greeter = { };
-    users.users.dms-greeter = {
-      description = "DankMaterialShell greeter user";
-      isSystemUser = true;
-      home = cacheDir;
-      homeMode = "0750";
-      createHome = true;
-      group = "dms-greeter";
-      extraGroups = [ "video" ];
-    };
-
-    security.pam.services.dms-greeter = { };
-
-    hardware.graphics.enable = mkDefault true;
-    services.libinput.enable = mkDefault true;
-  };
-
-  meta.teams = [ lib.teams.danklinux ];
-}
diff --git a/nixos/modules/services/display-managers/dux-greeter.nix b/nixos/modules/services/display-managers/dux-greeter.nix
new file mode 100644
index 000000000000..c72aa36bf713
--- /dev/null
+++ b/nixos/modules/services/display-managers/dux-greeter.nix
@@ -0,0 +1,382 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    types
+    mkEnableOption
+    mkOption
+    mkIf
+    mkDefault
+    literalExpression
+    getExe
+    makeBinPath
+    optionalString
+    escapeShellArgs
+    ;
+
+  cfg = config.services.displayManager.dux-greeter;
+  cfgDms = config.programs.dux-shell;
+  cfgAutoLogin = config.services.displayManager.autoLogin;
+  sessionData = config.services.displayManager.sessionData;
+
+  # Miracle WM is nested under `programs.wayland.miracle-wm` unlike the rest
+  compositorOption =
+    if cfg.compositor.name == "miracle-wm" then "wayland.miracle-wm" else "${cfg.compositor.name}";
+  cacheDir = "/var/lib/dms-greeter";
+
+  # Not all compositor packages match the name they use and Miracle does not have a package option
+  compositorPkg =
+    if cfg.compositor.name == "miracle-wm" then
+      pkgs.miracle-wm
+    else
+      lib.attrByPath [
+        "programs"
+        cfg.compositor.name
+        "package"
+      ] null config;
+
+  greeterScript = pkgs.writeShellScriptBin "dms-greeter-start" ''
+    export PATH=$PATH:${
+      makeBinPath [
+        cfg.quickshell.package
+        compositorPkg
+        pkgs.glib # provides gdbus, used by the fprintd hardware probe and portal reads
+      ]
+    }
+    ${
+      escapeShellArgs (
+        [
+          "${cfg.package}/bin/dms-greeter"
+          "--cache-dir"
+          cacheDir
+          "--command"
+          cfg.compositor.name
+        ]
+        ++ lib.optionals (cfg.compositor.customConfig != "") [
+          "-C"
+          "${pkgs.writeText "dmsgreeter-compositor-config" cfg.compositor.customConfig}"
+        ]
+      )
+    } ${optionalString cfg.logs.save "> ${cfg.logs.path} 2>&1"}
+  '';
+
+  autoLoginCommand =
+    pkgs.runCommand "dms-greeter-autologin-command"
+      {
+        nativeBuildInputs = [
+          pkgs.gnugrep
+          pkgs.coreutils
+        ];
+      }
+      ''
+        set -euo pipefail
+
+        session="${sessionData.autologinSession}"
+        desktops="${sessionData.desktops}"
+
+        for sessionFile in \
+          "$desktops/share/wayland-sessions/$session.desktop" \
+          "$desktops/share/xsessions/$session.desktop"
+        do
+          if [ -f "$sessionFile" ]; then
+            command="$(grep -m1 '^Exec=' "$sessionFile" | cut -d= -f2- || true)"
+
+            if [ -n "$command" ]; then
+              printf '%s\n' "$command" > "$out"
+              exit 0
+            fi
+          fi
+        done
+
+        echo "dms-greeter autologin: could not resolve Exec for session '$session'" >&2
+        exit 1
+      '';
+
+  jq = getExe pkgs.jq;
+
+  configFilesFromHome =
+    if cfg.configHome != null then
+      [
+        "${cfg.configHome}/.config/dms/settings.json"
+        "${cfg.configHome}/.local/state/dms/session.json"
+        "${cfg.configHome}/.cache/dms/dms-colors.json"
+      ]
+    else
+      [ ];
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "displayManager" "dms-greeter" ]
+      [ "services" "displayManager" "dux-greeter" ]
+    )
+  ];
+
+  options.services.displayManager.dux-greeter = {
+    enable = mkEnableOption "Dux Shell greeter";
+
+    package = lib.mkPackageOption pkgs "dux-greeter" { };
+
+    compositor = {
+      name = mkOption {
+        type = types.enum [
+          "niri"
+          "hyprland"
+          "sway"
+          "mangowc"
+          "miracle-wm"
+          "labwc"
+        ];
+        example = "niri";
+        description = ''
+          The Wayland compositor to run the greeter in.
+
+          The specified compositor must be enabled via its corresponding
+          `programs.<compositor>.enable` option.
+
+          Supported compositors:
+          - niri: A scrollable-tiling Wayland compositor
+          - hyprland: A dynamic tiling Wayland compositor
+          - sway: An i3-compatible Wayland compositor
+          - mango: A dwm-inspired Wayland compositor with modern config options and multiple layouts
+          - miracle-wm: A keyboard-driven Wayland compositor with smooth animations and extensibility
+          - labwc: Lightweight stacking Wayland compositor inspired by Openbox
+        '';
+      };
+
+      customConfig = mkOption {
+        type = types.lines;
+        default = "";
+        example = ''
+          # Niri example
+          input {
+              keyboard {
+                  xkb {
+                      layout "us"
+                  }
+              }
+          }
+        '';
+        description = ''
+          Custom compositor configuration to use for the greeter session.
+
+          This configuration is written to a file and passed to the compositor
+          when launching the greeter. The format and available options depend
+          on the selected compositor.
+
+          Leave empty to use the system's default compositor configuration.
+        '';
+      };
+    };
+
+    configFiles = mkOption {
+      type = types.listOf types.path;
+      default = [ ];
+      example = literalExpression ''
+        [
+          "/home/user/.config/dms/settings.json"
+          "/home/user/.local/state/dms/session.json"
+        ]
+      '';
+      description = ''
+        List of Dux Shell configuration files to copy into the greeter
+        data directory at `/var/lib/dms-greeter`.
+
+        This is useful for preserving user preferences like wallpapers, themes,
+        and other settings in the greeter screen.
+
+        ::: {.tip}
+        Use {option}`configHome` instead if your configuration files are in
+        standard XDG locations.
+        :::
+      '';
+    };
+
+    configHome = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "/home/alice";
+      description = ''
+        Path to a user's home directory from which to copy Dux Shell
+        configuration files.
+
+        When set, the following files will be automatically copied to the greeter:
+        - `~/.config/dms/settings.json`
+        - `~/.local/state/dms/session.json`
+        - `~/.cache/dms/dms-colors.json`
+
+        If your configuration files are in non-standard locations, use the
+        {option}`configFiles` option instead.
+      '';
+    };
+
+    quickshell = {
+      package = mkOption {
+        type = types.package;
+        default = if cfgDms.enable then cfgDms.quickshell.package else pkgs.quickshell;
+        defaultText = literalExpression ''
+          if config.programs.dux-shell.enable
+          then config.programs.dux-shell.quickshell.package
+          else pkgs.quickshell;
+        '';
+        description = ''
+          The Quickshell package to use for the greeter.
+
+          Defaults to the quickshell package from `programs.dux-shell` if it is enabled,
+          otherwise defaults to `pkgs.quickshell`.
+        '';
+      };
+    };
+
+    logs = {
+      save = mkEnableOption "saving logs from the DMS greeter to a file";
+
+      path = mkOption {
+        type = types.path;
+        default = "/tmp/dms-greeter.log";
+        example = "/var/log/dms-greeter.log";
+        description = ''
+          File path where DMS greeter logs will be saved.
+
+          This is useful for debugging greeter issues. Logs will include
+          output from both the greeter and the compositor.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          # Assemble the full attribute structure because miracle-wm is not nested in the same location as the others
+          lib.attrByPath (
+            [ "programs" ] ++ lib.splitString "." compositorOption ++ [ "enable" ]
+          ) false config;
+        message = ''
+          Dux Shell greeter: The compositor "${cfg.compositor.name}" is not enabled.
+
+          Please enable the compositor via:
+            programs.${compositorOption}.enable = true;
+        '';
+      }
+      {
+        assertion = cfgAutoLogin.enable -> sessionData.autologinSession != null;
+        message = ''
+          dms-greeter auto-login requires services.displayManager.defaultSession to be set,
+          or at least one session in services.displayManager.sessionPackages.
+        '';
+      }
+    ];
+
+    services.greetd = {
+      enable = mkDefault true;
+      settings = {
+        default_session = {
+          user = "dms-greeter";
+          command = getExe greeterScript;
+        };
+        initial_session = mkIf (cfgAutoLogin.enable && (cfgAutoLogin.user != null)) {
+          inherit (cfgAutoLogin) user;
+          command = ''${getExe pkgs.bash} -lc "${config.systemd.package}/bin/systemd-cat $(<${autoLoginCommand})"'';
+        };
+      };
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    fonts.packages = with pkgs; [
+      fira-code
+      inter
+      material-symbols
+    ];
+
+    systemd.tmpfiles.settings."10-dms-greeter".${cacheDir}.d = {
+      user = "dms-greeter";
+      group = "dms-greeter";
+      mode = "0750";
+    };
+
+    systemd.services.greetd.preStart =
+      let
+        allConfigFiles = cfg.configFiles ++ configFilesFromHome;
+      in
+      ''
+        cd ${cacheDir}
+        ${lib.concatStringsSep "\n" (
+          lib.map (f: ''
+            if [ -f "${f}" ]; then
+                cp "${f}" .
+            fi
+          '') allConfigFiles
+        )}
+
+        if [ -f session.json ]; then
+            copy_wallpaper() {
+                local path=$(${jq} -r ".$1 // empty" session.json)
+                if [ -f "$path" ]; then
+                    cp "$path" "$2"
+                    ${jq} ".$1 = \"${cacheDir}/$2\"" session.json > session.tmp
+                    mv session.tmp session.json
+                fi
+            }
+
+            copy_monitor_wallpapers() {
+                ${jq} -r ".$1 // {} | to_entries[] | .key + \":\" + .value" session.json 2>/dev/null | while IFS=: read monitor path; do
+                    local dest="$2-$(echo "$monitor" | tr -c '[:alnum:]' '-')"
+                    if [ -f "$path" ]; then
+                        cp "$path" "$dest"
+                        ${jq} --arg m "$monitor" --arg p "${cacheDir}/$dest" ".$1[\$m] = \$p" session.json > session.tmp
+                        mv session.tmp session.json
+                    fi
+                done
+            }
+
+            copy_wallpaper "wallpaperPath" "wallpaper"
+            copy_wallpaper "wallpaperPathLight" "wallpaper-light"
+            copy_wallpaper "wallpaperPathDark" "wallpaper-dark"
+            copy_monitor_wallpapers "monitorWallpapers" "wallpaper-monitor"
+            copy_monitor_wallpapers "monitorWallpapersLight" "wallpaper-monitor-light"
+            copy_monitor_wallpapers "monitorWallpapersDark" "wallpaper-monitor-dark"
+        fi
+
+        if [ -f settings.json ]; then
+            theme_file="$(${jq} -r '.customThemeFile // empty' settings.json)"
+            if [ -f "$theme_file" ] && [ -r "$theme_file" ]; then
+                cp "$theme_file" custom-theme.json
+                mv settings.json settings.orig.json
+                ${jq} '.customThemeFile = "${cacheDir}/custom-theme.json"' settings.orig.json > settings.json
+            fi
+        fi
+
+        mv dms-colors.json colors.json || :
+        chown dms-greeter:dms-greeter * || :
+      '';
+
+    services.displayManager.dux-greeter.configFiles = lib.mkIf (
+      cfg.configHome != null
+    ) configFilesFromHome;
+
+    users.groups.dms-greeter = { };
+    users.users.dms-greeter = {
+      description = "Dux Shell greeter user";
+      isSystemUser = true;
+      home = cacheDir;
+      homeMode = "0750";
+      createHome = true;
+      group = "dms-greeter";
+      extraGroups = [ "video" ];
+    };
+
+    security.pam.services.dms-greeter = { };
+
+    hardware.graphics.enable = mkDefault true;
+    services.libinput.enable = mkDefault true;
+  };
+
+  meta.teams = [ lib.teams.danklinux ];
+}
diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
deleted file mode 100644
index 3e51e2a995a4..000000000000
--- a/pkgs/by-name/dm/dms-greeter/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nix-update-script,
-}:
-buildGoModule (finalAttrs: {
-  pname = "dms-greeter";
-  version = "1.6.2";
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "AvengeMedia";
-    repo = "dank-greeter";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kON8+yjGeCwjvULWNoaHlPmC5OglqL+IejtVlzsvqv4=";
-    fetchSubmodules = true;
-  };
-
-  vendorHash = "sha256-Ort6y6BTKfuMRjDpTjY5tnCE5VAS4CItwo1U5dAvHpw=";
-
-  modRoot = "core";
-  subPackages = [ "cmd/dms-greeter" ];
-
-  tags = [ "withshell" ];
-
-  # Bakes the quickshell UI into the binary
-  preBuild = ''
-    make sync-shell
-  '';
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${finalAttrs.version}"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
-    installShellCompletion --cmd dms-greeter \
-      --bash <($out/bin/dms-greeter completion bash) \
-      --fish <($out/bin/dms-greeter completion fish) \
-      --zsh <($out/bin/dms-greeter completion zsh)
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Greetd-based greeter for the Dank Material Linux suite";
-    homepage = "https://github.com/AvengeMedia/dank-greeter";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ johnrtitor ];
-    teams = [ lib.teams.danklinux ];
-    mainProgram = "dms-greeter";
-  };
-})
diff --git a/pkgs/by-name/du/dux-greeter/package.nix b/pkgs/by-name/du/dux-greeter/package.nix
new file mode 100644
index 000000000000..d6e08c974d94
--- /dev/null
+++ b/pkgs/by-name/du/dux-greeter/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+buildGo127Module (finalAttrs: {
+  pname = "dux-greeter";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-greeter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iUEGxdMLPMrS9sHP0LEWRc5DzyUGZquP+Ds0Eyc1Ibc=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-gtzhwzCoIwIeRFO4k6EKSThkLrzG0LECkQVuMVQNn88=";
+
+  modRoot = "core";
+  subPackages = [ "cmd/dms-greeter" ];
+
+  tags = [ "withshell" ];
+
+  # Bakes the quickshell UI into the binary
+  preBuild = ''
+    make sync-shell
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd dms-greeter \
+      --bash <($out/bin/dms-greeter completion bash) \
+      --fish <($out/bin/dms-greeter completion fish) \
+      --zsh <($out/bin/dms-greeter completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Greetd-based greeter for the Dux desktop";
+    homepage = "https://github.com/duxlabs-dev/dux-greeter";
+    changelog = "https://github.com/duxlabs-dev/dux-greeter/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnrtitor ];
+    teams = [ lib.teams.danklinux ];
+    mainProgram = "dms-greeter";
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9d4b5f0d06ff..65d2acccc8b0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -731,6 +731,7 @@ mapAliases {
   dleyna-core = throw "'dleyna-core' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-server = throw "'dleyna-server' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
+  dms-greeter = warnAlias "'dms-greeter' has been renamed to 'dux-greeter'" dux-greeter; # Added 2026-10-21
   dms-shell = warnAlias "'dms-shell' has been renamed to 'dux-shell'" dux-shell; # Added 2026-10-21
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
   dnslink-std-go = throw "'dnslink-std-go' has been removed as it is broken, unmaintained, and upstream archived the project in July 2026"; # Added 2026-09-18
