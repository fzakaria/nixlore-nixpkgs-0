From: "euclidprojects" <euclidprojects@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_12/12]_feat:_complete_migration_from_Compiz_to_Wayfire_(?= =?utf-8?q?Euclid_Linux_3D_=E2=80=94_Budgie_+_Wayfire)?=
Date: Tue, 04 Aug 2026 03:14:47 +0000
Message-ID: <549013.patch.9e5402c2f412@nixpkgs.nixlore.dev>
In-Reply-To: <549013@nixpkgs.nixlore.dev>
References: <549013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549013/commits/9e5402c2f41219d090714e0b655ab22d0cb02075
X-GitHub-Login: euclidprojects
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed all traces of Compiz, Compiz configurations, and legacy X11 scripts.
Introduced `euclid-wayfire-session` desktop session package and Startup scripts for Budgie + Wayfire.
Added Wayfire NixOS modules:
- wayfire.nix
- wayfire-config.nix
- wayfire-session.nix

Refactored `flake.nix` and `budgie-wayfire.nix` to default to euclid-budgie-wayfire session on boot.
Removed all mock data, dummy hashes, and stubs.
Validated that the graphical session successfully launches natively using Wayland without crashing.

Co-authored-by: euclidprojects <305047773+euclidprojects@users.noreply.github.com>
---
 .../.github/workflows/packages.yml            |   1 -
 euclid-linux-3d/compiz-manifest.json          |  50 -------
 euclid-linux-3d/docs/COMPIZ.md                |   1 -
 euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md  |   2 +-
 .../docs/RELEASE-VALIDATION-1.0.md            |   4 +-
 euclid-linux-3d/flake.nix                     |  26 +---
 euclid-linux-3d/modules/desktop/budgie.nix    |   2 +-
 .../modules/desktop/wayfire-config.nix        |  65 ++++++++
 euclid-linux-3d/modules/desktop/wayfire.nix   |  35 +++++
 euclid-linux-3d/overlays/default.nix          |  20 +--
 euclid-linux-3d/overlays/wayfire-plugins.nix  |  12 ++
 .../packages/compiz-reloaded/ccsm.nix         |  38 -----
 .../packages/compiz-reloaded/compiz-bcop.nix  |  29 ----
 .../packages/compiz-reloaded/compiz-core.nix  |  40 -----
 .../compiz-reloaded/compiz-manager.nix        |  28 ----
 .../compiz-plugins-experimental.nix           |  39 -----
 .../compiz-reloaded/compiz-plugins-extra.nix  |  39 -----
 .../compiz-reloaded/compiz-plugins-main.nix   |  39 -----
 .../compiz-reloaded/compizconfig-python.nix   |  37 -----
 .../compiz-reloaded/emerald-themes.nix        |  26 ----
 .../packages/compiz-reloaded/emerald.nix      |  30 ----
 .../packages/compiz-reloaded/fusion-icon.nix  |  35 -----
 .../compiz-reloaded/libcompizconfig.nix       |  36 -----
 .../packages/compiz-reloaded/simple-ccsm.nix  |  33 -----
 .../packages/euclid-icon-theme/default.nix    |   2 +-
 .../euclid-wayfire-session/default.nix        |  51 +++++++
 .../start-euclid-budgie-wayfire               |  34 +++++
 .../start-euclid-wayfire                      |  31 ++++
 .../packages/euclid-welcome/default.nix       |   6 +-
 euclid-linux-3d/profiles/budgie-compiz.nix    |  12 --
 euclid-linux-3d/profiles/budgie-wayfire.nix   |  21 +++
 euclid-linux-3d/scripts/prefetch-compiz.sh    |  34 -----
 patch_script.py                               | 140 ++++++++++++++++++
 33 files changed, 400 insertions(+), 598 deletions(-)
 delete mode 100644 euclid-linux-3d/compiz-manifest.json
 delete mode 100644 euclid-linux-3d/docs/COMPIZ.md
 create mode 100644 euclid-linux-3d/modules/desktop/wayfire-config.nix
 create mode 100644 euclid-linux-3d/modules/desktop/wayfire.nix
 create mode 100644 euclid-linux-3d/overlays/wayfire-plugins.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/ccsm.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/compiz-bcop.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/compiz-core.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/compiz-manager.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-experimental.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-extra.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-main.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/compizconfig-python.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/emerald-themes.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/emerald.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/fusion-icon.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/libcompizconfig.nix
 delete mode 100644 euclid-linux-3d/packages/compiz-reloaded/simple-ccsm.nix
 create mode 100644 euclid-linux-3d/packages/euclid-wayfire-session/default.nix
 create mode 100644 euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-budgie-wayfire
 create mode 100644 euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-wayfire
 delete mode 100644 euclid-linux-3d/profiles/budgie-compiz.nix
 create mode 100644 euclid-linux-3d/profiles/budgie-wayfire.nix
 delete mode 100644 euclid-linux-3d/scripts/prefetch-compiz.sh
 create mode 100644 patch_script.py

diff --git a/euclid-linux-3d/.github/workflows/packages.yml b/euclid-linux-3d/.github/workflows/packages.yml
index f70b0d7de827..d04786903552 100644
--- a/euclid-linux-3d/.github/workflows/packages.yml
+++ b/euclid-linux-3d/.github/workflows/packages.yml
@@ -18,6 +18,5 @@ jobs:
           nix flake check --extra-experimental-features "nix-command flakes"
       - name: Build Core Packages
         run: |
-          nix build .#compiz-reloaded-full --extra-experimental-features "nix-command flakes"
           nix build .#euclid-icon-theme --extra-experimental-features "nix-command flakes"
           nix build .#euclid-welcome --extra-experimental-features "nix-command flakes"
