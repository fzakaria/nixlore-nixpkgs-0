From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/phosh: migrate to services.desktopManager namespace
Date: Mon, 13 Jul 2026 15:34:47 +0000
Message-ID: <541498.patch.6f6717d20b12@nixpkgs.nixlore.dev>
In-Reply-To: <541498@nixpkgs.nixlore.dev>
References: <541498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541498/commits/6f6717d20b12875e4e40c7392ad8bb02d13a77be
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the phosh module out of services.xserver, completing the
desktop-manager namespace migration already done for gnome, cosmic,
plasma6, pantheon, budgie, and lomiri.

The old option path `services.xserver.desktopManager.phosh` keeps
working via a mkRenamedOptionModule compatibility alias with a
deprecation warning.

Enabling phosh no longer implies `services.xserver.enable`, so the
`lightdm.enable = mkDefault true` default in `xserver.nix` no longer
fires on phosh hosts -- removing a silent conflict where LightDM and
phosh's self-managed tty1 session fought over the seat.

Assisted-by: Claude-Code:GLM-5.2
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../services/desktop-managers/phosh.nix       | 266 ++++++++++++++++++
 .../services/x11/desktop-managers/default.nix |   2 +-
 .../services/x11/desktop-managers/phosh.nix   | 259 -----------------
 nixos/tests/phosh.nix                         |   2 +-
 5 files changed, 270 insertions(+), 261 deletions(-)
 create mode 100644 nixos/modules/services/desktop-managers/phosh.nix
 delete mode 100644 nixos/modules/services/x11/desktop-managers/phosh.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 01a6fca7eee8..f84f3cdd8e40 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -434,6 +434,8 @@ The above example can be migrated via the following structured code block:
 
 - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
