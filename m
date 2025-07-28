From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 02:32:08 +0000
Message-ID: <428972.patch.431a97618296@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972/commits/431a9761829604e71130790ff6f95e71d4013174
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  2 ++
 .../services/display-managers/default.nix     | 10 ++++++++
 .../modules/services/display-managers/gdm.nix |  2 --
 .../services/display-managers/greetd.nix      | 20 ++++++++--------
 .../services/display-managers/lemurs.nix      | 23 +++++++++----------
 .../modules/services/display-managers/ly.nix  |  8 +++----
 .../services/display-managers/sddm.nix        |  4 ----
 .../services/x11/display-managers/lightdm.nix |  9 +-------
 .../display-managers/sddm/unwrapped.nix       |  4 +---
 pkgs/by-name/gd/gdm/package.nix               |  5 +---
 10 files changed, 40 insertions(+), 47 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index c7cfe224b1a5..8802d4b733f6 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -54,6 +54,8 @@
 
 - `go-mockery` has been updated to v3. For migration instructions see the [upstream documentation](https://vektra.github.io/mockery/latest/v3/). If v2 is still required `go-mockery_v2` has been added but will be removed on or before 2029-12-31 in-line with it's [upstream support lifecycle](https://vektra.github.io/mockery/
 
+- NixOS display manager modules now strictly use tty1, where many of them previously used tty7. Options to configure display managers' VT have been dropped. A configuration with a display manager enabled will not start `getty@tty1.service`, even if the system is forced to boot into `multi-user.target` instead of `graphical.target`.
+
 ## Other Notable Changes {#sec-nixpkgs-release-25.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index d6ab8cbef811..7d518cb501fa 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -267,12 +267,22 @@ in
       in
       lib.mkIf noDmUsed (lib.mkDefault false);
 
+    # We can't just rely on 'Conflicts=autovt@tty1.service' because
+    # 'switch-to-configuration switch' will start 'autovt@tty1.service'
+    # and kill us.
+    systemd.services."autovt@tty1".enable =
+      lib.mkIf config.systemd.services.display-manager.enable false;
+
     systemd.services.display-manager = {
       description = "Display Manager";
       after = [
         "acpid.service"
         "systemd-logind.service"
         "systemd-user-sessions.service"
+        "autovt@tty1.service"
+      ];
+      conflicts = [
+        "autovt@tty1.service"
       ];
       restartIfChanged = false;
 
diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index 5e18c42889da..583fdae1aad9 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -259,12 +259,10 @@ in
       "rc-local.service"
       "systemd-machined.service"
       "systemd-user-sessions.service"
-      "getty@tty${gdm.initialVT}.service"
       "plymouth-quit.service"
       "plymouth-start.service"
     ];
     systemd.services.display-manager.conflicts = [
-      "getty@tty${gdm.initialVT}.service"
       "plymouth-quit.service"
     ];
     systemd.services.display-manager.onFailure = [
diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index bb1e45c8adfe..8d0580187d0e 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -6,10 +6,18 @@
 }:
 let
   cfg = config.services.greetd;
-  tty = "tty${toString cfg.vt}";
+  tty = "tty1";
   settingsFormat = pkgs.formats.toml { };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "greetd"
+      "vt"
+    ] "The VT is now fixed to VT1.")
+  ];
+
   options.services.greetd = {
     enable = lib.mkEnableOption "greetd, a minimal and flexible login manager daemon";
 
@@ -41,14 +49,6 @@ in
       '';
     };
 
