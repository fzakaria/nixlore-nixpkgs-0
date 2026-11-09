From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/user: guard optional user units
Date: Mon, 09 Nov 2026 15:32:44 +0000
Message-ID: <585529.patch.4da6869bac5f@nixpkgs.nixlore.dev>
In-Reply-To: <585529@nixpkgs.nixlore.dev>
References: <585529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585529/commits/4da6869bac5fcf6cc15f86c046323b76431285df
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If systemd is compiled with some features disabled, then the
corresponding unit file is not installed. Don't try and symlink them
into /etc/systemd/user in that case.

Also adds the withStorage option to systemd. This is not configurable in
systemd 262, but 263 is adding a meson option which lets users disable
the feature (and thus not install the systemd unit files).
---
 nixos/modules/system/boot/systemd/user.nix | 18 ++++++++++++------
 pkgs/os-specific/linux/systemd/default.nix |  4 ++++
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 00e47edd8ded..4f5706c911f1 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -31,8 +31,6 @@ let
     "exit.target"
     "graphical-session-pre.target"
     "graphical-session.target"
-    "machine.slice"
-    "machines.target"
     "paths.target"
     "printer.target"
     "session.slice"
@@ -45,10 +43,6 @@ let
     "systemd-exit.service"
     "systemd-journalctl@.service"
     "systemd-journalctl.socket"
-    "systemd-nspawn@.service"
-    "systemd-storage-fs@.service"
-    "systemd-storage-fs.socket"
-    "systemd-vmspawn@.service"
     "timers.target"
     "xdg-desktop-autostart.target"
   ]
@@ -58,15 +52,27 @@ let
     "systemd-importd.socket"
   ]
   ++ lib.optionals systemd.withMachined [
+    "machine.slice"
+    "machines.target"
     "dbus-org.freedesktop.machine1.service"
     "systemd-machined.service"
     "systemd-machined.socket"
   ]
+  ++ lib.optionals systemd.withNspawn [
+    "systemd-nspawn@.service"
+  ]
   ++ lib.optionals systemd.withPortabled [
     "dbus-org.freedesktop.portable1.service"
     "portable"
     "systemd-portabled.service"
   ]
+  ++ lib.optionals systemd.withStorage [
+    "systemd-storage-fs@.service"
+    "systemd-storage-fs.socket"
+  ]
+  ++ lib.optionals systemd.withVmspawn [
+    "systemd-vmspawn@.service"
+  ]
   ++ config.systemd.additionalUpstreamUserUnits;
 
   writeTmpfiles =
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a96b918106f8..40a60128596c 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -145,6 +145,7 @@
   withRemote ? true,
   withResolved ? true,
   withShellCompletions ? true,
+  withStorage ? true,
   withSysinstall ? true,
   withSysusers ? true,
   withSysupdate ? true,
@@ -198,6 +199,7 @@ assert withImportd -> withOpenSSL;
 assert withUkify -> (withEfi && withBootloader);
 assert withRepart -> withCryptsetup;
 assert withBootloader -> withEfi;
+assert withStorage; # installed by default in 262, meson option in 263
 
 let
   wantCurl = withRemote || withImportd || withImds;
@@ -721,10 +723,12 @@ stdenv.mkDerivation (finalAttrs: {
       withNspawn
       withRepart
       withPortabled
+      withStorage
       withSysupdate
       withTimedated
       withTpm2Tss
       withUtmp
+      withVmspawn
       util-linux
       kmod
       kbd
