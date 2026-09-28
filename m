From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/user: add socket/dbus-activated services
Date: Mon, 28 Sep 2026 23:53:23 +0000
Message-ID: <568056.patch.f61c5f43781b@nixpkgs.nixlore.dev>
In-Reply-To: <568056@nixpkgs.nixlore.dev>
References: <568056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568056/commits/f61c5f43781b08a7a73e8b1302f781bb6905ddb0
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 261 added socket-activated services for many systemd services,
including systemd-ask-password and journalctl. These services listen on
a Varlink socket in $XDG_RUNTIME_DIR/systemd, so they can be
bind-mounted into containers to provide functionality.

Anyone with access to the systemd manager socket could run these same
programs, and all of them are socket-activated. Enabling these services
should not affect security or performance.

systemd-importd, systemd-machined and systemd-portabled can also be
activated over the session bus, so their dbus-org.freedesktop.*.service
aliases are also installed.

systemd-portabled looks up user profiles in
/etc/systemd/user/portable/profile, so install the profiles shipped with
systemd there.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/system/boot/systemd/user.nix | 27 +++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 6a5b2657446b..00e47edd8ded 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -31,6 +31,8 @@ let
     "exit.target"
     "graphical-session-pre.target"
     "graphical-session.target"
+    "machine.slice"
+    "machines.target"
     "paths.target"
     "printer.target"
     "session.slice"
@@ -38,10 +40,33 @@ let
     "smartcard.target"
     "sockets.target"
     "sound.target"
+    "systemd-ask-password@.service"
+    "systemd-ask-password.socket"
     "systemd-exit.service"
+    "systemd-journalctl@.service"
+    "systemd-journalctl.socket"
+    "systemd-nspawn@.service"
+    "systemd-storage-fs@.service"
+    "systemd-storage-fs.socket"
+    "systemd-vmspawn@.service"
     "timers.target"
     "xdg-desktop-autostart.target"
   ]
+  ++ lib.optionals systemd.withImportd [
+    "dbus-org.freedesktop.import1.service"
+    "systemd-importd.service"
+    "systemd-importd.socket"
+  ]
+  ++ lib.optionals systemd.withMachined [
+    "dbus-org.freedesktop.machine1.service"
+    "systemd-machined.service"
+    "systemd-machined.socket"
+  ]
+  ++ lib.optionals systemd.withPortabled [
+    "dbus-org.freedesktop.portable1.service"
+    "portable"
+    "systemd-portabled.service"
+  ]
   ++ config.systemd.additionalUpstreamUserUnits;
 
   writeTmpfiles =
@@ -209,7 +234,7 @@ in
         type = "user";
         inherit (cfg) units;
         upstreamUnits = upstreamUserUnits;
-        upstreamWants = [ ];
+        upstreamWants = [ "sockets.target.wants" ];
       };
 
       "systemd/user.conf".text = utils.systemdUtils.lib.settingsToSections cfg.settings;