-    vt = lib.mkOption {
-      type = lib.types.int;
-      default = 1;
-      description = ''
-        The virtual console (tty) that greetd should use. This option also disables getty on that tty.
-      '';
-    };
-
     restart = lib.mkOption {
       type = lib.types.bool;
       default = !(cfg.settings ? initial_session);
@@ -62,7 +62,7 @@ in
   };
   config = lib.mkIf cfg.enable {
 
-    services.greetd.settings.terminal.vt = lib.mkDefault cfg.vt;
+    services.greetd.settings.terminal.vt = 1;
     services.greetd.settings.default_session.user = lib.mkDefault "greeter";
 
     security.pam.services.greetd = {
diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index f4d418161f39..fdf9458b6d5c 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -9,6 +9,15 @@ let
   settingsFormat = pkgs.formats.toml { };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "displayManager"
+      "lemurs"
+      "vt"
+    ] "The VT is now fixed to VT1.")
+  ];
+
   options.services.displayManager.lemurs = {
     enable = lib.mkEnableOption "" // {
       description = ''
@@ -36,14 +45,6 @@ in
         See [lemurs configuration documentation](https://github.com/coastalwhite/lemurs/blob/main/extra/config.toml) for available options.
       '';
     };
-
-    vt = lib.mkOption {
-      type = lib.types.ints.positive;
-      default = 2;
-      description = ''
-        The virtual console (tty) that lemurs should use.
-      '';
-    };
   };
   config = lib.mkIf cfg.enable {
     assertions = [
@@ -82,7 +83,7 @@ in
             desktops = config.services.displayManager.sessionData.desktops;
           in
           {
-            tty = lib.mkDefault cfg.vt;
+            tty = 1;
             system_shell = lib.mkDefault "${pkgs.bash}/bin/bash";
             initial_path = lib.mkDefault "/run/current-system/sw/bin";
             x11 = {
@@ -101,16 +102,14 @@ in
         Wants = [ "systemd-user-sessions.service" ];
         After = [
           "systemd-user-sessions.service"
-          "getty@tty${toString cfg.vt}.service"
           "plymouth-quit-wait.service"
         ];
-        Conflicts = [ "getty@tty${toString cfg.vt}.service" ];
       };
       serviceConfig = {
         Type = "idle";
         # Defaults from lemurs upstream configuration
         StandardInput = "tty";
-        TTYPath = "/dev/tty${toString cfg.vt}";
+        TTYPath = "/dev/tty1";
         TTYReset = "yes";
         TTYVHangup = "yes";
         # Clear the console before starting
diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 16d5a952e8a0..3dded8ed0624 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -36,7 +36,6 @@ let
   defaultConfig = {
     shutdown_cmd = "/run/current-system/systemd/bin/systemctl poweroff";
     restart_cmd = "/run/current-system/systemd/bin/systemctl reboot";
-    tty = 2;
     service_name = "ly";
     path = "/run/current-system/sw/bin";
     term_reset_cmd = "${pkgs.ncurses}/bin/tput reset";
@@ -115,6 +114,10 @@ in
       displayManager = {
         enable = true;
         execCmd = "exec /run/current-system/sw/bin/ly";
+
+        # Set this here instead of 'defaultConfig' so users get eval
+        # errors when they change it.
+        ly.settings.tty = 1;
       };
 
       xserver = {
@@ -130,11 +133,8 @@ in
         after = [
           "systemd-user-sessions.service"
           "plymouth-quit-wait.service"
-          "getty@tty${toString finalConfig.tty}.service"
         ];
 
-        conflicts = [ "getty@tty7.service" ];
-
         serviceConfig = {
           Type = "idle";
           StandardInput = "tty";
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index bbadb0573553..06516fb76b7a 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -430,13 +430,9 @@ in
       services.display-manager = {
         after = [
           "systemd-user-sessions.service"
-          "getty@tty7.service"
           "plymouth-quit.service"
           "systemd-logind.service"
         ];
-        conflicts = [
-          "getty@tty7.service"
-        ];
       };
     };
   };
diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 8549b32988c9..8226f2cf0be5 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -42,6 +42,7 @@ let
 
   lightdmConf = writeText "lightdm.conf" ''
     [LightDM]
+    minimum-vt = 1
     ${optionalString cfg.greeter.enable ''
       greeter-user = ${config.users.users.lightdm.name}
       greeters-directory = ${cfg.greeter.package}
@@ -234,19 +235,11 @@ in
       exec ${lightdm}/sbin/lightdm
     '';
 
-    # Replaces getty
-    systemd.services.display-manager.conflicts = [
-      "getty@tty7.service"
-      # TODO: Add "plymouth-quit.service" so LightDM can control when plymouth
-      # quits. Currently this breaks switching to configurations with plymouth.
-    ];
-
     # Pull in dependencies of services we replace.
     systemd.services.display-manager.after = [
       "rc-local.service"
       "systemd-machined.service"
       "systemd-user-sessions.service"
-      "getty@tty7.service"
       "user.slice"
     ];
 
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index 517cfddd881d..2e2bb8710280 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -72,9 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DUID_MIN=1000"
     "-DUID_MAX=29999"
 
-    # we still want to run the DM on VT 7 for the time being, as 1-6 are
-    # occupied by getties by default
-    "-DSDDM_INITIAL_VT=7"
+    "-DSDDM_INITIAL_VT=1"
 
     "-DQT_IMPORTS_DIR=${placeholder "out"}/${qtbase.qtQmlPrefix}"
     "-DCMAKE_INSTALL_SYSCONFDIR=${placeholder "out"}/etc"
diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index 92a9a025f234..75ecc584896e 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dgdm-xsession=true"
     # TODO: Setup a default-path? https://gitlab.gnome.org/GNOME/gdm/-/blob/6fc40ac6aa37c8ad87c32f0b1a5d813d34bf7770/meson_options.txt#L6
-    "-Dinitial-vt=${finalAttrs.passthru.initialVT}"
+    "-Dinitial-vt=1"
     "-Dudev-dir=${placeholder "out"}/lib/udev/rules.d"
     "-Dsystemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
     "-Dsystemduserunitdir=${placeholder "out"}/lib/systemd/user"
@@ -185,9 +185,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gnome.updateScript { packageName = "gdm"; };
 
-    # Used in GDM NixOS module
-    # Don't remove.
-    initialVT = "7";
     dconfDb = "${finalAttrs.finalPackage}/share/gdm/greeter-dconf-defaults";
     dconfProfile = "user-db:user\nfile-db:${finalAttrs.passthru.dconfDb}";
 