+- `services.xserver.desktopManager.phosh` has been renamed to [`services.desktopManager.phosh`](#opt-services.desktopManager.phosh.enable). The old option path continues to work via a compatibility alias.
+
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
 
 - The `authelia` module now uses systemd's `LoadCredential` to load all files defined in `secrets`. As such, these files no longer need to be readable by the authelia user and group: they can for example be set to be only readable by the root user.
diff --git a/nixos/modules/services/desktop-managers/phosh.nix b/nixos/modules/services/desktop-managers/phosh.nix
new file mode 100644
index 000000000000..84776d0792f5
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/phosh.nix
@@ -0,0 +1,266 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.desktopManager.phosh;
+
+  phocConfigType = lib.types.submodule {
+    options = {
+      xwayland = lib.mkOption {
+        description = ''
+          Whether to enable XWayland support.
+
+          To start XWayland immediately, use `immediate`.
+        '';
+        type = lib.types.enum [
+          "true"
+          "false"
+          "immediate"
+        ];
+        default = "false";
+      };
+      cursorTheme = lib.mkOption {
+        description = ''
+          Cursor theme to use in Phosh.
+        '';
+        type = lib.types.str;
+        default = "default";
+      };
+      outputs = lib.mkOption {
+        description = ''
+          Output configurations.
+        '';
+        type = lib.types.attrsOf phocOutputType;
+        default = {
+          DSI-1 = {
+            scale = 2;
+          };
+        };
+      };
+    };
+  };
+
+  phocOutputType = lib.types.submodule {
+    options = {
+      modeline = lib.mkOption {
+        description = ''
+          One or more modelines.
+        '';
+        type = lib.types.either lib.types.str (lib.types.listOf lib.types.str);
+        default = [ ];
+        example = [
+          "87.25 720 776 848  976 1440 1443 1453 1493 -hsync +vsync"
+          "65.13 768 816 896 1024 1024 1025 1028 1060 -HSync +VSync"
+        ];
+      };
+      mode = lib.mkOption {
+        description = ''
+          Default video mode.
+        '';
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "768x1024";
+      };
+      scale = lib.mkOption {
+        description = ''
+          Display scaling factor.
+        '';
+        type =
+          lib.types.nullOr (lib.types.addCheck (lib.types.either lib.types.int lib.types.float) (x: x > 0))
+          // {
+            description = "null or positive integer or float";
+          };
+        default = null;
+        example = 2;
+      };
+      rotate = lib.mkOption {
+        description = ''
+          Screen transformation.
+        '';
+        type = lib.types.enum [
+          "90"
+          "180"
+          "270"
+          "flipped"
+          "flipped-90"
+          "flipped-180"
+          "flipped-270"
+          null
+        ];
+        default = null;
+      };
+    };
+  };
+
+  optionalKV = k: v: lib.optionalString (v != null) "${k} = ${toString v}";
+
+  renderPhocOutput =
+    name: output:
+    let
+      modelines = if builtins.isList output.modeline then output.modeline else [ output.modeline ];
+      renderModeline = l: "modeline = ${l}";
+    in
+    ''
+      [output:${name}]
+      ${lib.concatStringsSep "\n" (map renderModeline modelines)}
+      ${optionalKV "mode" output.mode}
+      ${optionalKV "scale" output.scale}
+      ${optionalKV "rotate" output.rotate}
+    '';
+
+  renderPhocConfig =
+    phoc:
+    let
+      outputs = lib.mapAttrsToList renderPhocOutput phoc.outputs;
+    in
+    ''
+      [core]
+      xwayland = ${phoc.xwayland}
+      ${lib.concatStringsSep "\n" outputs}
+      [cursor]
+      theme = ${phoc.cursorTheme}
+    '';
+in
+
+{
+
+  meta = {
+    maintainers = with lib.maintainers; [ armelclo ];
+  };
+
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "phosh" ]
+      [ "services" "desktopManager" "phosh" ]
+    )
+  ];
+
+  options = {
+    services.desktopManager.phosh = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Enable the Phone Shell.";
+      };
+
+      package = lib.mkPackageOption pkgs "phosh" { };
+
+      user = lib.mkOption {
+        description = "The user to run the Phosh service.";
+        type = lib.types.str;
+        example = "alice";
+      };
+
+      group = lib.mkOption {
+        description = "The group to run the Phosh service.";
+        type = lib.types.str;
+        example = "users";
+      };
+
+      phocConfig = lib.mkOption {
+        description = ''
+          Configurations for the Phoc compositor.
+        '';
+        type = lib.types.oneOf [
+          lib.types.lines
+          lib.types.path
+          phocConfigType
+        ];
+        default = { };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.displayManager.enable = true;
+    # Inspired by https://gitlab.gnome.org/World/Phosh/phosh/-/blob/main/data/phosh.service
+    # Parts taken from nixos/modules/services/wayland/cage.nix
+    systemd.services.phosh = {
+      wantedBy = [ "graphical.target" ];
+      after = [ "getty@tty1.service" ];
+      conflicts = [ "getty@tty1.service" ];
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/phosh-session";
+        User = cfg.user;
+        Group = cfg.group;
+        PAMName = "login";
+        WorkingDirectory = "~";
+        Restart = "always";
+
+        TTYPath = "/dev/tty1";
+        TTYReset = "yes";
+        TTYVHangup = "yes";
+        TTYVTDisallocate = "yes";
+
+        # Fail to start if not controlling the tty.
+        StandardInput = "tty-fail";
+        StandardOutput = "journal";
+        StandardError = "journal";
+
+        # Log this user with utmp, letting it show up with commands 'w' and 'who'.
+        UtmpIdentifier = "tty1";
+        UtmpMode = "user";
+      };
+      environment = {
+        # We are running without a display manager, so need to provide
+        # a value for XDG_CURRENT_DESKTOP.
+        #
+        # Among other things, this variable influences:
+        #  - visibility of desktop entries with "OnlyShowIn=Phosh;"
+        #    https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-1.5.html#key-onlyshowin
+        #  - the chosen xdg-desktop-portal configuration.
+        #    https://flatpak.github.io/xdg-desktop-portal/docs/portals.conf.html
+        XDG_CURRENT_DESKTOP = "Phosh:GNOME";
+        # pam_systemd uses these to identify the session in logind.
+        # https://www.freedesktop.org/software/systemd/man/latest/pam_systemd.html#desktop=
+        XDG_SESSION_DESKTOP = "phosh";
+        XDG_SESSION_TYPE = "wayland";
+      };
+    };
+
+    xdg.portal = {
+      enable = true;
+      extraPortals = [
+        pkgs.xdg-desktop-portal-phosh
+        pkgs.xdg-desktop-portal-gnome
+        pkgs.xdg-desktop-portal-gtk
+      ];
+      configPackages = lib.mkDefault [ pkgs.phosh ];
+    };
+
+    environment.systemPackages = [
+      pkgs.phoc
+      cfg.package
+      pkgs.stevia
+    ];
+
+    systemd.packages = [ cfg.package ];
+
+    programs.feedbackd.enable = true;
+
+    # Without this, the stevia OSK does not function when selecting text fields.
+    i18n.inputMethod = {
+      type = "ibus";
+      ibus.waylandFrontend = true;
+    };
+
+    security.pam.services.phosh = { };
+
+    services.graphical-desktop.enable = true;
+
+    services.gnome.core-shell.enable = true;
+    services.gnome.core-os-services.enable = true;
+    services.displayManager.sessionPackages = [ cfg.package ];
+
+    environment.etc."phosh/phoc.ini".source =
+      if builtins.isPath cfg.phocConfig then
+        cfg.phocConfig
+      else if builtins.isString cfg.phocConfig then
+        pkgs.writeText "phoc.ini" cfg.phocConfig
+      else
+        pkgs.writeText "phoc.ini" (renderPhocConfig cfg.phocConfig);
+  };
+}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 0d94ce74a856..245986fa1470 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -24,7 +24,7 @@ in
   imports = [
     ./none.nix
     ./xterm.nix
-    ./phosh.nix
+    ../../desktop-managers/phosh.nix
     ./xfce.nix
     ../../desktop-managers/plasma6.nix
     ./lumina.nix
diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
deleted file mode 100644
index 734ccc3b81c3..000000000000
--- a/nixos/modules/services/x11/desktop-managers/phosh.nix
+++ /dev/null
@@ -1,259 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.services.xserver.desktopManager.phosh;
-
-  phocConfigType = lib.types.submodule {
-    options = {
-      xwayland = lib.mkOption {
-        description = ''
-          Whether to enable XWayland support.
-
-          To start XWayland immediately, use `immediate`.
-        '';
-        type = lib.types.enum [
-          "true"
-          "false"
-          "immediate"
-        ];
-        default = "false";
-      };
-      cursorTheme = lib.mkOption {
-        description = ''
-          Cursor theme to use in Phosh.
-        '';
-        type = lib.types.str;
-        default = "default";
-      };
-      outputs = lib.mkOption {
-        description = ''
-          Output configurations.
-        '';
-        type = lib.types.attrsOf phocOutputType;
-        default = {
-          DSI-1 = {
-            scale = 2;
-          };
-        };
-      };
-    };
-  };
-
-  phocOutputType = lib.types.submodule {
-    options = {
-      modeline = lib.mkOption {
-        description = ''
-          One or more modelines.
-        '';
-        type = lib.types.either lib.types.str (lib.types.listOf lib.types.str);
-        default = [ ];
-        example = [
-          "87.25 720 776 848  976 1440 1443 1453 1493 -hsync +vsync"
-          "65.13 768 816 896 1024 1024 1025 1028 1060 -HSync +VSync"
-        ];
-      };
-      mode = lib.mkOption {
-        description = ''
-          Default video mode.
-        '';
-        type = lib.types.nullOr lib.types.str;
-        default = null;
-        example = "768x1024";
-      };
-      scale = lib.mkOption {
-        description = ''
-          Display scaling factor.
-        '';
-        type =
-          lib.types.nullOr (lib.types.addCheck (lib.types.either lib.types.int lib.types.float) (x: x > 0))
-          // {
-            description = "null or positive integer or float";
-          };
-        default = null;
-        example = 2;
-      };
-      rotate = lib.mkOption {
-        description = ''
-          Screen transformation.
-        '';
-        type = lib.types.enum [
-          "90"
-          "180"
-          "270"
-          "flipped"
-          "flipped-90"
-          "flipped-180"
-          "flipped-270"
-          null
-        ];
-        default = null;
-      };
-    };
-  };
-
-  optionalKV = k: v: lib.optionalString (v != null) "${k} = ${toString v}";
-
-  renderPhocOutput =
-    name: output:
-    let
-      modelines = if builtins.isList output.modeline then output.modeline else [ output.modeline ];
-      renderModeline = l: "modeline = ${l}";
-    in
-    ''
-      [output:${name}]
-      ${lib.concatStringsSep "\n" (map renderModeline modelines)}
-      ${optionalKV "mode" output.mode}
-      ${optionalKV "scale" output.scale}
-      ${optionalKV "rotate" output.rotate}
-    '';
-
-  renderPhocConfig =
-    phoc:
-    let
-      outputs = lib.mapAttrsToList renderPhocOutput phoc.outputs;
-    in
-    ''
-      [core]
-      xwayland = ${phoc.xwayland}
-      ${lib.concatStringsSep "\n" outputs}
-      [cursor]
-      theme = ${phoc.cursorTheme}
-    '';
-in
-
-{
-
-  meta = {
-    maintainers = with lib.maintainers; [ armelclo ];
-  };
-
-  options = {
-    services.xserver.desktopManager.phosh = {
-      enable = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Enable the Phone Shell.";
-      };
-
-      package = lib.mkPackageOption pkgs "phosh" { };
-
-      user = lib.mkOption {
-        description = "The user to run the Phosh service.";
-        type = lib.types.str;
-        example = "alice";
-      };
-
-      group = lib.mkOption {
-        description = "The group to run the Phosh service.";
-        type = lib.types.str;
-        example = "users";
-      };
-
-      phocConfig = lib.mkOption {
-        description = ''
-          Configurations for the Phoc compositor.
-        '';
-        type = lib.types.oneOf [
-          lib.types.lines
-          lib.types.path
-          phocConfigType
-        ];
-        default = { };
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    services.displayManager.enable = true;
-    # Inspired by https://gitlab.gnome.org/World/Phosh/phosh/-/blob/main/data/phosh.service
-    # Parts taken from nixos/modules/services/wayland/cage.nix
-    systemd.services.phosh = {
-      wantedBy = [ "graphical.target" ];
-      after = [ "getty@tty1.service" ];
-      conflicts = [ "getty@tty1.service" ];
-      serviceConfig = {
-        ExecStart = "${cfg.package}/bin/phosh-session";
-        User = cfg.user;
-        Group = cfg.group;
-        PAMName = "login";
-        WorkingDirectory = "~";
-        Restart = "always";
-
-        TTYPath = "/dev/tty1";
-        TTYReset = "yes";
-        TTYVHangup = "yes";
-        TTYVTDisallocate = "yes";
-
-        # Fail to start if not controlling the tty.
-        StandardInput = "tty-fail";
-        StandardOutput = "journal";
-        StandardError = "journal";
-
-        # Log this user with utmp, letting it show up with commands 'w' and 'who'.
-        UtmpIdentifier = "tty1";
-        UtmpMode = "user";
-      };
-      environment = {
-        # We are running without a display manager, so need to provide
-        # a value for XDG_CURRENT_DESKTOP.
-        #
-        # Among other things, this variable influences:
-        #  - visibility of desktop entries with "OnlyShowIn=Phosh;"
-        #    https://specifications.freedesktop.org/desktop-entry-spec/desktop-entry-spec-1.5.html#key-onlyshowin
-        #  - the chosen xdg-desktop-portal configuration.
-        #    https://flatpak.github.io/xdg-desktop-portal/docs/portals.conf.html
-        XDG_CURRENT_DESKTOP = "Phosh:GNOME";
-        # pam_systemd uses these to identify the session in logind.
-        # https://www.freedesktop.org/software/systemd/man/latest/pam_systemd.html#desktop=
-        XDG_SESSION_DESKTOP = "phosh";
-        XDG_SESSION_TYPE = "wayland";
-      };
-    };
-
-    xdg.portal = {
-      enable = true;
-      extraPortals = [
-        pkgs.xdg-desktop-portal-phosh
-        pkgs.xdg-desktop-portal-gnome
-        pkgs.xdg-desktop-portal-gtk
-      ];
-      configPackages = lib.mkDefault [ pkgs.phosh ];
-    };
-
-    environment.systemPackages = [
-      pkgs.phoc
-      cfg.package
-      pkgs.stevia
-    ];
-
-    systemd.packages = [ cfg.package ];
-
-    programs.feedbackd.enable = true;
-
-    # Without this, the stevia OSK does not function when selecting text fields.
-    i18n.inputMethod = {
-      type = "ibus";
-      ibus.waylandFrontend = true;
-    };
-
-    security.pam.services.phosh = { };
-
-    services.graphical-desktop.enable = true;
-
-    services.gnome.core-shell.enable = true;
-    services.gnome.core-os-services.enable = true;
-    services.displayManager.sessionPackages = [ cfg.package ];
-
-    environment.etc."phosh/phoc.ini".source =
-      if builtins.isPath cfg.phocConfig then
-        cfg.phocConfig
-      else if builtins.isString cfg.phocConfig then
-        pkgs.writeText "phoc.ini" cfg.phocConfig
-      else
-        pkgs.writeText "phoc.ini" (renderPhocConfig cfg.phocConfig);
-  };
-}
diff --git a/nixos/tests/phosh.nix b/nixos/tests/phosh.nix
index 4365a2c1c672..a2be59bda895 100644
--- a/nixos/tests/phosh.nix
+++ b/nixos/tests/phosh.nix
@@ -17,7 +17,7 @@ in
           password = pin;
         };
 
-        services.xserver.desktopManager.phosh = {
+        services.desktopManager.phosh = {
           enable = true;
           user = "nixos";
           group = "users";
