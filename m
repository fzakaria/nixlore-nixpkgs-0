From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapserver: add dbus config for avahi
Date: Sat, 01 Aug 2026 12:12:59 +0000
Message-ID: <548066.patch.47a7c1608eba@nixpkgs.nixlore.dev>
In-Reply-To: <548066@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066/commits/47a7c1608ebab5e0bce0cb6249325baf3239bd5f
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/snapserver.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
index 5f66948174ed..c76d5b466bc7 100644
--- a/nixos/modules/services/audio/snapserver.nix
+++ b/nixos/modules/services/audio/snapserver.nix
@@ -229,6 +229,7 @@ in
       restartTriggers = [ configFile ];
       serviceConfig = {
         DynamicUser = true;
+        SupplementaryGroups = lib.mkIf config.services.avahi.enable [ "avahi-snapserver" ];
         ExecStart = toString [
           (lib.getExe' cfg.package "snapserver")
           "--daemon"
@@ -255,6 +256,25 @@ in
       ]
       ++ lib.optional (cfg.openFirewall && cfg.settings.tcp-control.enabled) cfg.settings.tcp-control.port
       ++ lib.optional (cfg.openFirewall && cfg.settings.http.enabled) cfg.settings.http.port;
+
+    users.groups.avahi-snapserver = lib.mkIf config.services.avahi.enable { };
+
+    # Add D-Bus policy for avahi
+    # based on https://github.com/avahi/avahi/blob/master/avahi-daemon/avahi-dbus.conf.in
+    services.dbus.packages = lib.mkIf config.services.avahi.enable [
+      (pkgs.writeTextDir "share/dbus-1/system.d/snapserver.conf" ''
+        <!DOCTYPE busconfig PUBLIC
+          "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+          "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+
+        <busconfig>
+          <policy group="avahi-snapserver">
+              <allow send_destination="org.freedesktop.Avahi"/>
+              <allow receive_sender="org.freedesktop.Avahi"/>
+          </policy>
+        </busconfig>
+      '')
+    ];
   };
 
   meta = {
