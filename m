From: =?utf-8?q?Tristan_Dani=C3=ABl_Maat?= <tm@tlater.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] moonshine: Use the upstream systemd service
Date: Tue, 03 Nov 2026 14:36:47 +0000
Message-ID: <582705.patch.707f1788c5d9@nixpkgs.nixlore.dev>
In-Reply-To: <582705@nixpkgs.nixlore.dev>
References: <582705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582705/commits/707f1788c5d93768955b5b8cff3c18555c047cd7
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/moonshine.nix | 38 ++++++-------------
 1 file changed, 11 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
index 03b0032d541c..b1a53fdca3e4 100644
--- a/nixos/modules/services/networking/moonshine.nix
+++ b/nixos/modules/services/networking/moonshine.nix
@@ -9,12 +9,6 @@ let
   cfg = config.services.moonshine;
   tomlFormat = pkgs.formats.toml { };
   configFile = tomlFormat.generate "moonshine-config.toml" cfg.settings;
-
-  runScript = pkgs.writeShellScriptBin "moonshine-server" ''
-    export XDG_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(${lib.getExe' pkgs.coreutils "id"} -u)}"
-    export DBUS_SESSION_BUS_ADDRESS="''${DBUS_SESSION_BUS_ADDRESS:-unix:path=$XDG_RUNTIME_DIR/bus}"
-    exec ${lib.getExe cfg.package} ${configFile} "$@"
-  '';
 in
 {
   options.services.moonshine = {
@@ -154,27 +148,17 @@ in
 
     services.udev.packages = [ cfg.package ];
 
-    systemd.services.moonshine = {
-      description = "Streaming server using the NVIDIA GameStream / Moonlight protocol.";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      path = cfg.extraPackages;
-      environment = {
-        MOONSHINE_LOG = "moonshine=info";
-      }
-      // cfg.environment;
-      serviceConfig = {
-        User = cfg.user;
-        SupplementaryGroups = [ "moonshine" ];
-        ExecStart = lib.getExe runScript;
-        Restart = "on-failure";
-        RestartSec = 5;
-        DeviceAllow = [
-          "/dev/uinput rw"
-          "/dev/uhid rw"
-          "char-drm rw"
-          "char-nvidia rw"
-          "char-nvidia-uvm rw"
+    systemd = {
+      packages = [ cfg.package ];
+
+      services."moonshine@${cfg.user}" = {
+        overrideStrategy = "asDropin";
+        wantedBy = [ "default.target" ];
+        path = cfg.extraPackages;
+        environment = cfg.environment;
+        serviceConfig.ExecStart = [
+          ""
+          "${lib.getExe' cfg.package "start-moonshine.sh"} ${configFile}"
         ];
       };
     };
