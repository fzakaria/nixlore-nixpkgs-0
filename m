From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/regreet: move to services.displayManager
Date: Sat, 25 Jul 2026 05:18:55 +0000
Message-ID: <545504.patch.510442ed2411@nixpkgs.nixlore.dev>
In-Reply-To: <545504@nixpkgs.nixlore.dev>
References: <545504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545504/commits/510442ed2411bf91e05e3fb3b7b9f78a4f5f32be
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2305.section.md   |   2 +-
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/programs/regreet.nix            | 202 -----------------
 .../services/display-managers/regreet.nix     | 206 ++++++++++++++++++
 5 files changed, 210 insertions(+), 204 deletions(-)
 delete mode 100644 nixos/modules/programs/regreet.nix
 create mode 100644 nixos/modules/services/display-managers/regreet.nix

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index ba9a0c4d0ead..0a7b223f59a3 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -139,7 +139,7 @@ In addition to numerous new and updated packages, this release has the following
 
 - [readarr](https://github.com/Readarr/Readarr), book manager and automation (Sonarr for ebooks). Available as [services.readarr](options.html#opt-services.readarr.enable).
 
-- [ReGreet](https://github.com/rharish101/ReGreet), a clean and customizable greeter for greetd. Available as [programs.regreet](#opt-programs.regreet.enable).
+- [ReGreet](https://github.com/rharish101/ReGreet), a clean and customizable greeter for greetd. Available as `programs.regreet.enable`.
 
 - [rshim](https://github.com/Mellanox/rshim-user-space), the user-space rshim driver for the BlueField SoC. Available as [services.rshim](options.html#opt-services.rshim.enable).
 
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 2b7750602776..b9449d5b0a0a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -117,6 +117,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `programs.regreet` has been renamed to `services.displayManager.regreet`.
+
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de6172266d5e..be82faea81b8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -307,7 +307,6 @@
   ./programs/qgroundcontrol.nix
   ./programs/qt5ct.nix
   ./programs/quark-goldleaf.nix
-  ./programs/regreet.nix
   ./programs/rog-control-center.nix
   ./programs/rush.nix
   ./programs/rust-motd.nix
@@ -634,6 +633,7 @@
   ./services/display-managers/lemurs.nix
   ./services/display-managers/ly.nix
   ./services/display-managers/plasma-login-manager.nix
+  ./services/display-managers/regreet.nix
   ./services/display-managers/sddm.nix
   ./services/editors/emacs.nix
   ./services/editors/haste.nix
diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
deleted file mode 100644
index bd5e2821f6a5..000000000000
--- a/nixos/modules/programs/regreet.nix
+++ /dev/null
@@ -1,202 +0,0 @@
-{
-  lib,
-  pkgs,
-  config,
-  ...
-}:
-let
-  cfg = config.programs.regreet;
-  settingsFormat = pkgs.formats.toml { };
-  user = config.services.greetd.settings.default_session.user;
-in
-{
-  options.programs.regreet = {
-    enable = lib.mkEnableOption null // {
-      description = ''
-        Enable ReGreet, a clean and customizable greeter for greetd.
-
-        By default enables {option}`services.greetd` and configures a
-        {command}`default_session` to launch ReGreet using the
-        {command}`cage` compositor.
-
-        See the
-        [ReGreet Readme](https://github.com/rharish101/ReGreet#set-as-default-session)
-        for other examples.
-      '';
-    };
-
-    package = lib.mkPackageOption pkgs "regreet" { };
-
-    settings = lib.mkOption {
-      type = settingsFormat.type;
-      default = { };
-      description = ''
-        ReGreet configuration file. Refer
-        <https://github.com/rharish101/ReGreet/blob/main/regreet.sample.toml>
-        for options.
-      '';
-    };
-
-    cageArgs = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [
-        "-s"
-        "-d"
-      ];
-      example = lib.literalExpression ''
-        [ "-s" "-d" "-m" "last" ]
-      '';
-      description = ''
-        Arguments to be passed to [cage](https://github.com/cage-kiosk/cage)
-        when using it as the default compositor.
-      '';
-    };
-
-    extraCss = lib.mkOption {
-      type = lib.types.either lib.types.path lib.types.lines;
-      default = "";
-      description = ''
-        Extra CSS rules to apply on top of the GTK theme. Refer to
-        [GTK CSS Properties](https://docs.gtk.org/gtk4/css-properties.html) for
-        modifiable properties.
-      '';
-    };
-
-    theme = {
-      package = lib.mkPackageOption pkgs "gnome-themes-extra" { } // {
-        description = ''
-          The package that provides the theme given in the name option.
-        '';
-      };
-
-      name = lib.mkOption {
-        type = lib.types.str;
-        default = "Adwaita";
-        description = ''
-          Name of the theme to use for regreet.
-        '';
-      };
-    };
-
-    iconTheme = {
-      package = lib.mkPackageOption pkgs "adwaita-icon-theme" { } // {
-        description = ''
-          The package that provides the icon theme given in the name option.
-        '';
-      };
-
-      name = lib.mkOption {
-        type = lib.types.str;
-        default = "Adwaita";
-        description = ''
-          Name of the icon theme to use for regreet.
-        '';
-      };
-    };
-
-    font = {
-      package = lib.mkPackageOption pkgs "cantarell-fonts" { } // {
-        description = ''
-          The package that provides the font given in the name option.
-        '';
-      };
-
-      name = lib.mkOption {
-        type = lib.types.str;
-        default = "Cantarell";
-        description = ''
-          Name of the font to use for regreet.
-        '';
-      };
-
-      size = lib.mkOption {
-        type = lib.types.ints.positive;
-        default = 16;
-        description = ''
-          Size of the font to use for regreet.
-        '';
-      };
-    };
-
-    cursorTheme = {
-      package = lib.mkPackageOption pkgs "adwaita-icon-theme" { } // {
-        description = ''
-          The package that provides the cursor theme given in the name option.
-        '';
-      };
-
-      name = lib.mkOption {
-        type = lib.types.str;
-        default = "Adwaita";
-        description = ''
-          Name of the cursor theme to use for regreet.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [
-      cfg.theme.package
-      cfg.iconTheme.package
-      cfg.cursorTheme.package
-    ];
-
-    fonts.packages = [ cfg.font.package ];
-
-    programs.regreet.settings.GTK = {
-      cursor_theme_name = cfg.cursorTheme.name;
-      font_name = "${cfg.font.name} ${toString cfg.font.size}";
-      icon_theme_name = cfg.iconTheme.name;
-      theme_name = cfg.theme.name;
-    };
-
-    # Needed to fetch accounts
-    services.accounts-daemon.enable = true;
-
-    services.greetd = {
-      enable = lib.mkDefault true;
-      settings.default_session.command = lib.mkDefault "${pkgs.dbus}/bin/dbus-run-session ${lib.getExe pkgs.cage} ${lib.escapeShellArgs cfg.cageArgs} -- ${lib.getExe cfg.package}";
-    };
-
-    environment.etc = {
-      "greetd/regreet.css" =
-        if lib.isPath cfg.extraCss || lib.isStorePath cfg.extraCss then
-          { source = cfg.extraCss; }
-        else
-          { text = cfg.extraCss; };
-
-      "greetd/regreet.toml".source =
-        if lib.isPath cfg.settings then
-          cfg.settings
-        else
-          settingsFormat.generate "regreet.toml" cfg.settings;
-    };
-
-    systemd.tmpfiles.settings."10-regreet" =
-      let
-        defaultConfig = {
-          inherit user;
-          group =
-            if config.users.users.${user}.group != "" then config.users.users.${user}.group else "greeter";
-          mode = "0755";
-        };
-        dataDir =
-          if lib.versionAtLeast (cfg.package.version) "0.2.0" then
-            { "/var/lib/regreet".d = defaultConfig; }
-          else
-            { "/var/cache/regreet".d = defaultConfig; };
-      in
-      {
-        "/var/log/regreet".d = defaultConfig;
-      }
-      // dataDir;
-
-    assertions = [
-      {
-        assertion = (config.users.users.${user} or { }) != { };
-        message = "regreet: user ${user} does not exist. Please create it before referencing it.";
-      }
-    ];
-  };
-}
diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
new file mode 100644
index 000000000000..6ad452badbc6
--- /dev/null
+++ b/nixos/modules/services/display-managers/regreet.nix
@@ -0,0 +1,206 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.displayManager.regreet;
+  settingsFormat = pkgs.formats.toml { };
+  user = config.services.greetd.settings.default_session.user;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "regreet" ] [ "services" "displayManager" "regreet" ])
+  ];
+
+  options.services.displayManager.regreet = {
+    enable = lib.mkEnableOption null // {
+      description = ''
+        Enable ReGreet, a clean and customizable greeter for greetd.
+
+        By default enables {option}`services.greetd` and configures a
+        {command}`default_session` to launch ReGreet using the
+        {command}`cage` compositor.
+
+        See the
+        [ReGreet Readme](https://github.com/rharish101/ReGreet#set-as-default-session)
+        for other examples.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "regreet" { };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+      description = ''
+        ReGreet configuration file. Refer
+        <https://github.com/rharish101/ReGreet/blob/main/regreet.sample.toml>
+        for options.
+      '';
+    };
+
+    cageArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [
+        "-s"
+        "-d"
+      ];
+      example = lib.literalExpression ''
+        [ "-s" "-d" "-m" "last" ]
+      '';
+      description = ''
+        Arguments to be passed to [cage](https://github.com/cage-kiosk/cage)
+        when using it as the default compositor.
+      '';
+    };
+
+    extraCss = lib.mkOption {
+      type = lib.types.either lib.types.path lib.types.lines;
+      default = "";
+      description = ''
+        Extra CSS rules to apply on top of the GTK theme. Refer to
+        [GTK CSS Properties](https://docs.gtk.org/gtk4/css-properties.html) for
+        modifiable properties.
+      '';
+    };
+
+    theme = {
+      package = lib.mkPackageOption pkgs "gnome-themes-extra" { } // {
+        description = ''
+          The package that provides the theme given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Adwaita";
+        description = ''
+          Name of the theme to use for regreet.
+        '';
+      };
+    };
+
+    iconTheme = {
+      package = lib.mkPackageOption pkgs "adwaita-icon-theme" { } // {
+        description = ''
+          The package that provides the icon theme given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Adwaita";
+        description = ''
+          Name of the icon theme to use for regreet.
+        '';
+      };
+    };
+
+    font = {
+      package = lib.mkPackageOption pkgs "cantarell-fonts" { } // {
+        description = ''
+          The package that provides the font given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Cantarell";
+        description = ''
+          Name of the font to use for regreet.
+        '';
+      };
+
+      size = lib.mkOption {
+        type = lib.types.ints.positive;
+        default = 16;
+        description = ''
+          Size of the font to use for regreet.
+        '';
+      };
+    };
+
+    cursorTheme = {
+      package = lib.mkPackageOption pkgs "adwaita-icon-theme" { } // {
+        description = ''
+          The package that provides the cursor theme given in the name option.
+        '';
+      };
+
+      name = lib.mkOption {
+        type = lib.types.str;
+        default = "Adwaita";
+        description = ''
+          Name of the cursor theme to use for regreet.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      cfg.theme.package
+      cfg.iconTheme.package
+      cfg.cursorTheme.package
+    ];
+
+    fonts.packages = [ cfg.font.package ];
+
+    services.displayManager.regreet.settings.GTK = {
+      cursor_theme_name = cfg.cursorTheme.name;
+      font_name = "${cfg.font.name} ${toString cfg.font.size}";
+      icon_theme_name = cfg.iconTheme.name;
+      theme_name = cfg.theme.name;
+    };
+
+    # Needed to fetch accounts
+    services.accounts-daemon.enable = true;
+
+    services.greetd = {
+      enable = lib.mkDefault true;
+      settings.default_session.command = lib.mkDefault "${pkgs.dbus}/bin/dbus-run-session ${lib.getExe pkgs.cage} ${lib.escapeShellArgs cfg.cageArgs} -- ${lib.getExe cfg.package}";
+    };
+
+    environment.etc = {
+      "greetd/regreet.css" =
+        if lib.isPath cfg.extraCss || lib.isStorePath cfg.extraCss then
+          { source = cfg.extraCss; }
+        else
+          { text = cfg.extraCss; };
+
+      "greetd/regreet.toml".source =
+        if lib.isPath cfg.settings then
+          cfg.settings
+        else
+          settingsFormat.generate "regreet.toml" cfg.settings;
+    };
+
+    systemd.tmpfiles.settings."10-regreet" =
+      let
+        defaultConfig = {
+          inherit user;
+          group =
+            if config.users.users.${user}.group != "" then config.users.users.${user}.group else "greeter";
+          mode = "0755";
+        };
+        dataDir =
+          if lib.versionAtLeast (cfg.package.version) "0.2.0" then
+            { "/var/lib/regreet".d = defaultConfig; }
+          else
+            { "/var/cache/regreet".d = defaultConfig; };
+      in
+      {
+        "/var/log/regreet".d = defaultConfig;
+      }
+      // dataDir;
+
+    assertions = [
+      {
+        assertion = (config.users.users.${user} or { }) != { };
+        message = "regreet: user ${user} does not exist. Please create it before referencing it.";
+      }
+    ];
+  };
+}
