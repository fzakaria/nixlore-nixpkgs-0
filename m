From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "nixos/plasma6: register plasma6 packages for dbus"
Date: Fri, 27 Nov 2026 11:58:25 +0000
Message-ID: <594071.patch.223c984e99e3@nixpkgs.nixlore.dev>
In-Reply-To: <594071@nixpkgs.nixlore.dev>
References: <594071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594071/commits/223c984e99e378a66d3ba982fa7366d9395ee3c1
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 419f0e5bf73c49b9a54305acb14482a7863192bb.
---
 .../services/desktop-managers/plasma6.nix     | 309 +++++++++---------
 1 file changed, 153 insertions(+), 156 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 8fa1eb2ffaab..81a9f87f4b2c 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -22,160 +22,6 @@ let
     # will be rebuilt automatically
     rm -fv "''${XDG_CACHE_HOME:-$HOME/.cache}/ksycoca"*
   '';
-
-  plasmaPackages =
-    with kdePackages;
-    let
-      requiredPackages = [
-        qtwayland # Hack? To make everything run on Wayland
-        qtsvg # Needed to render SVG icons
-
-        # Frameworks with globally loadable bits
-        frameworkintegration # provides Qt plugin
-        kauth # provides helper service
-        kcoreaddons # provides extra mime type info
-        kded # provides helper service
-        kfilemetadata # provides Qt plugins
-        kguiaddons # provides geo URL handlers
-        kiconthemes # provides Qt plugins
-        kimageformats # provides Qt plugins
-        qtimageformats # provides optional image formats such as .webp and .avif
-        kio # provides helper service + a bunch of other stuff
-        kio-admin # managing files as admin
-        kio-extras # stuff for MTP, AFC, etc
-        kio-fuse # fuse interface for KIO
-        knighttime # night mode switching daemon
-        kpackage # provides kpackagetool tool
-        kservice # provides kbuildsycoca6 tool
-        kunifiedpush # provides a background service and a KCM
-        kwallet # provides helper service
-        kwallet-pam # provides helper service
-        kwalletmanager # provides KCMs and stuff
-        plasma-activities # provides plasma-activities-cli tool
-        solid # provides solid-hardware6 tool
-        phonon-vlc # provides Phonon plugin
-
-        # Core Plasma parts
-        kwin
-        kscreen
-        libkscreen
-        kscreenlocker
-        kactivitymanagerd
-        kde-cli-tools
-        kglobalacceld # keyboard shortcut daemon
-        kwrited # wall message proxy, not to be confused with kwrite
-        baloo # system indexer
-        milou # search engine atop baloo
-        kdegraphics-thumbnailers # pdf etc thumbnailer
-        polkit-kde-agent-1 # polkit auth ui
-        plasma-desktop
-        plasma-workspace
-        drkonqi # crash handler
-        kde-inotify-survey # warns the user on low inotifywatch limits
-
-        # Application integration
-        libplasma # provides Kirigami platform theme
-        plasma-integration # provides Qt platform theme
-        kde-gtk-config # syncs KDE settings to GTK
-
-        # Artwork + themes
-        breeze
-        breeze-icons
-        breeze-gtk
-        ocean-sound-theme
-        pkgs.hicolor-icon-theme # fallback icons
-        qqc2-breeze-style
-        qqc2-desktop-style
-
-        # misc Plasma extras
-        kdeplasma-addons
-        pkgs.xdg-user-dirs # recommended upstream
-
-        # Plasma utilities
-        kmenuedit
-        kinfocenter
-        plasma-systemmonitor
-        ksystemstats
-        libksysguard
-        systemsettings
-        kcmutils
-      ];
-      optionalPackages = [
-        aurorae
-        plasma-browser-integration
-        plasma-workspace-wallpapers
-        konsole
-        (lib.getBin qttools) # Expose qdbus in PATH
-        ark
-        elisa
-        gwenview
-        okular
-        kate
-        ktexteditor # provides elevated actions for kate
-        khelpcenter
-        dolphin
-        baloo-widgets # baloo information in Dolphin
-        dolphin-plugins
-        spectacle
-        ffmpegthumbs
-        krdp
-        kconfig # required for xdg-terminal from xdg-utils
-        qtbase # for qtpaths which is required for xdg-mime from xdg-utils
-        # touch keyboard
-        plasma-keyboard
-        qtvirtualkeyboard # used by plasma-keyboard KCM
-
-        # experimental(?) Union theme
-        union
-      ]
-      ++ lib.optional config.networking.networkmanager.enable qrca
-      ++ lib.optionals config.hardware.sensor.iio.enable [
-        # This is required for autorotation in Plasma 6
-        qtsensors
-      ]
-      ++ lib.optionals (config.services.flatpak.enable || config.services.fwupd.enable) [
-        # Since PackageKit Nix support is not there yet,
-        # only install discover if flatpak or fwupd is enabled.
-        discover
-      ];
-    in
-    requiredPackages
-    ++ utils.removePackagesByName optionalPackages config.environment.plasma6.excludePackages
-    ++ lib.optionals config.services.desktopManager.plasma6.enableQt5Integration [
-      breeze.qt5
-      plasma-integration.qt5
-      kwayland-integration
-      (
-        # Only symlink the KIO plugins, so we don't accidentally pull any services
-        # like KCMs or kcookiejar
-        let
-          kioPluginPath = "${pkgs.libsForQt5.qtbase.qtPluginPrefix}/kf5/kio";
-          inherit (pkgs.libsForQt5.__internalKF5) kio;
-        in
-        pkgs.runCommand "kio5-plugins-only" { } ''
-          mkdir -p $out/${kioPluginPath}
-          ln -s ${kio}/${kioPluginPath}/* $out/${kioPluginPath}
-        ''
-      )
-      kio-extras-kf5
-    ]
-    # Optional and hardware support features
-    ++ lib.optionals config.hardware.bluetooth.enable [
-      bluedevil
-      bluez-qt
-      pkgs.openobex
-      pkgs.obexftp
-    ]
-    ++ lib.optional config.networking.networkmanager.enable plasma-nm
-    ++ lib.optional config.services.pulseaudio.enable plasma-pa
-    ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
-    ++ lib.optional config.powerManagement.enable powerdevil
-    ++ lib.optional config.services.printing.enable print-manager
-    ++ lib.optional config.hardware.sane.enable skanpage
-    ++ lib.optional config.services.colord.enable colord-kde
-    ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
-    ++ lib.optional config.services.samba.enable kdenetwork-filesharing
-    ++ lib.optional config.services.flatpak.enable flatpak-kcm;
 in
 {
   options = {
@@ -224,8 +70,159 @@ in
   config = mkIf cfg.enable {
     qt.enable = true;
     programs.xwayland.enable = true;
-    environment.systemPackages = plasmaPackages;
-    services.dbus.packages = plasmaPackages;
+    environment.systemPackages =
+      with kdePackages;
+      let
+        requiredPackages = [
+          qtwayland # Hack? To make everything run on Wayland
+          qtsvg # Needed to render SVG icons
+
+          # Frameworks with globally loadable bits
+          frameworkintegration # provides Qt plugin
+          kauth # provides helper service
+          kcoreaddons # provides extra mime type info
+          kded # provides helper service
+          kfilemetadata # provides Qt plugins
+          kguiaddons # provides geo URL handlers
+          kiconthemes # provides Qt plugins
+          kimageformats # provides Qt plugins
+          qtimageformats # provides optional image formats such as .webp and .avif
+          kio # provides helper service + a bunch of other stuff
+          kio-admin # managing files as admin
+          kio-extras # stuff for MTP, AFC, etc
+          kio-fuse # fuse interface for KIO
+          knighttime # night mode switching daemon
+          kpackage # provides kpackagetool tool
+          kservice # provides kbuildsycoca6 tool
+          kunifiedpush # provides a background service and a KCM
+          kwallet # provides helper service
+          kwallet-pam # provides helper service
+          kwalletmanager # provides KCMs and stuff
+          plasma-activities # provides plasma-activities-cli tool
+          solid # provides solid-hardware6 tool
+          phonon-vlc # provides Phonon plugin
+
+          # Core Plasma parts
+          kwin
+          kscreen
+          libkscreen
+          kscreenlocker
+          kactivitymanagerd
+          kde-cli-tools
+          kglobalacceld # keyboard shortcut daemon
+          kwrited # wall message proxy, not to be confused with kwrite
+          baloo # system indexer
+          milou # search engine atop baloo
+          kdegraphics-thumbnailers # pdf etc thumbnailer
+          polkit-kde-agent-1 # polkit auth ui
+          plasma-desktop
+          plasma-workspace
+          drkonqi # crash handler
+          kde-inotify-survey # warns the user on low inotifywatch limits
+
+          # Application integration
+          libplasma # provides Kirigami platform theme
+          plasma-integration # provides Qt platform theme
+          kde-gtk-config # syncs KDE settings to GTK
+
+          # Artwork + themes
+          breeze
+          breeze-icons
+          breeze-gtk
+          ocean-sound-theme
+          pkgs.hicolor-icon-theme # fallback icons
+          qqc2-breeze-style
+          qqc2-desktop-style
+
+          # misc Plasma extras
+          kdeplasma-addons
+          pkgs.xdg-user-dirs # recommended upstream
+
+          # Plasma utilities
+          kmenuedit
+          kinfocenter
+          plasma-systemmonitor
+          ksystemstats
+          libksysguard
+          systemsettings
+          kcmutils
+        ];
+        optionalPackages = [
+          aurorae
+          plasma-browser-integration
+          plasma-workspace-wallpapers
+          konsole
+          (lib.getBin qttools) # Expose qdbus in PATH
+          ark
+          elisa
+          gwenview
+          okular
+          kate
+          ktexteditor # provides elevated actions for kate
+          khelpcenter
+          dolphin
+          baloo-widgets # baloo information in Dolphin
+          dolphin-plugins
+          spectacle
+          ffmpegthumbs
+          krdp
+          kconfig # required for xdg-terminal from xdg-utils
+          qtbase # for qtpaths which is required for xdg-mime from xdg-utils
+          # touch keyboard
+          plasma-keyboard
+          qtvirtualkeyboard # used by plasma-keyboard KCM
+
+          # experimental(?) Union theme
+          union
+        ]
+        ++ lib.optional config.networking.networkmanager.enable qrca
+        ++ lib.optionals config.hardware.sensor.iio.enable [
+          # This is required for autorotation in Plasma 6
+          qtsensors
+        ]
+        ++ lib.optionals (config.services.flatpak.enable || config.services.fwupd.enable) [
+          # Since PackageKit Nix support is not there yet,
+          # only install discover if flatpak or fwupd is enabled.
+          discover
+        ];
+      in
+      requiredPackages
+      ++ utils.removePackagesByName optionalPackages config.environment.plasma6.excludePackages
+      ++ lib.optionals config.services.desktopManager.plasma6.enableQt5Integration [
+        breeze.qt5
+        plasma-integration.qt5
+        kwayland-integration
+        (
+          # Only symlink the KIO plugins, so we don't accidentally pull any services
+          # like KCMs or kcookiejar
+          let
+            kioPluginPath = "${pkgs.libsForQt5.qtbase.qtPluginPrefix}/kf5/kio";
+            inherit (pkgs.libsForQt5.__internalKF5) kio;
+          in
+          pkgs.runCommand "kio5-plugins-only" { } ''
+            mkdir -p $out/${kioPluginPath}
+            ln -s ${kio}/${kioPluginPath}/* $out/${kioPluginPath}
+          ''
+        )
+        kio-extras-kf5
+      ]
+      # Optional and hardware support features
+      ++ lib.optionals config.hardware.bluetooth.enable [
+        bluedevil
+        bluez-qt
+        pkgs.openobex
+        pkgs.obexftp
+      ]
+      ++ lib.optional config.networking.networkmanager.enable plasma-nm
+      ++ lib.optional config.services.pulseaudio.enable plasma-pa
+      ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
+      ++ lib.optional config.powerManagement.enable powerdevil
+      ++ lib.optional config.services.printing.enable print-manager
+      ++ lib.optional config.hardware.sane.enable skanpage
+      ++ lib.optional config.services.colord.enable colord-kde
+      ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
+      ++ lib.optional config.services.samba.enable kdenetwork-filesharing
+      ++ lib.optional config.services.flatpak.enable flatpak-kcm;
 
     environment.pathsToLink = [
       # FIXME: modules should link subdirs of `/share` rather than relying on this
