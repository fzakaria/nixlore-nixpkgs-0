From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: allow excluding more packages
Date: Sun, 07 Jun 2026 10:19:42 +0000
Message-ID: <529094.patch.6bf70454f975@nixpkgs.nixlore.dev>
In-Reply-To: <529094@nixpkgs.nixlore.dev>
References: <529094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529094/commits/6bf70454f97551aa1ca4e45aa7ce4fa23be2d7b0
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktop-managers/plasma6.nix     | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index fd4d1e409fa3..195133f3c288 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -45,7 +45,7 @@ in
     };
 
     environment.plasma6.excludePackages = mkOption {
-      description = "List of default packages to exclude from the configuration";
+      description = "List of packages to exclude from the configuration. You can use this to remove some optional parts of Plasma, and also to remove packages automatically added to support other enabled options.";
       type = types.listOf types.package;
       default = [ ];
       example = literalExpression "[ pkgs.kdePackages.elisa ]";
@@ -179,7 +179,25 @@ in
           # Since PackageKit Nix support is not there yet,
           # only install discover if flatpak or fwupd is enabled.
           discover
-        ];
+        ]
+        # Optional and hardware support features
+        ++ lib.optionals config.hardware.bluetooth.enable [
+          bluedevil
+          bluez-qt
+          pkgs.openobex
+          pkgs.obexftp
+        ]
+        ++ lib.optional config.networking.networkmanager.enable plasma-nm
+        ++ lib.optional config.services.pulseaudio.enable plasma-pa
+        ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
+        ++ lib.optional config.powerManagement.enable powerdevil
+        ++ lib.optional config.services.printing.enable print-manager
+        ++ lib.optional config.hardware.sane.enable skanpage
+        ++ lib.optional config.services.colord.enable colord-kde
+        ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
+        ++ lib.optional config.services.samba.enable kdenetwork-filesharing
+        ++ lib.optional config.services.xserver.wacom.enable wacomtablet
+        ++ lib.optional config.services.flatpak.enable flatpak-kcm;
       in
       requiredPackages
       ++ utils.removePackagesByName optionalPackages config.environment.plasma6.excludePackages
@@ -200,25 +218,7 @@ in
           ''
         )
         kio-extras-kf5
-      ]
-      # Optional and hardware support features
-      ++ lib.optionals config.hardware.bluetooth.enable [
-        bluedevil
-        bluez-qt
-        pkgs.openobex
-        pkgs.obexftp
-      ]
-      ++ lib.optional config.networking.networkmanager.enable plasma-nm
-      ++ lib.optional config.services.pulseaudio.enable plasma-pa
-      ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
-      ++ lib.optional config.powerManagement.enable powerdevil
-      ++ lib.optional config.services.printing.enable print-manager
-      ++ lib.optional config.hardware.sane.enable skanpage
-      ++ lib.optional config.services.colord.enable colord-kde
-      ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
-      ++ lib.optional config.services.samba.enable kdenetwork-filesharing
-      ++ lib.optional config.services.xserver.wacom.enable wacomtablet
-      ++ lib.optional config.services.flatpak.enable flatpak-kcm;
+      ];
 
     environment.pathsToLink = [
       # FIXME: modules should link subdirs of `/share` rather than relying on this
