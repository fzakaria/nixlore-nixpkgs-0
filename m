From: "Evan" <evanev7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/graphical-desktop: remove empty X11 keyboard options from conf
Date: Sat, 11 Jul 2026 19:03:05 +0000
Message-ID: <540827.patch.b7ac7ee02aa1@nixpkgs.nixlore.dev>
In-Reply-To: <540827@nixpkgs.nixlore.dev>
References: <540827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540827/commits/b7ac7ee02aa1aa3512c4f57b509500e71c2fc483
X-GitHub-Login: Evanev7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-loacled 261 string_is_safe fails "", rejecting nixos
X11/00-keyboard.conf. this causes keyboard layouts to failover to
defaults on KDE Plasma 6.7.

apply test improvement suggestion

Co-authored-by: haansn08 <stefan@kikeriki.at>
---
 .../services/misc/graphical-desktop.nix       | 43 +++++++++++--------
 nixos/tests/keymap.nix                        |  4 ++
 2 files changed, 30 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index e26050c123de..ede5823b7d70 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -21,23 +21,32 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    environment = {
-      # localectl looks into 00-keyboard.conf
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
-      systemPackages = with pkgs; [
-        nixos-icons # needed for gnome and pantheon about dialog, nixos-manual and maybe more
-        xdg-utils
-      ];
-    };
+    environment =
+      let
+        inherit (xcfg) xkb;
+        optionLines = lib.concatMapAttrsStringSep "\n" (key: val: ''Option "${key}" "${val}"'') (
+          lib.filterAttrs (_: val: val != "") {
+            XkbModel = xkb.model;
+            XkbLayout = xkb.layout;
+            XkbOptions = xkb.options;
+            XkbVariant = xkb.variant;
+          }
+        );
+      in
+      {
+        # localectl looks into 00-keyboard.conf
+        etc."X11/xorg.conf.d/00-keyboard.conf".text = ''
+          Section "InputClass"
+            Identifier "Keyboard catchall"
+            MatchIsKeyboard "on"
+            ${optionLines}
+          EndSection
+        '';
+        systemPackages = with pkgs; [
+          nixos-icons # needed for gnome and pantheon about dialog, nixos-manual and maybe more
+          xdg-utils
+        ];
+      };
 
     fonts.enableDefaultPackages = lib.mkDefault true;
 
diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index 55c08a004a4e..84585b5d1e9a 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -93,6 +93,10 @@ let
 
         machine.wait_for_x()
 
+        with subtest("X11 layout is reported by localectl"):
+            status, stdout = machine.execute("localectl")
+            t.assertIn("X11 Layout: ${extraConfig.services.xserver.xkb.layout}", stdout)
+
         for test_case_name, test_data in tests.items():
             for keymap_env_name, command in keymap_environments.items():
                 with subtest(f"{test_case_name} - {keymap_env_name}"):