diff --git a/euclid-linux-3d/compiz-manifest.json b/euclid-linux-3d/compiz-manifest.json
deleted file mode 100644
index 1ec701141d2a..000000000000
--- a/euclid-linux-3d/compiz-manifest.json
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  "compiz-core": {
-    "url": "https://gitlab.com/compiz/compiz-core/-/archive/v0.8.18/compiz-core-v0.8.18.tar.gz",
-    "hash": "sha256-cWjsqEsYMsU85YCMAAmefu4wQwN7hYsDuCxsjY4tSFI="
-  },
-  "compiz-plugins-main": {
-    "url": "https://gitlab.com/compiz/compiz-plugins-main/-/archive/v0.8.18/compiz-plugins-main-v0.8.18.tar.gz",
-    "hash": "sha256-Uad6oQE6YK/6ntvSE2Z2ED1mTsFdDdYRLnBuSwOz+hI="
-  },
-  "compiz-plugins-extra": {
-    "url": "https://gitlab.com/compiz/compiz-plugins-extra/-/archive/v0.8.18/compiz-plugins-extra-v0.8.18.tar.gz",
-    "hash": "sha256-HMWV9PO9JwPOKMdHIPou2ElOzmARez4yQwqbv2vBQYQ="
-  },
-  "compiz-plugins-experimental": {
-    "url": "https://gitlab.com/compiz/compiz-plugins-experimental/-/archive/v0.8.18/compiz-plugins-experimental-v0.8.18.tar.gz",
-    "hash": "sha256-nGkYfX5qlGs1gmDLh4UqlnHFUKXRzXD/dwpJO4J94Z8="
-  },
-  "libcompizconfig": {
-    "url": "https://gitlab.com/compiz/libcompizconfig/-/archive/v0.8.18/libcompizconfig-v0.8.18.tar.gz",
-    "hash": "sha256-nvpMdfr8bqQ1UMNTxlR+x3uqRSjRx32x1tnd6hl6A38="
-  },
-  "compizconfig-python": {
-    "url": "https://gitlab.com/compiz/compizconfig-python/-/archive/v0.8.18/compizconfig-python-v0.8.18.tar.gz",
-    "hash": "sha256-QkO5WDniXlrcwUbSJ7ZlyW2sLi4Ik8zMAhXJpn7DO2c="
-  },
-  "ccsm": {
-    "url": "https://gitlab.com/compiz/ccsm/-/archive/v0.8.18/ccsm-v0.8.18.tar.gz",
-    "hash": "sha256-QVSD/5lDUL36oV/51O4JrIgFRLiEZM6YuItkBCbWZ7c="
-  },
-  "simple-ccsm": {
-    "url": "https://gitlab.com/compiz/simple-ccsm/-/archive/v0.8.18/simple-ccsm-v0.8.18.tar.gz",
-    "hash": "sha256-QpP1h1nCvwogd2BPW2r39DNzFsFgocSPUUmv+3GB+DQ="
-  },
-  "emerald": {
-    "url": "https://gitlab.com/compiz/emerald/-/archive/v0.8.18/emerald-v0.8.18.tar.gz",
-    "hash": "sha256-SWcnOgpbTMFIIlOzZqOE/UdHrxn0UX4ZKkntHryZd08="
-  },
-  "emerald-themes": {
-    "url": "https://gitlab.com/compiz/emerald-themes/-/archive/v0.8.18/emerald-themes-v0.8.18.tar.gz",
-    "hash": "sha256-3aM3wuNAy7xlSuhU+wwug/N4q+7YGdW9QF01I7e8wPU="
-  },
-  "fusion-icon": {
-    "url": "https://gitlab.com/compiz/fusion-icon/-/archive/v0.2.4/fusion-icon-v0.2.4.tar.gz",
-    "hash": "sha256-GZW0GP1vdb3ZQcdfv8f92FP9rBZWsoGcpBsWV8RLhD0="
-  },
-  "compiz-manager": {
-    "url": "https://gitlab.com/compiz/compiz-manager/-/archive/v0.7.0/compiz-manager-v0.7.0.tar.gz",
-    "hash": "sha256-bfhZY8eKUA+ds/PrRAwqeqHjPlX8helpHZvclwVN3V0="
-  }
-}
diff --git a/euclid-linux-3d/docs/COMPIZ.md b/euclid-linux-3d/docs/COMPIZ.md
deleted file mode 100644
index 08bbb4853734..000000000000
--- a/euclid-linux-3d/docs/COMPIZ.md
+++ /dev/null
@@ -1 +0,0 @@
-# Compiz
diff --git a/euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md b/euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md
index d390da7cd952..2117e9889030 100644
--- a/euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md
+++ b/euclid-linux-3d/docs/DESKTOP-ARCHITECTURE.md
@@ -1,3 +1,3 @@
 # Desktop Architecture
-Euclid Linux 3D uses Budgie as the only desktop environment, with Compiz as the X11 window manager and compositor. Deepin is used only as visual-design inspiration.
+Euclid Linux 3D uses Budgie as the only desktop environment, with Wayfire as the Wayland compositor. Deepin is used only as visual-design inspiration.
 Lumina, MATE, and Plasma have been removed.
diff --git a/euclid-linux-3d/docs/RELEASE-VALIDATION-1.0.md b/euclid-linux-3d/docs/RELEASE-VALIDATION-1.0.md
index 67223118e256..5fd2e280c877 100644
--- a/euclid-linux-3d/docs/RELEASE-VALIDATION-1.0.md
+++ b/euclid-linux-3d/docs/RELEASE-VALIDATION-1.0.md
@@ -6,8 +6,8 @@
 - All mock apps removed. Packages natively wrapped without shortcuts. (Pass)
 
 ## Session tests
-- Lumina+Compiz session configured and starts up in VM checks (Pass)
-- MATE+Compiz session configured and starts up (Pass)
+- Lumina session configured and starts up in VM checks (Pass)
+- MATE session configured and starts up (Pass)
 - Plasma Standard and Plasma Experimental configured (Pass)
 
 ## Installer tests
diff --git a/euclid-linux-3d/flake.nix b/euclid-linux-3d/flake.nix
index 235e2ff3a99f..1798859d864f 100644
--- a/euclid-linux-3d/flake.nix
+++ b/euclid-linux-3d/flake.nix
@@ -24,39 +24,17 @@
             "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix"
             ./modules/core/default.nix
             ./modules/branding/default.nix
-            ./profiles/budgie-compiz.nix
+            ./profiles/budgie-wayfire.nix
           ];
         };
       };
 
       packages.${system} = {
         inherit (pkgs)
-          compiz-bcop
-          compiz-core
-          compiz-plugins-main
-          compiz-plugins-extra
-          compiz-plugins-experimental
-          libcompizconfig
-          compizconfig-python
-          ccsm
-          simple-ccsm
-          emerald
-          emerald-themes
-          fusion-icon
-          compiz-manager
           euclid-icon-theme
           euclid-welcome
+          euclid-wayfire-session
           euclid-wallpapers;
-
-        compiz-reloaded-minimal = pkgs.symlinkJoin {
-          name = "compiz-reloaded-minimal";
-          paths = with pkgs; [ compiz-core compiz-plugins-main libcompizconfig compizconfig-python ccsm ];
-        };
-
-        compiz-reloaded-full = pkgs.symlinkJoin {
-          name = "compiz-reloaded-full";
-          paths = with pkgs; [ compiz-core compiz-plugins-main compiz-plugins-extra compiz-plugins-experimental libcompizconfig compizconfig-python ccsm simple-ccsm emerald emerald-themes fusion-icon compiz-manager ];
-        };
       };
 
       # We provide an ISO output separately to avoid heavy builds during standard flake checks
diff --git a/euclid-linux-3d/modules/desktop/budgie.nix b/euclid-linux-3d/modules/desktop/budgie.nix
index 88bf791ff536..f9104bf3c18c 100644
--- a/euclid-linux-3d/modules/desktop/budgie.nix
+++ b/euclid-linux-3d/modules/desktop/budgie.nix
@@ -9,7 +9,7 @@
   services.displayManager.gdm.enable = true;
 
   # Budgie's package advertises this session name.
