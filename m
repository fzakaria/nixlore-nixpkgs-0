From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly: fix shell session outputs being piped to syslog
Date: Tue, 22 Jul 2025 19:14:11 +0000
Message-ID: <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
In-Reply-To: <427541@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541/commits/b3f5cd0ba8e73ee5fa732b71218b3db6e2cf0321
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/issues/427414
---
 .../modules/services/display-managers/ly.nix  | 37 ++++++++++++++++++-
 nixos/tests/ly.nix                            | 22 ++++++++++-
 2 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 3dded8ed0624..dbfa208d48d3 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -33,6 +33,41 @@ let
     exec systemd-cat -t xserver-wrapper ${xdmcfg.xserverBin} ${toString xdmcfg.xserverArgs} "$@"
   '';
 
+  # handle shell sessions, otherwise call the default xsession-wrapper
+  sessionWrapper = pkgs.writeScript "xsession-wrapper" ''
+    #! ${pkgs.bash}/bin/bash
+    if [ "$XDG_SESSION_TYPE" = "tty" ]; then
+
+      . /etc/profile
+      if test -f ~/.profile; then
+          source ~/.profile
+      fi
+
+      cd "$HOME"
+
+      # Import environment variables into the systemd user environment.
+      # see config.services.xserver.displayManager.importedVariables
+      /run/current-system/systemd/bin/systemctl --user import-environment ${
+        toString [
+          "DBUS_SESSION_BUS_ADDRESS"
+          "XDG_SESSION_ID"
+        ]
+      }
+
+      if test "$1"; then
+        # Run the supplied session command. Remove any double quotes with eval.
+        eval exec "$@"
+      else
+        # TODO: Do we need this? Should not the session always exist?
+        echo "error: unknown session $1" 1>&2
+        exit 1
+      fi
+    else
+      # not a TTY session, but X11 or Wayland
+      source ${dmcfg.sessionData.wrapper};
+    fi
+  '';
+
   defaultConfig = {
     shutdown_cmd = "/run/current-system/systemd/bin/systemctl poweroff";
     restart_cmd = "/run/current-system/systemd/bin/systemctl reboot";
@@ -44,7 +79,7 @@ let
     xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
     xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xorg.xauth}/bin/xauth";
     x_cmd = lib.optionalString xcfg.enable xserverWrapper;
-    setup_cmd = dmcfg.sessionData.wrapper;
+    setup_cmd = sessionWrapper;
   };
 
   finalConfig = defaultConfig // cfg.settings;
diff --git a/nixos/tests/ly.nix b/nixos/tests/ly.nix
index 1b57ebfabacd..94a10f69bc95 100644
--- a/nixos/tests/ly.nix
+++ b/nixos/tests/ly.nix
@@ -30,7 +30,12 @@ in
       services.displayManager.defaultSession = "sway";
       programs.sway.enable = true;
     };
-
+  nodes.machineShell =
+    { ... }:
+    lib.attrsets.recursiveUpdate machineBase {
+      services.displayManager.ly.x11Support = false;
+      services.displayManager.defaultSession = "shell";
+    };
   testScript =
     { nodes, ... }:
     let
@@ -64,5 +69,20 @@ in
       machineNoX11.wait_for_file("/run/user/${toString user.uid}/sway-ipc.*.sock")
       machineNoX11.sleep(5)
       machineNoX11.screenshot("sway")
+
+      machineShell.wait_until_tty_matches("1", "password:")
+      machineShell.send_key("ctrl-alt-f1")
+      machineShell.sleep(1)
+      machineShell.screenshot("ly-shell")
+      machineShell.send_chars("alice")
+      machineShell.send_key("tab")
+      machineShell.send_chars("${user.password}")
+      machineShell.send_key("ret")
+      machineShell.wait_until_tty_matches("1","alice@machineShell")
+      machineShell.send_chars("echo The shell is alive.")
+      machineShell.send_key("ret")
+      machineShell.wait_until_tty_matches("1","alive")
+      machineShell.sleep(1)
+      machineShell.screenshot("shell")
     '';
 }
