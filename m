From: "tsssni" <dingyongyu2002@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd/user: respect optional systemd components
Date: Sat, 14 Nov 2026 09:13:51 +0000
Message-ID: <588035.patch.8cbb400ccc8a@nixpkgs.nixlore.dev>
In-Reply-To: <588035@nixpkgs.nixlore.dev>
References: <588035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588035/commits/8cbb400ccc8a9eb6fe0c662658a08b61d3af53e3
X-GitHub-Login: tsssni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/user.nix | 8 ++++----
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index 00e47edd8ded..07dd32049fb8 100644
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
@@ -45,10 +43,8 @@ let
     "systemd-exit.service"
     "systemd-journalctl@.service"
     "systemd-journalctl.socket"
-    "systemd-nspawn@.service"
     "systemd-storage-fs@.service"
     "systemd-storage-fs.socket"
-    "systemd-vmspawn@.service"
     "timers.target"
     "xdg-desktop-autostart.target"
   ]
@@ -59,14 +55,18 @@ let
   ]
   ++ lib.optionals systemd.withMachined [
     "dbus-org.freedesktop.machine1.service"
+    "machine.slice"
+    "machines.target"
     "systemd-machined.service"
     "systemd-machined.socket"
   ]
+  ++ lib.optional systemd.withNspawn "systemd-nspawn@.service"
   ++ lib.optionals systemd.withPortabled [
     "dbus-org.freedesktop.portable1.service"
     "portable"
     "systemd-portabled.service"
   ]
+  ++ lib.optional systemd.withVmspawn "systemd-vmspawn@.service"
   ++ config.systemd.additionalUpstreamUserUnits;
 
   writeTmpfiles =
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 98166738a4cc..099402fc1c1a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -725,6 +725,7 @@ stdenv.mkDerivation (finalAttrs: {
       withTimedated
       withTpm2Tss
       withUtmp
+      withVmspawn
       util-linux
       kmod
       kbd
