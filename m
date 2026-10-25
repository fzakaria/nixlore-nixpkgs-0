From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lightdm: add debug logging to the journal
Date: Sun, 25 Oct 2026 18:54:19 +0000
Message-ID: <578939.patch.8ec9f397e3cc@nixpkgs.nixlore.dev>
In-Reply-To: <578939@nixpkgs.nixlore.dev>
References: <578939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578939/commits/8ec9f397e3cc079f7bd11dd5537374bd9cdca3c0
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose LightDM and Xorg startup diagnostics in the journal while
retaining their own log files.

Related: https://github.com/NixOS/nixpkgs/issues/26172

Assisted-by: Codex, GPT-6.1-Sol medium
---
 .../services/x11/display-managers/lightdm.nix   | 17 +++++++++++++++--
 nixos/tests/lightdm.nix                         |  7 ++++++-
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index c5f881c9eb84..ee09c0089f30 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -31,7 +31,10 @@ let
     else additionalArgs="-logfile /var/log/X.$display.log"
     fi
 
-    exec ${xcfg.displayManager.xserverBin} ${toString xcfg.displayManager.xserverArgs} $additionalArgs "$@"
+    # LightDM redirects the X server's stderr to a file before running this wrapper.
+    # Reconnect it to the journal when debugging.
+    exec ${optionalString cfg.debug "${config.systemd.package}/bin/systemd-cat -t Xorg"} \
+      ${xcfg.displayManager.xserverBin} ${toString xcfg.displayManager.xserverArgs} $additionalArgs "$@"
   '';
 
   usersConf = writeText "users.conf" ''
@@ -123,6 +126,16 @@ in
         '';
       };
 
+      debug = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable LightDM debug logging and send LightDM and X server
+          output to the systemd journal. LightDM and Xorg also continue writing
+          their own log files.
+        '';
+      };
+
       greeter = {
         enable = mkOption {
           type = types.bool;
@@ -237,7 +250,7 @@ in
     # lightdm relaunches itself via just `lightdm`, so needs to be on the PATH
     services.displayManager.generic.execCmd = ''
       export PATH=${lightdm}/sbin:$PATH
-      exec ${lightdm}/sbin/lightdm
+      exec ${lightdm}/sbin/lightdm ${optionalString cfg.debug "--debug"}
     '';
 
     # Pull in dependencies of services we replace.
diff --git a/nixos/tests/lightdm.nix b/nixos/tests/lightdm.nix
index f561f89df221..1e7ac8562bcd 100644
--- a/nixos/tests/lightdm.nix
+++ b/nixos/tests/lightdm.nix
@@ -10,7 +10,10 @@
     {
       imports = [ ./common/user-account.nix ];
       services.xserver.enable = true;
-      services.xserver.displayManager.lightdm.enable = true;
+      services.xserver.displayManager.lightdm = {
+        enable = true;
+        debug = true;
+      };
       services.displayManager.defaultSession = "none+icewm";
       services.xserver.windowManager.icewm.enable = true;
     };
@@ -30,5 +33,7 @@
       machine.wait_for_file("${user.home}/.Xauthority")
       machine.succeed("xauth merge ${user.home}/.Xauthority")
       machine.wait_for_window("^IceWM ")
+      machine.succeed("journalctl -b -u display-manager.service --grep='DEBUG: Starting Light Display Manager'")
+      machine.succeed("journalctl -b -t Xorg --grep='X.Org X Server'")
     '';
 }
