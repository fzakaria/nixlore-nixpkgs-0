From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lemurs: start X with the NixOS xserver config
Date: Tue, 29 Sep 2026 21:06:38 +0000
Message-ID: <568385.patch.6f54eeb5afdc@nixpkgs.nixlore.dev>
In-Reply-To: <568385@nixpkgs.nixlore.dev>
References: <568385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568385/commits/6f54eeb5afdcbe103402bab91972760928997f84
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lemurs was pointed at the bare X binary, so X did not get `-config` with
the generated xserver.conf. Without it, the module path only contains
xorg-server itself and no input drivers (e.g. libinput) are loaded,
leaving X sessions without keyboard and mouse.

Start X through a wrapper passing `xserverArgs`, like ly and sddm do.
`-terminate` is dropped, since short-lived clients of the session setup
(e.g. xrdb) would otherwise shut down X before the session starts.

Fixes #435517

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../modules/services/display-managers/lemurs.nix  | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index 9b1bc620d694..c3a79ea114e5 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -7,6 +7,19 @@
 let
   cfg = config.services.displayManager.lemurs;
   settingsFormat = pkgs.formats.toml { };
+  xcfg = config.services.xserver;
+  xEnv = config.systemd.services.display-manager.environment;
+
+  # Start X with the NixOS generated config, so that the module path
+  # (including input drivers) and xkb dir are set.
+  # `-terminate` is dropped, since short-lived clients of the session setup
+  # (e.g. xrdb) would otherwise shut down X before the session starts.
+  xserverWrapper = pkgs.writeShellScript "xserver-wrapper" ''
+    ${lib.concatMapStrings (n: ''
+      export ${n}="${lib.getAttr n xEnv}"
+    '') (lib.attrNames xEnv)}
+    exec systemd-cat -t xserver-wrapper ${xcfg.displayManager.xserverBin} ${toString (lib.remove "-terminate" xcfg.displayManager.xserverArgs)} "$@"
+  '';
 in
 {
   imports = [
@@ -91,7 +104,7 @@ in
             initial_path = lib.mkDefault "/run/current-system/sw/bin";
             x11 = {
               xauth_path = lib.mkDefault "${pkgs.xauth}/bin/xauth";
-              xserver_path = lib.mkDefault "${pkgs.xorg-server}/bin/X";
+              xserver_path = lib.mkDefault "${xserverWrapper}";
               xsessions_path = lib.mkDefault "${desktops}/share/xsessions";
               xsetup_path = lib.mkDefault config.services.displayManager.sessionData.wrapper;
             };
