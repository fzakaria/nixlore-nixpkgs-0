From: "ncguilbeault" <ncguilbeault@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/graphical-desktop: omit empty xkb options in 00-keyboard.conf
Date: Tue, 14 Jul 2026 11:06:25 +0000
Message-ID: <541764.patch.7581a2f10012@nixpkgs.nixlore.dev>
In-Reply-To: <541764@nixpkgs.nixlore.dev>
References: <541764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541764/commits/7581a2f10012eec7c29e0c87437b07494a517993
X-GitHub-Login: ncguilbeault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 261 changed string_is_safe() (systemd/systemd@812aa57d2c) so that empty strings are rejected. systemd-localed applies that check to every field parsed from /etc/X11/xorg.conf.d/00-keyboard.conf and discards the entire parsed context when any field fails, so a file containing Option "XkbVariant" "" makes localed report an empty X11Layout on org.freedesktop.locale1. Compositors that read the keymap from locale1, such as kwin_wayland --locale1 used by the SDDM greeter on Plasma 6, then fall back to the us layout, which breaks display manager logins for passwords with layout-dependent characters.

The module wrote all four Option entries unconditionally, so every system with an unset xkb variant (the default) was affected. Write only non-empty values instead; this is equivalent for the X server and sidesteps the localed regression, which is also reported upstream as systemd/systemd#43007.
---
 .../services/misc/graphical-desktop.nix       | 38 ++++++++++++++-----
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index e26050c123de..eecc757848ea 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -23,16 +23,34 @@ in
   config = lib.mkIf cfg.enable {
     environment = {
       # localectl looks into 00-keyboard.conf
-      etc."X11/xorg.conf.d/00-keyboard.conf".text = ''
-        Section "InputClass"
-          Identifier "Keyboard catchall"
-          MatchIsKeyboard "on"
-          Option "XkbModel" "${xcfg.xkb.model}"
-          Option "XkbLayout" "${xcfg.xkb.layout}"
-          Option "XkbOptions" "${xcfg.xkb.options}"
-          Option "XkbVariant" "${xcfg.xkb.variant}"
-        EndSection
-      '';
+      # Empty Option values are omitted: systemd-localed (since v261) considers them invalid and then ignores the whole file, breaking keymap discovery via org.freedesktop.locale1.
+      etc."X11/xorg.conf.d/00-keyboard.conf".text =
+        let
+          options = lib.filter (opt: opt.value != "") [
+            {
+              name = "XkbModel";
+              value = xcfg.xkb.model;
+            }
+            {
+              name = "XkbLayout";
+              value = xcfg.xkb.layout;
+            }
+            {
+              name = "XkbOptions";
+              value = xcfg.xkb.options;
+            }
+            {
+              name = "XkbVariant";
+              value = xcfg.xkb.variant;
+            }
+          ];
+        in
+        ''
+          Section "InputClass"
+            Identifier "Keyboard catchall"
+            MatchIsKeyboard "on"
+          ${lib.concatMapStrings (opt: "  Option \"${opt.name}\" \"${opt.value}\"\n") options}EndSection
+        '';
       systemPackages = with pkgs; [
         nixos-icons # needed for gnome and pantheon about dialog, nixos-manual and maybe more
         xdg-utils
