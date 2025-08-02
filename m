From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/59] virt-manager-qt: drop
Date: Sat, 02 Aug 2025 07:02:43 +0000
Message-ID: <430298.patch.55f6142a563d@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/55f6142a563d590b7a31c0ae694bf6fa1c17e47f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead, not ported to Qt6.
---
 .../virtualization/virt-manager/qt.nix        | 75 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 1 insertion(+), 79 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/virt-manager/qt.nix

diff --git a/pkgs/applications/virtualization/virt-manager/qt.nix b/pkgs/applications/virtualization/virt-manager/qt.nix
deleted file mode 100644
index c05dbb1444c3..000000000000
--- a/pkgs/applications/virtualization/virt-manager/qt.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  qtbase,
-  qtmultimedia,
-  qtsvg,
-  qttools,
-  krdc,
-  libvncserver,
-  libvirt,
-  pcre,
-  pixman,
-  qtermwidget,
-  spice-gtk,
-  spice-protocol,
-  libselinux,
-  libsepol,
-  util-linux,
-}:
-
-mkDerivation rec {
-  pname = "virt-manager-qt";
-  version = "0.72.99";
-
-  src = fetchFromGitHub {
-    owner = "F1ash";
-    repo = "qt-virt-manager";
-    rev = version;
-    hash = "sha256-1aXlGlK+YPOe2X51xycWvSu8YC9uCywyL6ItiScFA04=";
-  };
-
-  cmakeFlags = [
-    "-DBUILD_QT_VERSION=5"
-    "-DQTERMWIDGET_INCLUDE_DIRS=${qtermwidget}/include/qtermwidget5"
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtsvg
-    krdc
-    libvirt
-    libvncserver
-    pcre
-    pixman
-    qtermwidget
-    spice-gtk
-    spice-protocol
-    libselinux
-    libsepol
-    util-linux
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-  ];
-
-  meta = with lib; {
-    homepage = "https://f1ash.github.io/qt-virt-manager";
-    description = "Desktop user interface for managing virtual machines (QT)";
-    longDescription = ''
-      The virt-manager application is a desktop user interface for managing
-      virtual machines through libvirt. It primarily targets KVM VMs, but also
-      manages Xen and LXC (linux containers).
-    '';
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ peterhoeg ];
-    inherit (qtbase.meta) platforms;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6bf5cb4dfbc7..3939c09cdc61 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2149,6 +2149,7 @@ mapAliases {
   vimix-cursor-theme = throw "'vimix-cursor-theme' has been superseded by 'vimix-cursors'"; # Added 2025-03-04
   viper4linux-gui = throw "'viper4linux-gui' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
   viper4linux = throw "'viper4linux' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
+  virt-manager-qt = throw "'virt-manager-qt' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   virtscreen = throw "'virtscreen' has been removed, as it was broken and unmaintained"; # Added 2024-10-17
   vistafonts = vista-fonts; # Added 2025-02-03
   vistafonts-chs = vista-fonts-chs; # Added 2025-02-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 314d778cb83a..a983549f0c02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13606,10 +13606,6 @@ with pkgs;
 
   virt-manager = callPackage ../applications/virtualization/virt-manager { };
 
-  virt-manager-qt = libsForQt5.callPackage ../applications/virtualization/virt-manager/qt.nix {
-    qtermwidget = lxqt.qtermwidget_1_4;
-  };
-
   virtualbox = libsForQt5.callPackage ../applications/virtualization/virtualbox {
     stdenv = stdenv_32bit;
 
