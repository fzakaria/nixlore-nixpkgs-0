From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/plymouth: make use of lib.getExe' wherever possible
Date: Tue, 21 Oct 2025 21:41:34 +0000
Message-ID: <454358.patch.6e1fb5d6b26c@nixpkgs.nixlore.dev>
In-Reply-To: <454358@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358/commits/6e1fb5d6b26c20fe752417dbd03ddffc141e2760
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/plymouth.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 51026e8c7a6a..3636503992c5 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -17,7 +17,7 @@ let
     literalExpression
     types
     literalMD
-    getBin
+    getExe'
     escapeShellArg
     ;
 
@@ -92,7 +92,7 @@ let
   preStartQuitFixup = {
     serviceConfig.ExecStartPre = [
       ""
-      "${cfg.package}/bin/plymouth quit --wait"
+      "${getExe' cfg.package "plymouth"} quit --wait"
     ];
   };
 
@@ -220,10 +220,10 @@ in
     systemd.services.emergency = preStartQuitFixup;
 
     boot.initrd.systemd = {
-      extraBin.plymouth = "${cfg.package}/bin/plymouth"; # for the recovery shell
+      extraBin.plymouth = getExe' cfg.package "plymouth"; # for the recovery shell
       storePaths = [
-        "${getBin config.boot.initrd.systemd.package}/bin/systemd-tty-ask-password-agent"
-        "${cfg.package}/bin/plymouthd"
+        (getExe' config.boot.initrd.systemd.package "systemd-tty-ask-password-agent")
+        (getExe' cfg.package "plymouthd")
         "${cfg.package}/sbin/plymouthd"
       ];
       packages = [ cfg.package ]; # systemd units
@@ -328,8 +328,8 @@ in
 
     boot.initrd.extraUtilsCommands = mkIf (!config.boot.initrd.systemd.enable) (
       ''
-        copy_bin_and_libs ${cfg.package}/bin/plymouth
-        copy_bin_and_libs ${cfg.package}/bin/plymouthd
+        copy_bin_and_libs ${getExe' cfg.package "plymouth"}
+        copy_bin_and_libs ${getExe' cfg.package "plymouthd"}
 
       ''
       + checkIfThemeExists
