From: "Michael Bryniarski" <michael.bryniarski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vmware-guest: fix clipboard and DnD on Wayland
Date: Fri, 25 Sep 2026 23:40:48 +0000
Message-ID: <567001.patch.5c847ceef593@nixpkgs.nixlore.dev>
In-Reply-To: <567001@nixpkgs.nixlore.dev>
References: <567001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567001/commits/5c847ceef593c3f8c9640823b453a504ecd8103d
X-GitHub-Login: northbymidwest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable desktop tools when services.graphical-desktop.enable is set, not
only with X11, so Wayland-only desktops get them.

Run vmware-user through the setuid wrapper, both from sessionCommands and
from an autostart entry shadowing the packaged one; both ran the
unprivileged store binary, which can't open vmblock or uinput.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 nixos/modules/virtualisation/vmware-guest.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 2281de15b79a..78b3646d31b4 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -32,9 +32,9 @@ in
     enable = mkEnableOption "VMWare Guest Support";
     headless = mkOption {
       type = types.bool;
-      default = !config.services.xserver.enable;
-      defaultText = literalExpression "!config.services.xserver.enable";
-      description = "Whether to disable X11-related features.";
+      default = !config.services.graphical-desktop.enable;
+      defaultText = literalExpression "!config.services.graphical-desktop.enable";
+      description = "Whether to disable graphical desktop features such as copy/paste and drag-and-drop.";
     };
 
     package = mkOption {
@@ -92,6 +92,15 @@ in
 
     environment.etc.vmware-tools.source = "${cfg.package}/etc/vmware-tools/*";
 
+    # Shadow the package's autostart entry to use the setuid wrapper.
+    environment.etc."xdg/autostart/vmware-user.desktop" = mkIf (!cfg.headless) {
+      source = pkgs.runCommand "vmware-user.desktop" { } ''
+        substitute ${cfg.package}/etc/xdg/autostart/vmware-user.desktop $out \
+          --replace-fail "${getExe' cfg.package "vmware-user-suid-wrapper"}" \
+            "${config.security.wrapperDir}/vmware-user-suid-wrapper"
+      '';
+    };
+
     services.xserver = mkIf (!cfg.headless) {
       modules = optionals pkgs.stdenv.hostPlatform.isx86 [ pkgs.xf86-input-vmmouse ];
 
@@ -105,7 +114,7 @@ in
       '';
 
       displayManager.sessionCommands = ''
-        ${getExe' cfg.package "vmware-user-suid-wrapper"}
+        ${config.security.wrapperDir}/vmware-user-suid-wrapper
       '';
     };
 
