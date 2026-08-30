From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/phrog: init
Date: Sun, 30 Aug 2026 13:10:40 +0000
Message-ID: <558022.patch.b254741691c1@nixpkgs.nixlore.dev>
In-Reply-To: <558022@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022/commits/b254741691c146358c8ee93f9c4d286fcbd83763
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: pi/GLM-5.3
---
 nixos/modules/module-list.nix                 |   1 +
 .../services/display-managers/phrog.nix       | 118 ++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/phrog.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 03cfc4033540..2360e13501cc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -655,6 +655,7 @@
   ./services/display-managers/lemurs.nix
   ./services/display-managers/ly.nix
   ./services/display-managers/noctalia-greeter.nix
+  ./services/display-managers/phrog.nix
   ./services/display-managers/plasma-login-manager.nix
   ./services/display-managers/regreet.nix
   ./services/display-managers/sddm.nix
diff --git a/nixos/modules/services/display-managers/phrog.nix b/nixos/modules/services/display-managers/phrog.nix
new file mode 100644
index 000000000000..7e8f169f3659
--- /dev/null
+++ b/nixos/modules/services/display-managers/phrog.nix
@@ -0,0 +1,118 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.displayManager.phrog;
+
+  iniFormat = pkgs.formats.ini { };
+
+  phocConfig = iniFormat.generate "phoc.ini" cfg.phocConfig;
+
+  # Ensure we have keyboard available during login
+  greeterShell = pkgs.writeShellScript "phrog-shell" ''
+    ${lib.optionalString cfg.osk.enable ''
+      ${lib.getExe cfg.osk.package} &
+    ''}
+    exec ${lib.getExe cfg.package}
+  '';
+
+  greetdSession = pkgs.writeShellScript "phrog-greetd-session" ''
+    export XDG_CURRENT_DESKTOP=Phrog:Phosh:GNOME
+
+    # get sessions
+    export XDG_DATA_DIRS=${config.services.displayManager.sessionData.desktops}/share:/run/current-system/sw/share
+
+    # greetd swallows its greeter's stdio; keep the logs.
+    exec > >(${config.systemd.package}/bin/systemd-cat --identifier=phrog) 2>&1
+
+    # phoc needs a session bus to initialise at all.
+    exec ${pkgs.dbus}/bin/dbus-run-session -- \
+      ${lib.getExe cfg.phocPackage} -S -C ${phocConfig} -E ${greeterShell}
+  '';
+in
+{
+  options.services.displayManager.phrog = {
+    enable = lib.mkEnableOption ''
+      phrog, a touch-friendly greetd greeter built on Phosh. Configures greetd
+      to run it under phoc, replacing the display manager
+    '';
+
+    package = lib.mkPackageOption pkgs "phrog" { } // {
+      description = "The phrog package to use.";
+    };
+
+    phocPackage = lib.mkPackageOption pkgs "phoc" { } // {
+      description = "The phoc compositor the greeter runs under.";
+    };
+
+    osk = {
+      enable =
+        lib.mkEnableOption ''
+          Start an on-screen keyboard next to the greeter. Without it there is
+          no way to type a password on a device with no hardware keyboard.
+        ''
+        // {
+          default = true;
+        };
+
+      package = lib.mkPackageOption pkgs "squeekboard" { } // {
+        description = "Package providing the OSK binary.";
+        example = "pkgs.stevia";
+      };
+    };
+
+    phocConfig = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = iniFormat.type;
+      };
+      default = {
+        core.xwayland = false;
+        "output:DSI-1".scale = 2;
+      };
+      description = ''
+        Config rendered to the `phoc.ini` the greeter's compositor is started with.
+        The default sets suitable scale for a phone and assumes output is DSI-1
+      '';
+    };
+
+    home = lib.mkOption {
+      type = lib.types.path;
+      default = "/run/phrog";
+      description = ''
+        Home directory for greetd's `greeter` user. phrog persists its
+        `last-user` and `last-session` settings through dconf, which needs a
+        writable home; the default `greeter` account has none.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.greetd = {
+      enable = true;
+      settings.default_session.command = "${greetdSession}";
+    };
+
+    # phrog's user list comes from org.freedesktop.Accounts
+    services.accounts-daemon.enable = true;
+
+    users.users.greeter.home = cfg.home;
+
+    systemd.tmpfiles.settings."10-phrog".${cfg.home}.d = {
+      user = "greeter";
+      group = "greeter";
+      mode = "0700";
+    };
+
+    environment.systemPackages = [
+      cfg.package
+      cfg.phocPackage
+    ]
+    ++ lib.optional cfg.osk.enable cfg.osk.package;
+  };
+  meta.maintainers = with lib.maintainers; [
+    marcusramberg
+  ];
+}
