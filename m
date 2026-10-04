From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/xdg.portal.termfilepickers: init
Date: Sun, 04 Oct 2026 22:48:11 +0000
Message-ID: <570308.patch.dbc99af6d2b1@nixpkgs.nixlore.dev>
In-Reply-To: <570308@nixpkgs.nixlore.dev>
References: <570308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570308/commits/dbc99af6d2b1745951069081c6ca94c76f36da36
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../config/xdg/portals/termfilepickers.nix    | 95 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 nixos/tests/all-tests.nix                     |  1 +
 .../xdg-desktop-portal-termfilepickers.nix    | 39 ++++++++
 .../package.nix                               |  6 +-
 6 files changed, 143 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/config/xdg/portals/termfilepickers.nix
 create mode 100644 nixos/tests/xdg-desktop-portal-termfilepickers.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index cb915304c0fa..de12b4cd3998 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -205,6 +205,8 @@
 
 - [odhcpd](https://openwrt.org/docs/techref/odhcpd), OpenWrt's DHCP, DHCPv6 and router advertisement server. Available as [services.odhcpd](#opt-services.odhcpd.enable).
 
+- [xdg-desktop-portal-termfilepickers](https://github.com/Guekka/xdg-desktop-portal-termfilepickers), a FileChooser portal backend that picks files with a terminal file manager such as yazi. Available as [xdg.portal.termfilepickers](#opt-xdg.portal.termfilepickers.enable).
+
 - [vellum](https://github.com/greyxp1/vellum) is a live screen annotation overlay for Wayland. Available as [services.vellum](#opt-services.vellum.enable).
 
 - [iocaine](https://git.madhouse-project.org/iocaine/iocaine) is a defense mechanism against unwanted scrapers. Available as [services.iocaine](#opt-services.iocaine.enable).
diff --git a/nixos/modules/config/xdg/portals/termfilepickers.nix b/nixos/modules/config/xdg/portals/termfilepickers.nix
new file mode 100644
index 000000000000..39277b41cfda
--- /dev/null
+++ b/nixos/modules/config/xdg/portals/termfilepickers.nix
@@ -0,0 +1,95 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.xdg.portal.termfilepickers;
+  settingsFormat = pkgs.formats.toml { };
+  configFile = settingsFormat.generate "xdg-desktop-portal-termfilepickers.toml" cfg.settings;
+
+  scriptOption =
+    script: description:
+    lib.mkOption {
+      type = lib.types.path;
+      default = "${cfg.package}/share/wrappers/${script}";
+      defaultText = lib.literalExpression ''"''${config.xdg.portal.termfilepickers.package}/share/wrappers/${script}"'';
+      inherit description;
+    };
+in
+{
+  meta = {
+    maintainers = with lib.maintainers; [ anish ];
+  };
+
+  options.xdg.portal.termfilepickers = {
+    enable = lib.mkEnableOption "xdg-desktop-portal-termfilepickers";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default =
+        if config.programs.yazi.enable then
+          pkgs.xdg-desktop-portal-termfilepickers.override { yazi = config.programs.yazi.finalPackage; }
+        else
+          pkgs.xdg-desktop-portal-termfilepickers;
+      defaultText = lib.literalExpression ''
+        if config.programs.yazi.enable then
+          pkgs.xdg-desktop-portal-termfilepickers.override { yazi = config.programs.yazi.finalPackage; }
+        else
+          pkgs.xdg-desktop-portal-termfilepickers
+      '';
+      description = "The xdg-desktop-portal-termfilepickers package";
+    };
+
+    desktopEnvironments = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ "common" ];
+      description = "Lowercase names of the desktop environments to enable the service for";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+
+        options = {
+          open_file_script_path = scriptOption "yazi-open-file.nu" "The path to the script that will be used to open files";
+          save_file_script_path = scriptOption "yazi-save-file.nu" "The path to the script that will be used to save files";
+          # this is not a typo, the package does not provide a separate script for saving multiple files
+          save_files_script_path = scriptOption "yazi-save-file.nu" "The path to the script that will be used to save files";
+
+          terminal_command = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            example = lib.literalExpression ''[ (lib.getExe pkgs.kitty) "--title" "filepicker" ]'';
+            description = "The terminal command to use for opening files";
+          };
+        };
+      };
+      default = { };
+      description = "Configuration for `xdg-desktop-portal-termfilepickers`.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    xdg.portal = {
+      enable = true;
+      extraPortals = [ cfg.package ];
+      config = lib.genAttrs cfg.desktopEnvironments (_: {
+        "org.freedesktop.impl.portal.FileChooser" = [ "termfilepickers" ];
+      });
+    };
+
+    systemd.user.services.xdg-desktop-portal-termfilepickers = {
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "xdg-desktop-portal.service" ];
+      after = [
+        "graphical-session.target"
+        "xdg-desktop-portal.service"
+      ];
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} --config-path ${configFile}";
+        Restart = "on-failure";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 97e190309284..73cf382f4499 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -46,6 +46,7 @@
   ./config/xdg/mime.nix
   ./config/xdg/portal.nix
   ./config/xdg/portals/lxqt.nix
