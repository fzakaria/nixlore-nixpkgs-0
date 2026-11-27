From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "nixos/cinnamon: register cinnamon packages for dbus"
Date: Fri, 27 Nov 2026 11:58:26 +0000
Message-ID: <594071.patch.cb3780ec6f58@nixpkgs.nixlore.dev>
In-Reply-To: <594071@nixpkgs.nixlore.dev>
References: <594071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594071/commits/cb3780ec6f589956121a15205f88cd0065f2d495
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ce0fa9f7e21b67be1be60cd18ae574b6f912d91f.
---
 .../x11/desktop-managers/cinnamon.nix         | 195 +++++++++---------
 1 file changed, 97 insertions(+), 98 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 32f7e1f30bf8..12d69e2e2c0a 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -19,99 +19,6 @@ let
   };
 
   notExcluded = pkg: utils.disablePackageByName pkg config.environment.cinnamon.excludePackages;
-
-  cinnamonPackages =
-    with pkgs;
-    (
-      [
-        # Teach nemo-desktop how to launch file browser.
-        # https://github.com/linuxmint/nemo/blob/6.4.0/src/nemo-desktop-application.c#L398
-        (writeTextFile {
-          name = "x-cinnamon-mimeapps";
-          destination = "/share/applications/x-cinnamon-mimeapps.list";
-          text = ''
-            [Default Applications]
-            inode/directory=nemo.desktop
-          '';
-        })
-
-        desktop-file-utils
-
-        # common-files
-        cinnamon
-        cinnamon-session
-        cinnamon-desktop
-        cinnamon-menus
-        cinnamon-translations
-
-        # utils needed by some scripts
-        inxi
-        killall
-
-        # session requirements
-        cinnamon-screensaver
-        # cinnamon-killer-daemon: provided by cinnamon
-        networkmanagerapplet # session requirement - also nm-applet not needed
-
-        # packages
-        nemo-with-extensions
-        gnome-online-accounts-gtk
-        cinnamon-control-center
-        cinnamon-settings-daemon
-        libgnomekbd
-
-        # theme
-        adwaita-icon-theme
-        gnome-themes-extra
-        gtk3.out
-
-        # other
-        glib # for gsettings
-        xdg-user-dirs
-      ]
-      ++ utils.removePackagesByName [
-        # accessibility
-        onboard
-
-        # theme
-        sound-theme-freedesktop
-        nixos-artwork.wallpapers.simple-dark-gray
-        mint-artwork
-        mint-cursor-themes
-        mint-l-icons
-        mint-l-theme
-        mint-themes
-        mint-x-icons
-        mint-y-icons
-        xapp # provides some xapp-* icons
-        xapp-symbolic-icons
-        xdg-user-dirs-gtk
-      ] config.environment.cinnamon.excludePackages
-    );
-
-  cinnamonAppsPackages =
-    with pkgs;
-    utils.removePackagesByName [
-      # cinnamon team apps
-      bulky
-      warpinator
-
-      # cinnamon xapp
-      xepub
-      xviewer
-      xreader
-      xed-editor
-      pix
-      superlight
-
-      # external apps shipped with linux-mint
-      celluloid
-      gnome-calculator
-      gnome-calendar
-      gnome-screenshot
-      file-roller
-      gucharmap
-    ] config.environment.cinnamon.excludePackages;
 in
 
 {
@@ -209,7 +116,12 @@ in
         enablePkexecWrapper = lib.mkDefault true;
       };
       services.accounts-daemon.enable = true;
-      services.dbus.packages = cinnamonPackages;
+      services.dbus.packages = with pkgs; [
+        cinnamon
+        cinnamon-screensaver
+        nemo-with-extensions
+        xapp
+      ];
       systemd.packages =
         with pkgs;
         [
@@ -249,7 +161,74 @@ in
         cinnamon-screensaver = { };
       };
 
-      environment.systemPackages = cinnamonPackages;
+      environment.systemPackages =
+        with pkgs;
+        (
+          [
+            # Teach nemo-desktop how to launch file browser.
+            # https://github.com/linuxmint/nemo/blob/6.4.0/src/nemo-desktop-application.c#L398
+            (writeTextFile {
+              name = "x-cinnamon-mimeapps";
+              destination = "/share/applications/x-cinnamon-mimeapps.list";
+              text = ''
+                [Default Applications]
+                inode/directory=nemo.desktop
+              '';
+            })
+
+            desktop-file-utils
+
+            # common-files
+            cinnamon
+            cinnamon-session
+            cinnamon-desktop
+            cinnamon-menus
+            cinnamon-translations
+
+            # utils needed by some scripts
+            inxi
+            killall
+
+            # session requirements
+            cinnamon-screensaver
+            # cinnamon-killer-daemon: provided by cinnamon
+            networkmanagerapplet # session requirement - also nm-applet not needed
+
+            # packages
+            nemo-with-extensions
+            gnome-online-accounts-gtk
+            cinnamon-control-center
+            cinnamon-settings-daemon
+            libgnomekbd
+
+            # theme
+            adwaita-icon-theme
+            gnome-themes-extra
+            gtk3.out
+
+            # other
+            glib # for gsettings
+            xdg-user-dirs
+          ]
+          ++ utils.removePackagesByName [
+            # accessibility
+            onboard
+
+            # theme
+            sound-theme-freedesktop
+            nixos-artwork.wallpapers.simple-dark-gray
+            mint-artwork
+            mint-cursor-themes
+            mint-l-icons
+            mint-l-theme
+            mint-themes
+            mint-x-icons
+            mint-y-icons
+            xapp # provides some xapp-* icons
+            xapp-symbolic-icons
+            xdg-user-dirs-gtk
+          ] config.environment.cinnamon.excludePackages
+        );
 
       # For printers@cinnamon.org applet
       programs.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
@@ -290,9 +269,29 @@ in
       programs.gnome-disks.enable = mkDefault (notExcluded pkgs.gnome-disk-utility);
       programs.gnome-terminal.enable = mkDefault (notExcluded pkgs.gnome-terminal);
 
-      environment.systemPackages = cinnamonAppsPackages;
-
-      services.dbus.packages = cinnamonAppsPackages;
+      environment.systemPackages =
+        with pkgs;
+        utils.removePackagesByName [
+          # cinnamon team apps
+          bulky
+          warpinator
+
+          # cinnamon xapp
+          xepub
+          xviewer
+          xreader
+          xed-editor
+          pix
+          superlight
+
+          # external apps shipped with linux-mint
+          celluloid
+          gnome-calculator
+          gnome-calendar
+          gnome-screenshot
+          file-roller
+          gucharmap
+        ] config.environment.cinnamon.excludePackages;
     })
   ];
 }
