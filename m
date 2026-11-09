From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cinnamon: register cinnamon packages for dbus
Date: Mon, 09 Nov 2026 14:49:55 +0000
Message-ID: <585512.patch.ce0fa9f7e21b@nixpkgs.nixlore.dev>
In-Reply-To: <585512@nixpkgs.nixlore.dev>
References: <585512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585512/commits/ce0fa9f7e21b67be1be60cd18ae574b6f912d91f
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS/nixpkgs#573943 stops the dbus daemons from searching the system
profile, so dbus files only reach them through services.dbus.packages.

Share the package lists between environment.systemPackages and
services.dbus.packages, so the two stay consistent.
Adding a package without dbus files is harmless.

nixosTests.cinnamon-wayland passes. nixosTests.cinnamon times out in the
slick-greeter subtest, but it fails the same way on nixos-unstable
without this change.
---
 .../x11/desktop-managers/cinnamon.nix         | 195 +++++++++---------
 1 file changed, 98 insertions(+), 97 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 12d69e2e2c0a..32f7e1f30bf8 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -19,6 +19,99 @@ let
   };
 
   notExcluded = pkg: utils.disablePackageByName pkg config.environment.cinnamon.excludePackages;
+
+  cinnamonPackages =
+    with pkgs;
+    (
+      [
+        # Teach nemo-desktop how to launch file browser.
+        # https://github.com/linuxmint/nemo/blob/6.4.0/src/nemo-desktop-application.c#L398
+        (writeTextFile {
+          name = "x-cinnamon-mimeapps";
+          destination = "/share/applications/x-cinnamon-mimeapps.list";
+          text = ''
+            [Default Applications]
+            inode/directory=nemo.desktop
+          '';
+        })
+
+        desktop-file-utils
+
+        # common-files
+        cinnamon
+        cinnamon-session
+        cinnamon-desktop
+        cinnamon-menus
+        cinnamon-translations
+
+        # utils needed by some scripts
+        inxi
+        killall
+
+        # session requirements
+        cinnamon-screensaver
+        # cinnamon-killer-daemon: provided by cinnamon
+        networkmanagerapplet # session requirement - also nm-applet not needed
+
+        # packages
+        nemo-with-extensions
+        gnome-online-accounts-gtk
+        cinnamon-control-center
+        cinnamon-settings-daemon
+        libgnomekbd
+
+        # theme
+        adwaita-icon-theme
+        gnome-themes-extra
+        gtk3.out
+
+        # other
+        glib # for gsettings
+        xdg-user-dirs
+      ]
+      ++ utils.removePackagesByName [
+        # accessibility
+        onboard
+
+        # theme
+        sound-theme-freedesktop
+        nixos-artwork.wallpapers.simple-dark-gray
+        mint-artwork
+        mint-cursor-themes
+        mint-l-icons
+        mint-l-theme
+        mint-themes
+        mint-x-icons
+        mint-y-icons
+        xapp # provides some xapp-* icons
+        xapp-symbolic-icons
+        xdg-user-dirs-gtk
+      ] config.environment.cinnamon.excludePackages
+    );
+
+  cinnamonAppsPackages =
+    with pkgs;
+    utils.removePackagesByName [
+      # cinnamon team apps
+      bulky
+      warpinator
+
+      # cinnamon xapp
+      xepub
+      xviewer
+      xreader
+      xed-editor
+      pix
+      superlight
+
+      # external apps shipped with linux-mint
+      celluloid
+      gnome-calculator
+      gnome-calendar
+      gnome-screenshot
+      file-roller
+      gucharmap
+    ] config.environment.cinnamon.excludePackages;
 in
 
 {
@@ -116,12 +209,7 @@ in
         enablePkexecWrapper = lib.mkDefault true;
       };
       services.accounts-daemon.enable = true;
-      services.dbus.packages = with pkgs; [
-        cinnamon
-        cinnamon-screensaver
-        nemo-with-extensions
-        xapp
-      ];
+      services.dbus.packages = cinnamonPackages;
       systemd.packages =
         with pkgs;
         [
@@ -161,74 +249,7 @@ in
         cinnamon-screensaver = { };
       };
 
-      environment.systemPackages =
-        with pkgs;
-        (
-          [
-            # Teach nemo-desktop how to launch file browser.
-            # https://github.com/linuxmint/nemo/blob/6.4.0/src/nemo-desktop-application.c#L398
-            (writeTextFile {
-              name = "x-cinnamon-mimeapps";
-              destination = "/share/applications/x-cinnamon-mimeapps.list";
-              text = ''
-                [Default Applications]
-                inode/directory=nemo.desktop
-              '';
-            })
-
-            desktop-file-utils
-
-            # common-files
-            cinnamon
-            cinnamon-session
-            cinnamon-desktop
-            cinnamon-menus
-            cinnamon-translations
-
-            # utils needed by some scripts
-            inxi
-            killall
-
-            # session requirements
-            cinnamon-screensaver
-            # cinnamon-killer-daemon: provided by cinnamon
-            networkmanagerapplet # session requirement - also nm-applet not needed
-
-            # packages
-            nemo-with-extensions
-            gnome-online-accounts-gtk
-            cinnamon-control-center
-            cinnamon-settings-daemon
-            libgnomekbd
-
-            # theme
-            adwaita-icon-theme
-            gnome-themes-extra
-            gtk3.out
-
-            # other
-            glib # for gsettings
-            xdg-user-dirs
-          ]
-          ++ utils.removePackagesByName [
-            # accessibility
-            onboard
-
-            # theme
-            sound-theme-freedesktop
-            nixos-artwork.wallpapers.simple-dark-gray
-            mint-artwork
-            mint-cursor-themes
-            mint-l-icons
-            mint-l-theme
-            mint-themes
-            mint-x-icons
-            mint-y-icons
-            xapp # provides some xapp-* icons
-            xapp-symbolic-icons
-            xdg-user-dirs-gtk
-          ] config.environment.cinnamon.excludePackages
-        );
+      environment.systemPackages = cinnamonPackages;
 
       # For printers@cinnamon.org applet
       programs.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
@@ -269,29 +290,9 @@ in
       programs.gnome-disks.enable = mkDefault (notExcluded pkgs.gnome-disk-utility);
       programs.gnome-terminal.enable = mkDefault (notExcluded pkgs.gnome-terminal);
 
-      environment.systemPackages =
-        with pkgs;
-        utils.removePackagesByName [
-          # cinnamon team apps
-          bulky
-          warpinator
-
-          # cinnamon xapp
-          xepub
-          xviewer
-          xreader
-          xed-editor
-          pix
-          superlight
-
-          # external apps shipped with linux-mint
-          celluloid
-          gnome-calculator
-          gnome-calendar
-          gnome-screenshot
-          file-roller
-          gucharmap
-        ] config.environment.cinnamon.excludePackages;
+      environment.systemPackages = cinnamonAppsPackages;
+
+      services.dbus.packages = cinnamonAppsPackages;
     })
   ];
 }