+  ./config/xdg/portals/termfilepickers.nix
   ./config/xdg/portals/wlr.nix
   ./config/xdg/sounds.nix
   ./config/xdg/terminal-exec.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7041a73ad458..4856edb00ecf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2062,6 +2062,7 @@ in
   wstunnel = runTest ./wstunnel.nix;
   xandikos = runTest ./xandikos.nix;
   xautolock = runTest ./xautolock.nix;
+  xdg-desktop-portal-termfilepickers = runTest ./xdg-desktop-portal-termfilepickers.nix;
   xfce = runTest ./xfce.nix;
   xfce-wayland = runTest ./xfce-wayland.nix;
   xinetd = runTest ./xinetd.nix;
diff --git a/nixos/tests/xdg-desktop-portal-termfilepickers.nix b/nixos/tests/xdg-desktop-portal-termfilepickers.nix
new file mode 100644
index 000000000000..e7ce6d79b3b5
--- /dev/null
+++ b/nixos/tests/xdg-desktop-portal-termfilepickers.nix
@@ -0,0 +1,39 @@
+{ lib, pkgs, ... }:
+let
+  # called as <terminal> <yazi> --chooser-file <out>
+  fakeTerminal = pkgs.writeShellScript "fake-terminal" ''
+    echo /home/alice/picked.txt > "$3"
+  '';
+in
+{
+  name = "xdg-desktop-portal-termfilepickers";
+  meta.maintainers = with lib.maintainers; [ anish ];
+
+  nodes.machine = {
+    users.users.alice = {
+      isNormalUser = true;
+      linger = true;
+      uid = 1000;
+    };
+
+    xdg.portal.termfilepickers = {
+      enable = true;
+      settings.terminal_command = [ "${fakeTerminal}" ];
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("user@1000.service")
+    machine.systemctl("start xdg-desktop-portal-termfilepickers.service", "alice")
+
+    out = machine.wait_until_succeeds("""
+      runuser -u alice -- env DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus \
+        ${lib.getExe' pkgs.glib "gdbus"} call --session \
+          --dest org.freedesktop.impl.portal.desktop.termfilepickers \
+          --object-path /org/freedesktop/portal/desktop \
+          --method org.freedesktop.impl.portal.FileChooser.OpenFile \
+          /org/freedesktop/portal/desktop/request/1_1/test "'test'" '""' "'Open'" '{}'
+    """)
+    t.assertIn("file:///home/alice/picked.txt", out)
+  '';
+}
diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix
index 6ae2fcc89a42..12fad197e980 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-termfilepickers/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nushell,
   yazi,
+  nixosTests,
   versionCheckHook,
   nix-update-script,
 }:
@@ -39,7 +40,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.nixos = nixosTests.xdg-desktop-portal-termfilepickers;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "xdg-desktop-portal FileChooser backend for picking files with a terminal file manager";