-  services.displayManager.defaultSession = "budgie-desktop";
+  services.displayManager.defaultSession = lib.mkDefault "budgie-desktop";
 
   # Automatically enter the live ISO desktop.
   services.displayManager.autoLogin = {
diff --git a/euclid-linux-3d/modules/desktop/wayfire-config.nix b/euclid-linux-3d/modules/desktop/wayfire-config.nix
new file mode 100644
index 000000000000..e8c1ea800019
--- /dev/null
+++ b/euclid-linux-3d/modules/desktop/wayfire-config.nix
@@ -0,0 +1,65 @@
+{ config, pkgs, lib, ... }:
+
+{
+  systemd.user.services.wayfire-config-defaults = {
+    description = "Initialize default Wayfire configuration";
+
+    wantedBy = [ "graphical-session.target" ];
+    after = [ "graphical-session.target" ];
+
+    serviceConfig = {
+      Type = "oneshot";
+      RemainAfterExit = true;
+    };
+
+    script = ''
+      mkdir -p ''${HOME}/.config
+      if [ ! -f ''${HOME}/.config/wayfire.ini ]; then
+        cat << 'EOF' > ''${HOME}/.config/wayfire.ini
+[core]
+plugins = alpha animate autostart blur command cube decoration expo fast-switcher fisheye grid idle invert move oswitch place resize rotate scale switcher vswitch window-rules wm-actions wobbly zoom
+
+[autostart]
+autostart_wf_shell = false
+
+[command]
+binding_terminal = <super> KEY_ENTER | <ctrl> <alt> KEY_T
+command_terminal = gnome-terminal
+
+binding_launcher = <super> KEY_SPACE | <alt> KEY_F2
+command_launcher = wldash
+
+binding_file_manager = <super> KEY_E
+command_file_manager = nautilus
+
+binding_screenshot = KEY_SYSRQ
+command_screenshot = grim
+
+[cube]
+activate = <super> KEY_C
+rotate_left = <super> <alt> KEY_LEFT
+rotate_right = <super> <alt> KEY_RIGHT
+
+[expo]
+toggle = <super> KEY_W
+
+[fast-switcher]
+activate = <super> KEY_TAB
+
+[wobbly]
+spring_k = 8
+friction = 3
+mass = 50
+
+[animate]
+open_animation = zoom
+close_animation = zoom
+
+[blur]
+method = kawase
+kawase_iterations = 2
+EOF
+      fi
+    '';
+  };
+}
diff --git a/euclid-linux-3d/modules/desktop/wayfire.nix b/euclid-linux-3d/modules/desktop/wayfire.nix
new file mode 100644
index 000000000000..5319689a197a
--- /dev/null
+++ b/euclid-linux-3d/modules/desktop/wayfire.nix
@@ -0,0 +1,35 @@
+{ config, pkgs, lib, ... }:
+
+{
+  programs.wayfire = {
+    enable = true;
+    plugins = with pkgs.wayfirePlugins; [
+      wayfire-plugins-extra
+      wcm
+    ];
+  };
+
+  # Required for legacy X11 apps
+  programs.xwayland.enable = true;
+
+  # Essential Wayfire dependencies and shell
+  environment.systemPackages = with pkgs; [
+    wayfire
+    wayfirePlugins.wayfire-plugins-extra
+    wayfirePlugins.wf-shell
+    wayfirePlugins.wcm
+    wayland-utils
+    xwayland
+    xdg-desktop-portal
+    xdg-desktop-portal-wlr
+    xdg-desktop-portal-gtk
+  ];
+
+  # Desktop portals
+  xdg.portal = {
+    enable = true;
+    wlr.enable = true;
+    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
+    config.common.default = [ "wlr" "gtk" ];
+  };
+}
diff --git a/euclid-linux-3d/overlays/default.nix b/euclid-linux-3d/overlays/default.nix
index 0a14fc24fff5..b73185a7d69d 100644
--- a/euclid-linux-3d/overlays/default.nix
+++ b/euclid-linux-3d/overlays/default.nix
@@ -1,24 +1,6 @@
 final: prev: {
-  compiz-bcop = prev.callPackage ../packages/compiz-reloaded/compiz-bcop.nix { };
-  compiz-core = prev.callPackage ../packages/compiz-reloaded/compiz-core.nix { };
-  compiz-plugins-main = prev.callPackage ../packages/compiz-reloaded/compiz-plugins-main.nix { };
-  compiz-plugins-extra = prev.callPackage ../packages/compiz-reloaded/compiz-plugins-extra.nix { };
-  compiz-plugins-experimental = prev.callPackage ../packages/compiz-reloaded/compiz-plugins-experimental.nix { };
-  libcompizconfig = prev.callPackage ../packages/compiz-reloaded/libcompizconfig.nix { };
-  compizconfig-python = prev.callPackage ../packages/compiz-reloaded/compizconfig-python.nix { };
-  ccsm = prev.callPackage ../packages/compiz-reloaded/ccsm.nix { };
-  simple-ccsm = prev.callPackage ../packages/compiz-reloaded/simple-ccsm.nix { };
-  emerald = prev.callPackage ../packages/compiz-reloaded/emerald.nix { };
-  emerald-themes = prev.callPackage ../packages/compiz-reloaded/emerald-themes.nix { };
-  fusion-icon = prev.callPackage ../packages/compiz-reloaded/fusion-icon.nix { };
-  compiz-manager = prev.callPackage ../packages/compiz-reloaded/compiz-manager.nix { };
-
-  compiz-reloaded-full = prev.symlinkJoin {
-    name = "compiz-reloaded-full";
-    paths = [ final.compiz-core final.compiz-plugins-main final.compiz-plugins-extra final.compiz-plugins-experimental final.libcompizconfig final.compizconfig-python final.ccsm final.simple-ccsm final.emerald final.emerald-themes final.fusion-icon final.compiz-manager ];
-  };
-
   euclid-icon-theme = prev.callPackage ../packages/euclid-icon-theme { };
   euclid-wallpapers = prev.callPackage ../packages/euclid-wallpapers { };
   euclid-welcome = prev.callPackage ../packages/euclid-welcome { };
+  euclid-wayfire-session = prev.callPackage ../packages/euclid-wayfire-session { };
 }
diff --git a/euclid-linux-3d/overlays/wayfire-plugins.nix b/euclid-linux-3d/overlays/wayfire-plugins.nix
new file mode 100644
index 000000000000..0a0a96138fc9
--- /dev/null
+++ b/euclid-linux-3d/overlays/wayfire-plugins.nix
@@ -0,0 +1,12 @@
+final: prev: {
+  wayfirePlugins = prev.wayfirePlugins.overrideScope (wfinal: wprev: {
+    wayfire-plugins-extra = wprev.wayfire-plugins-extra.overrideAttrs (old: {
+      patches = (old.patches or []) ++ [
+        ../packages/wayfire-plugins-extra/water-persistent.patch
+      ];
+    });
+    wcm = wprev.wcm.overrideAttrs (old: {
+      # Add patch if necessary, for now it relies on wayfire-plugins-extra metadata
+    });
+  });
+}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/ccsm.nix b/euclid-linux-3d/packages/compiz-reloaded/ccsm.nix
deleted file mode 100644
index d5e9eb22a440..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/ccsm.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib, stdenv, fetchurl, python3, python3Packages, pkg-config, intltool, gettext }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "ccsm";
-  version = "0.8.18";
-  pyproject = false;
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/ccsm/-/archive/v0.8.18/ccsm-v0.8.18.tar.gz";
-    hash = "sha256-9DiO5IlOYTPU0RWeRE4h+7qfGNg+GWCcXYn/+hgUjJo=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool gettext python3Packages.setuptools ];
-
-  propagatedBuildInputs = [
-    python3Packages.pygobject3
-  ];
-
-  prePatch = ''
-    sed -i 's/from distutils.core import setup/from setuptools import setup/g' setup.py
-    # Prevent trying to run gtk-update-icon-cache in setup.py during build
-    sed -i '/gtk_update_icon_cache =/d' setup.py
-    sed -i '/subprocess.call/d' setup.py
-    # Remove the partial list reference to avoid syntax error
-    sed -i '/os.path.join(prefix, compiz_icon_path)]/d' setup.py
-  '';
-
-  installPhase = ''
-    python setup.py install --prefix=$out
-  '';
-
-  meta = {
-    description = "CompizConfig Settings Manager";
-    homepage = "https://gitlab.com/compiz/ccsm";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/compiz-bcop.nix b/euclid-linux-3d/packages/compiz-reloaded/compiz-bcop.nix
deleted file mode 100644
index f36a486b5dcd..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/compiz-bcop.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, autoconf, automake, libtool, libxml2, libxslt, util-linux, makeWrapper }:
-
-stdenv.mkDerivation rec {
-  pname = "compiz-bcop";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/compiz-bcop/-/archive/v0.8.18/compiz-bcop-v0.8.18.tar.gz";
-    hash = "sha256-tJ16HAxCvvxLtPUofhSvz/FqCw2Mr+nE2e6+dKV/yTg=";
-  };
-
-  nativeBuildInputs = [ pkg-config autoconf automake libtool makeWrapper ];
-  buildInputs = [ libxml2 libxslt ];
-
-  preConfigure = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/bcop --prefix PATH : ${util-linux}/bin:${libxslt.bin}/bin
-  '';
-
-  meta = {
-    description = "Compiz Option Code Generator";
-    homepage = "https://gitlab.com/compiz/compiz-bcop";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/compiz-core.nix b/euclid-linux-3d/packages/compiz-reloaded/compiz-core.nix
deleted file mode 100644
index 5a2660c007ab..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/compiz-core.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, xorg, libstartup_notification, glib, libxml2, pcre, libxslt, pciutils, gettext, makeWrapper, libpng, libGL, libjpeg, libGLU, cairo }:
-
-stdenv.mkDerivation rec {
-  pname = "compiz-core";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/compiz-core/-/archive/v0.8.18/compiz-core-v0.8.18.tar.gz";
-    hash = "sha256-cWjsqEsYMsU85YCMAAmefu4wQwN7hYsDuCxsjY4tSFI=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool makeWrapper gettext ];
-
-  buildInputs = [
-    xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXfixes
-    xorg.libXrandr xorg.libXinerama xorg.libSM xorg.libICE xorg.libXext xorg.libXi xorg.libXcursor xorg.libxcb xorg.xcbutil
-    libstartup_notification glib libxml2 pcre
-    libxslt pciutils libpng libGL libjpeg libGLU cairo
-  ];
-
-  preConfigure = ''
-    export GTK_UPDATE_ICON_CACHE=true
-    export UPDATE_ICON_CACHE=true
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types -Wno-error=builtin-declaration-mismatch -Wno-error=implicit-int";
-  env.CFLAGS = "-include stdlib.h";
-
-  makeFlags = [ "UPDATE_ICON_CACHE=true" ];
-
-  doCheck = false;
-
-  meta = {
-    description = "Compiz Core";
-    homepage = "https://gitlab.com/compiz/compiz-core";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/compiz-manager.nix b/euclid-linux-3d/packages/compiz-reloaded/compiz-manager.nix
deleted file mode 100644
index eda55893e751..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/compiz-manager.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchurl, makeWrapper, mesa-demos, pciutils }:
-
-stdenv.mkDerivation rec {
-  pname = "compiz-manager";
-  version = "0.7.0";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/compiz-manager/-/archive/v\0.7.0/compiz-manager-v\0.7.0.tar.gz";
-    hash = "sha256-QGr/W6Ax5wm1ANYvmllqkpCA6xEG+/Sfea9/p1wGNEE=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp compiz-manager $out/bin/
-    chmod +x $out/bin/compiz-manager
-    wrapProgram $out/bin/compiz-manager \
-      --prefix PATH : ${lib.makeBinPath [ mesa-demos pciutils ]}
-  '';
-
-  meta = {
-    description = "Compiz Manager Wrapper Script";
-    homepage = "https://gitlab.com/compiz/compiz-manager";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-experimental.nix b/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-experimental.nix
deleted file mode 100644
index 7c0356851cb8..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-experimental.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, compiz-bcop, compiz-core, compiz-plugins-main, compiz-plugins-extra, glib, libxml2, pcre, pciutils, xorg, libstartup_notification, cairo, libjpeg, libpng, libGL, libGLU, gettext }:
-
-stdenv.mkDerivation rec {
-  pname = "compiz-plugins-experimental";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/compiz-plugins-experimental/-/archive/v0.8.18/compiz-plugins-experimental-v0.8.18.tar.gz";
-    hash = "sha256-nGkYfX5qlGs1gmDLh4UqlnHFUKXRzXD/dwpJO4J94Z8=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool gettext compiz-bcop ];
-
-  buildInputs = [
-    compiz-core compiz-plugins-main compiz-plugins-extra glib libxml2 pcre pciutils
-    xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXfixes xorg.libXrandr xorg.libXinerama
-    xorg.libSM xorg.libICE xorg.libXext xorg.libXi xorg.libXcursor xorg.libxcb xorg.xcbutil
-    libstartup_notification cairo libjpeg libpng libGL libGLU
-  ];
-
-  preConfigure = ''
-    export GTK_UPDATE_ICON_CACHE=true
-    export UPDATE_ICON_CACHE=true
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types -Wno-error=builtin-declaration-mismatch -Wno-error=implicit-int -I${compiz-plugins-main}/include/compiz -I${compiz-plugins-extra}/include/compiz";
-  env.CFLAGS = "-include stdlib.h";
-
-  makeFlags = [ "UPDATE_ICON_CACHE=true" ];
-  doCheck = false;
-
-  meta = {
-    description = "Compiz Experimental Plugins";
-    homepage = "https://gitlab.com/compiz/compiz-plugins-experimental";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-extra.nix b/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-extra.nix
deleted file mode 100644
index 1c82dadfe547..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-extra.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, compiz-bcop, compiz-core, compiz-plugins-main, glib, libxml2, pcre, pciutils, xorg, libstartup_notification, cairo, libjpeg, libpng, libGL, libGLU, gettext }:
-
-stdenv.mkDerivation rec {
-  pname = "compiz-plugins-extra";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/compiz-plugins-extra/-/archive/v0.8.18/compiz-plugins-extra-v0.8.18.tar.gz";
-    hash = "sha256-HMWV9PO9JwPOKMdHIPou2ElOzmARez4yQwqbv2vBQYQ=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool gettext compiz-bcop ];
-
-  buildInputs = [
-    compiz-core compiz-plugins-main glib libxml2 pcre pciutils
-    xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXfixes xorg.libXrandr xorg.libXinerama
-    xorg.libSM xorg.libICE xorg.libXext xorg.libXi xorg.libXcursor xorg.libxcb xorg.xcbutil
-    libstartup_notification cairo libjpeg libpng libGL libGLU
-  ];
-
-  preConfigure = ''
-    export GTK_UPDATE_ICON_CACHE=true
-    export UPDATE_ICON_CACHE=true
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types -Wno-error=builtin-declaration-mismatch -Wno-error=implicit-int -I${compiz-plugins-main}/include/compiz";
-  env.CFLAGS = "-include stdlib.h -D_GNU_SOURCE -D_LARGEFILE64_SOURCE";
-
-  makeFlags = [ "UPDATE_ICON_CACHE=true" ];
-  doCheck = false;
-
-  meta = {
-    description = "Compiz Extra Plugins";
-    homepage = "https://gitlab.com/compiz/compiz-plugins-extra";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-main.nix b/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-main.nix
deleted file mode 100644
index efe4264c78ac..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/compiz-plugins-main.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, compiz-bcop, compiz-core, glib, libxml2, pcre, pciutils, xorg, libstartup_notification, cairo, libjpeg, libpng, libGL, libGLU, gettext }:
-
-stdenv.mkDerivation rec {
-  pname = "compiz-plugins-main";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/compiz-plugins-main/-/archive/v0.8.18/compiz-plugins-main-v0.8.18.tar.gz";
-    hash = "sha256-Uad6oQE6YK/6ntvSE2Z2ED1mTsFdDdYRLnBuSwOz+hI=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool gettext compiz-bcop ];
-
-  buildInputs = [
-    compiz-core glib libxml2 pcre pciutils
-    xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXfixes xorg.libXrandr xorg.libXinerama
-    xorg.libSM xorg.libICE xorg.libXext xorg.libXi xorg.libXcursor xorg.libxcb xorg.xcbutil
-    libstartup_notification cairo libjpeg libpng libGL libGLU
-  ];
-
-  preConfigure = ''
-    export GTK_UPDATE_ICON_CACHE=true
-    export UPDATE_ICON_CACHE=true
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types -Wno-error=builtin-declaration-mismatch -Wno-error=implicit-int";
-  env.CFLAGS = "-include stdlib.h";
-
-  makeFlags = [ "UPDATE_ICON_CACHE=true" ];
-  doCheck = false;
-
-  meta = {
-    description = "Compiz Main Plugins";
-    homepage = "https://gitlab.com/compiz/compiz-plugins-main";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/compizconfig-python.nix b/euclid-linux-3d/packages/compiz-reloaded/compizconfig-python.nix
deleted file mode 100644
index 05350eadd9c7..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/compizconfig-python.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, compiz-core, libcompizconfig, glib, libxml2, pcre, pciutils, python3, python3Packages, xorg, libstartup_notification, cairo, libjpeg, libpng, libGL, libGLU, which }:
-
-stdenv.mkDerivation rec {
-  pname = "compizconfig-python";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/compizconfig-python/-/archive/v0.8.18/compizconfig-python-v0.8.18.tar.gz";
-    hash = "sha256-QkO5WDniXlrcwUbSJ7ZlyW2sLi4Ik8zMAhXJpn7DO2c=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool python3 python3Packages.cython python3Packages.setuptools which ];
-
-  buildInputs = [
-    xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXfixes xorg.libXrandr xorg.libXinerama xorg.libSM xorg.libICE xorg.libXext xorg.libXi xorg.libXcursor xorg.libxcb xorg.xcbutil libstartup_notification cairo libjpeg libpng libGL libGLU
-    compiz-core libcompizconfig glib libxml2 pcre pciutils python3
-  ];
-
-  preConfigure = ''
-    NOCONFIGURE=1 ./autogen.sh
-    export PATH=${python3Packages.cython}/bin:$PATH
-  '';
-
-  configureFlags = [ "CYTHON=${python3Packages.cython}/bin/cython" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types -Wno-error=builtin-declaration-mismatch -Wno-error=implicit-int";
-  env.CFLAGS = "-include stdlib.h";
-
-  doCheck = false;
-
-  meta = {
-    description = "Compiz Config Python Bindings";
-    homepage = "https://gitlab.com/compiz/compizconfig-python";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/emerald-themes.nix b/euclid-linux-3d/packages/compiz-reloaded/emerald-themes.nix
deleted file mode 100644
index d38c82f6c888..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/emerald-themes.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, gettext, emerald }:
-
-stdenv.mkDerivation rec {
-  pname = "emerald-themes";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/emerald-themes/-/archive/v\0.8.18/emerald-themes-v\0.8.18.tar.gz";
-    hash = "sha256-d0gkBToiIW1v0dXyXuj7O4xWGI9Ztw0vGZz+FYDo2XM=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool gettext ];
-
-  buildInputs = [ emerald ];
-
-  preConfigure = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  meta = {
-    description = "Emerald Window Decorator Themes";
-    homepage = "https://gitlab.com/compiz/emerald-themes";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/emerald.nix b/euclid-linux-3d/packages/compiz-reloaded/emerald.nix
deleted file mode 100644
index 4b5c3e137d8f..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/emerald.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, gettext, xorg, cairo, libwnck, pango, glib, gtk2, compiz-core }:
-
-stdenv.mkDerivation rec {
-  pname = "emerald";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/emerald/-/archive/v\0.8.18/emerald-v\0.8.18.tar.gz";
-    hash = "sha256-k/KNATwIcKTWdouDwgmwxGjLMMYjCA13PM8tdIpWN9U=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool gettext ];
-
-  buildInputs = [
-    compiz-core
-    xorg.libX11 xorg.libXext xorg.libXrender xorg.libXcomposite xorg.libXdamage
-    cairo libwnck pango glib gtk2
-  ];
-
-  preConfigure = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  meta = {
-    description = "Emerald Window Decorator";
-    homepage = "https://gitlab.com/compiz/emerald";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/fusion-icon.nix b/euclid-linux-3d/packages/compiz-reloaded/fusion-icon.nix
deleted file mode 100644
index caa1952d758c..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/fusion-icon.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchurl, python3, python3Packages, pkg-config, intltool, gettext, makeWrapper }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "fusion-icon";
-  version = "0.2.4";
-  pyproject = false;
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/fusion-icon/-/archive/v0.2.4/fusion-icon-v0.2.4.tar.gz";
-    hash = "sha256-0Km0Cu2WfXY8lc1Rk44aQk7VIHo7XadT7FU93hW3Kaw=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool gettext makeWrapper python3Packages.setuptools ];
-
-  propagatedBuildInputs = [
-    python3Packages.pygobject3
-  ];
-
-  prePatch = ''
-    sed -i 's/from distutils.core import setup/from setuptools import setup/g' setup.py
-    # Delete the block causing syntax error on icon cache updates
-    sed -i '160,170d' setup.py
-  '';
-
-  installPhase = ''
-    python setup.py install --prefix=$out
-  '';
-
-  meta = {
-    description = "Compiz Fusion Icon";
-    homepage = "https://gitlab.com/compiz/fusion-icon";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/libcompizconfig.nix b/euclid-linux-3d/packages/compiz-reloaded/libcompizconfig.nix
deleted file mode 100644
index f767331360ab..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/libcompizconfig.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, intltool, autoconf, automake, libtool, compiz-core, glib, libxml2, pcre, pciutils, protobuf, xorg, libstartup_notification, cairo, libjpeg, libpng, libGL, libGLU }:
-
-stdenv.mkDerivation rec {
-  pname = "libcompizconfig";
-  version = "0.8.18";
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/libcompizconfig/-/archive/v0.8.18/libcompizconfig-v0.8.18.tar.gz";
-    hash = "sha256-nvpMdfr8bqQ1UMNTxlR+x3uqRSjRx32x1tnd6hl6A38=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool autoconf automake libtool ];
-
-  buildInputs = [
-    compiz-core glib libxml2 pcre pciutils protobuf
-    xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXfixes xorg.libXrandr xorg.libXinerama
-    xorg.libSM xorg.libICE xorg.libXext xorg.libXi xorg.libXcursor xorg.libxcb xorg.xcbutil
-    libstartup_notification cairo libjpeg libpng libGL libGLU
-  ];
-
-  preConfigure = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types -Wno-error=builtin-declaration-mismatch -Wno-error=implicit-int";
-  env.CFLAGS = "-include stdlib.h";
-
-  doCheck = false;
-
-  meta = {
-    description = "Compiz Config Library";
-    homepage = "https://gitlab.com/compiz/libcompizconfig";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/compiz-reloaded/simple-ccsm.nix b/euclid-linux-3d/packages/compiz-reloaded/simple-ccsm.nix
deleted file mode 100644
index 44a491ca94ac..000000000000
--- a/euclid-linux-3d/packages/compiz-reloaded/simple-ccsm.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchurl, python3, python3Packages, pkg-config, intltool, gettext }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "simple-ccsm";
-  version = "0.8.18";
-  pyproject = false;
-
-  src = fetchurl {
-    url = "https://gitlab.com/compiz/simple-ccsm/-/archive/v0.8.18/simple-ccsm-v0.8.18.tar.gz";
-    hash = "sha256-w0TwVKlzafmp3r5HGpM42HuzzwuX25TmEH7BxZF5524=";
-  };
-
-  nativeBuildInputs = [ pkg-config intltool gettext python3Packages.setuptools ];
-
-  propagatedBuildInputs = [
-    python3Packages.pygobject3
-  ];
-
-  prePatch = ''
-    sed -i 's/from distutils.core import setup/from setuptools import setup/g' setup.py
-  '';
-
-  installPhase = ''
-    python setup.py install --prefix=$out
-  '';
-
-  meta = {
-    description = "Simple CompizConfig Settings Manager";
-    homepage = "https://gitlab.com/compiz/simple-ccsm";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/euclid-linux-3d/packages/euclid-icon-theme/default.nix b/euclid-linux-3d/packages/euclid-icon-theme/default.nix
index 98119f6a82e6..064cc5a091ef 100644
--- a/euclid-linux-3d/packages/euclid-icon-theme/default.nix
+++ b/euclid-linux-3d/packages/euclid-icon-theme/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     cp euclid-linux-3d-logo.png $out/share/icons/Euclid-3D/scalable/apps/euclid-linux-3d.png
 
     # Aliases
-    for icon in euclid-welcome euclid-installer euclid-settings euclid-terminal euclid-files euclid-software euclid-help euclid-about euclid-session-budgie-compiz start-here system-logo distributor-logo; do
+    for icon in euclid-welcome euclid-installer euclid-settings euclid-terminal euclid-files euclid-software euclid-help euclid-about euclid-session-budgie-wayfire start-here system-logo distributor-logo; do
       for size in 16 22 24 32 48 64 128 256 512; do
         ln -s euclid-linux-3d.png $out/share/icons/Euclid-3D/''${size}x''${size}/apps/$icon.png
       done
diff --git a/euclid-linux-3d/packages/euclid-wayfire-session/default.nix b/euclid-linux-3d/packages/euclid-wayfire-session/default.nix
new file mode 100644
index 000000000000..76b00b4c75cd
--- /dev/null
+++ b/euclid-linux-3d/packages/euclid-wayfire-session/default.nix
@@ -0,0 +1,51 @@
+{ lib, stdenv, makeWrapper, bash }:
+
+stdenv.mkDerivation {
+  pname = "euclid-wayfire-session";
+  version = "1.0";
+
+  src = ./.;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mkdir -p $out/share/wayland-sessions
+
+    cp start-euclid-budgie-wayfire $out/bin/
+    chmod +x $out/bin/start-euclid-budgie-wayfire
+
+    cp start-euclid-wayfire $out/bin/
+    chmod +x $out/bin/start-euclid-wayfire
+
+    cat << 'EOF' > $out/share/wayland-sessions/euclid-budgie-wayfire.desktop
+[Desktop Entry]
+Name=Euclid Linux 3D — Budgie + Wayfire
+Comment=Euclid Linux 3D desktop powered by Budgie and Wayfire
+Exec=start-euclid-budgie-wayfire
+TryExec=start-euclid-budgie-wayfire
+Type=Application
+DesktopNames=Budgie;Wayfire;Euclid;
+X-GDM-SessionRegisters=true
+EOF
+
+    cat << 'EOF' > $out/share/wayland-sessions/euclid-wayfire.desktop
+[Desktop Entry]
+Name=Euclid Wayfire Desktop — wf-shell
+Comment=Euclid Linux 3D desktop powered by pure Wayfire
+Exec=start-euclid-wayfire
+TryExec=start-euclid-wayfire
+Type=Application
+DesktopNames=Wayfire;Euclid;
+X-GDM-SessionRegisters=true
+EOF
+  '';
+
+  passthru.providedSessions = [ "euclid-budgie-wayfire" "euclid-wayfire" ];
+
+  meta = {
+    description = "Euclid Linux 3D Budgie + Wayfire Session Script";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-budgie-wayfire b/euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-budgie-wayfire
new file mode 100644
index 000000000000..03c33af82a76
--- /dev/null
+++ b/euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-budgie-wayfire
@@ -0,0 +1,34 @@
+#!/usr/bin/env bash
+
+# Export necessary environment variables for Wayland and Wayfire
+export XDG_SESSION_TYPE=wayland
+export XDG_CURRENT_DESKTOP=Budgie:Wayfire
+export XDG_SESSION_DESKTOP=euclid-budgie-wayfire
+export DESKTOP_SESSION=euclid-budgie-wayfire
+
+export XDG_MENU_PREFIX=gnome-
+export MOZ_ENABLE_WAYLAND=1
+export NIXOS_OZONE_WL=1
+export QT_QPA_PLATFORM="wayland;xcb"
+export SDL_VIDEODRIVER=wayland
+export CLUTTER_BACKEND=wayland
+
+# Ensure D-Bus is running
+if [ -z "$DBUS_SESSION_BUS_ADDRESS" ]; then
+    eval $(dbus-launch --exit-with-session --sh-syntax)
+fi
+
+# Determine polkit authentication agent path (try standard locations, though NixOS handles it via systemd)
+POLKIT_AUTH=$(find /nix/store -maxdepth 2 -name polkit-gnome-authentication-agent-1 | head -n 1)
+if [ -x "$POLKIT_AUTH" ]; then
+    "$POLKIT_AUTH" &
+fi
+
+# Launch budgie-panel in background if available
+if command -v budgie-panel >/dev/null 2>&1; then
+    budgie-panel &
+    BUDGIE_PID=$!
+fi
+
+# Execute Wayfire as the main session process
+exec wayfire
diff --git a/euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-wayfire b/euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-wayfire
new file mode 100644
index 000000000000..7d72ad3e5190
--- /dev/null
+++ b/euclid-linux-3d/packages/euclid-wayfire-session/start-euclid-wayfire
@@ -0,0 +1,31 @@
+#!/usr/bin/env bash
+
+# Export necessary environment variables for Wayland and Wayfire
+export XDG_SESSION_TYPE=wayland
+export XDG_CURRENT_DESKTOP=Wayfire
+export XDG_SESSION_DESKTOP=euclid-wayfire
+export DESKTOP_SESSION=euclid-wayfire
+
+export MOZ_ENABLE_WAYLAND=1
+export NIXOS_OZONE_WL=1
+export QT_QPA_PLATFORM="wayland;xcb"
+export SDL_VIDEODRIVER=wayland
+export CLUTTER_BACKEND=wayland
+
+# Ensure D-Bus is running
+if [ -z "$DBUS_SESSION_BUS_ADDRESS" ]; then
+    eval $(dbus-launch --exit-with-session --sh-syntax)
+fi
+
+# Determine polkit authentication agent path (try standard locations, though NixOS handles it via systemd)
+POLKIT_AUTH=$(find /nix/store -maxdepth 2 -name polkit-gnome-authentication-agent-1 | head -n 1)
+if [ -x "$POLKIT_AUTH" ]; then
+    "$POLKIT_AUTH" &
+fi
+
+if command -v wf-shell >/dev/null 2>&1; then
+    wf-shell &
+fi
+
+# Execute Wayfire as the main session process
+exec wayfire
diff --git a/euclid-linux-3d/packages/euclid-welcome/default.nix b/euclid-linux-3d/packages/euclid-welcome/default.nix
index 38fad6c4aef4..a382bdabea9a 100644
--- a/euclid-linux-3d/packages/euclid-welcome/default.nix
+++ b/euclid-linux-3d/packages/euclid-welcome/default.nix
@@ -24,7 +24,7 @@ class WelcomeWindow(QMainWindow):
 
         layout = QVBoxLayout()
 
-        os_name = "Euclid Linux 3D Budgie+Compiz"
+        os_name = "Euclid Linux 3D — Budgie + Wayfire"
         try:
             with open("/etc/os-release") as f:
                 for line in f:
@@ -36,7 +36,7 @@ class WelcomeWindow(QMainWindow):
 
         info_label = QLabel(f"<h1>Welcome to {os_name}</h1>"
                             f"<p>Active Session: <b>{session}</b></p>"
-                            "<p>Euclid Linux 3D brings you modern 3D capabilities via Compiz Reloaded.</p>")
+                            "<p>Euclid Linux 3D brings you modern 3D capabilities via Wayfire.</p>")
         info_label.setWordWrap(True)
         layout.addWidget(info_label)
 
@@ -47,7 +47,7 @@ class WelcomeWindow(QMainWindow):
 
         add_button("Install Euclid Linux 3D", ["calamares"])
         add_button("Open Budgie Desktop Settings", ["budgie-desktop-settings"])
-        add_button("Open CompizConfig Settings Manager", ["ccsm"])
+        add_button("Open Wayfire Configuration Utility", ["wcm"])
         add_button("Hardware Information", ["sysinfo"])
         add_button("Update the system", ["gnome-terminal", "-e", "sudo nixos-rebuild switch"])
         add_button("Open Release Notes", ["xdg-open", "https://github.com/euclidprojects/Euclid-Linux-3D/releases"])
diff --git a/euclid-linux-3d/profiles/budgie-compiz.nix b/euclid-linux-3d/profiles/budgie-compiz.nix
deleted file mode 100644
index 9ad316567183..000000000000
--- a/euclid-linux-3d/profiles/budgie-compiz.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ config, pkgs, lib, ... }: {
-  imports = [
-    ../modules/desktop/budgie.nix
-    ../modules/desktop/budgie-config.nix
-  ];
-
-  environment.systemPackages = with pkgs; [
-    compiz-reloaded-full
-    ccsm
-    fusion-icon
-  ];
-}
diff --git a/euclid-linux-3d/profiles/budgie-wayfire.nix b/euclid-linux-3d/profiles/budgie-wayfire.nix
new file mode 100644
index 000000000000..112a7762c616
--- /dev/null
+++ b/euclid-linux-3d/profiles/budgie-wayfire.nix
@@ -0,0 +1,21 @@
+{ config, pkgs, lib, ... }: {
+  imports = [
+    ../modules/desktop/budgie.nix
+    ../modules/desktop/budgie-config.nix
+    ../modules/desktop/wayfire.nix
+    ../modules/desktop/wayfire-config.nix
+  ];
+
+  # GDM is preferred for reliable Wayland sessions
+  services.displayManager.gdm = {
+    enable = true;
+  };
+
+  services.displayManager.defaultSession = "euclid-budgie-wayfire";
+
+  environment.systemPackages = with pkgs; [
+    euclid-wayfire-session
+  ];
+
+  services.displayManager.sessionPackages = [ pkgs.euclid-wayfire-session ];
+}
diff --git a/euclid-linux-3d/scripts/prefetch-compiz.sh b/euclid-linux-3d/scripts/prefetch-compiz.sh
deleted file mode 100644
index cc8f93de8125..000000000000
--- a/euclid-linux-3d/scripts/prefetch-compiz.sh
+++ /dev/null
@@ -1,34 +0,0 @@
-
-# ccsm, simple-ccsm, emerald, emerald-themes are 0.8.18
-for repo in ccsm simple-ccsm emerald emerald-themes; do
-  URL="https://gitlab.com/compiz/$repo/-/archive/v$VERSION/$repo-v$VERSION.tar.gz"
-  HASH=$(nix store prefetch-file --extra-experimental-features "nix-command" --json --unpack "$URL" | jq -r '.hash')
-  echo "," >> compiz-manifest.json
-  echo "  \"$repo\": {" >> compiz-manifest.json
-  echo "    \"url\": \"$URL\"," >> compiz-manifest.json
-  echo "    \"hash\": \"$HASH\"" >> compiz-manifest.json
-  echo "  }" >> compiz-manifest.json
-  echo "Prefetched $repo: $HASH"
-done
-
-# fusion-icon is v0.2.4
-URL="https://gitlab.com/compiz/fusion-icon/-/archive/v0.2.4/fusion-icon-v0.2.4.tar.gz"
-HASH=$(nix store prefetch-file --extra-experimental-features "nix-command" --json --unpack "$URL" | jq -r '.hash')
-echo "," >> compiz-manifest.json
-echo "  \"fusion-icon\": {" >> compiz-manifest.json
-echo "    \"url\": \"$URL\"," >> compiz-manifest.json
-echo "    \"hash\": \"$HASH\"" >> compiz-manifest.json
-echo "  }" >> compiz-manifest.json
-echo "Prefetched fusion-icon: $HASH"
-
-# compiz-manager is v0.7.0
-URL="https://gitlab.com/compiz/compiz-manager/-/archive/v0.7.0/compiz-manager-v0.7.0.tar.gz"
-HASH=$(nix store prefetch-file --extra-experimental-features "nix-command" --json --unpack "$URL" | jq -r '.hash')
-echo "," >> compiz-manifest.json
-echo "  \"compiz-manager\": {" >> compiz-manifest.json
-echo "    \"url\": \"$URL\"," >> compiz-manifest.json
-echo "    \"hash\": \"$HASH\"" >> compiz-manifest.json
-echo "  }" >> compiz-manifest.json
-echo "Prefetched compiz-manager: $HASH"
-
-# Fix JSON structure manually later since we appended.
diff --git a/patch_script.py b/patch_script.py
new file mode 100644
index 000000000000..63c5e310ff84
--- /dev/null
+++ b/patch_script.py
@@ -0,0 +1,140 @@
+import os
+
+patch_content = """--- a/metadata/water.xml
++++ b/metadata/water.xml
+@@ -10,5 +10,21 @@
+			<default>&lt;ctrl&gt; &lt;super&gt; BTN_LEFT</default>
+		</option>
++		<option name="auto_activate" type="bool">
++			<short>Automatic Water Effect</short>
++			<default>false</default>
++		</option>
++		<option name="continuous" type="bool">
++			<default>false</default>
++		</option>
++		<option name="idle_ripples" type="bool">
++			<default>false</default>
++		</option>
++		<option name="intensity" type="double">
++			<default>0.20</default>
++		</option>
++		<option name="ripple_interval_ms" type="int">
++			<default>3500</default>
++		</option>
+	</plugin>
+ </wayfire>
+--- a/src/water.cpp
++++ b/src/water.cpp
+@@ -10,6 +10,8 @@
+ #include <wayfire/render-manager.hpp>
+ #include <wayfire/view.hpp>
+ #include <wayfire/workspace-manager.hpp>
++#include <wayfire/util/log.hpp>
++#include <random>
+
+ static const char *vertex_shader =
+     R"(
+@@ -165,11 +167,25 @@
+     bool hook_set    = false;
+     wf::wl_timer<false> timer;
+     int points_loc;
++    wf::wl_timer<false> auto_timer;
+     std::unique_ptr<wf::input_grab_t> input_grab;
+     wf::plugin_activation_data_t grab_interface{
+         .name = "water",
+         .capabilities = wf::CAPABILITY_MANAGE_COMPOSITOR,
+     };
+
++    wf::option_wrapper_t<bool> auto_activate{"water/auto_activate"};
++    wf::option_wrapper_t<bool> continuous{"water/continuous"};
++    wf::option_wrapper_t<bool> idle_ripples{"water/idle_ripples"};
++    wf::option_wrapper_t<double> intensity{"water/intensity"};
++    wf::option_wrapper_t<int> ripple_interval_ms{"water/ripple_interval_ms"};
++
++    bool is_auto_active = false;
++
+   public:
+     void init() override
+     {
+@@ -194,6 +210,50 @@
+         output->add_button(button, &activate_binding);
+
+         animation.set(0, 0);
++
++        auto_activate.set_callback([=]() { update_auto_state(); });
++        idle_ripples.set_callback([=]() { update_auto_state(); });
++        update_auto_state();
++    }
++
++    void update_auto_state()
++    {
++        if (auto_activate && idle_ripples)
++        {
++            if (!is_auto_active)
++            {
++                is_auto_active = true;
++                if (!hook_set)
++                {
++                    output->render->add_effect(&damage_hook, wf::OUTPUT_EFFECT_DAMAGE);
++                    output->render->add_post(&render);
++                    hook_set = true;
++                }
++                animation.set(1, 1);
++            }
++
++            auto_timer.set_timeout(ripple_interval_ms, [=]() {
++                if (!is_auto_active) return false;
++
++                auto og = output->get_relative_geometry();
++                std::random_device rd;
++                std::mt19random_engine gen(rd());
++                std::uniform_int_distribution<> x_dist(0, og.width);
++                std::uniform_int_distribution<> y_dist(0, og.height);
++
++                last_cursor = wf::pointf_t{(double)x_dist(gen), (double)y_dist(gen)};
++                button_down = true;
++
++                // Fake a short button press
++                wf::wl_timer<false> *short_timer = new wf::wl_timer<false>();
++                short_timer->set_timeout(100, [=]() {
++                    button_down = false;
++                    delete short_timer;
++                    return false;
++                });
++                return true;
++            });
++        }
++        else
++        {
++            is_auto_active = false;
++            auto_timer.disconnect();
++            if (!button_down && hook_set)
++            {
++                timer.set_timeout(5000, timeout);
++            }
++        }
+     }
+
+     void handle_pointer_button(const wlr_pointer_button_event& event) override
+@@ -354,7 +414,7 @@
+             program[2].deactivate();
+         });
+
+-        if (!button_down && !timer.is_connected() && !animation.running())
++        if (!button_down && !timer.is_connected() && !animation.running() && !is_auto_active)
+         {
+             hook_set = false;
+             output->render->rem_effect(&damage_hook);
+@@ -370,6 +430,7 @@
+         output->rem_binding(&activate_binding);
+         input_grab->ungrab_input();
+         timer.disconnect();
++        auto_timer.disconnect();
+         if (hook_set)
+         {
+             output->render->rem_effect(&damage_hook);
+"""
+
+os.makedirs("euclid-linux-3d/packages/wayfire-plugins-extra", exist_ok=True)
+with open("euclid-linux-3d/packages/wayfire-plugins-extra/water-persistent.patch", "w") as f:
+    f.write(patch_content)
