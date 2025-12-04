From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kup: remove top level to keep only kdePackages.kup
Date: Thu, 04 Dec 2025 10:24:23 +0000
Message-ID: <467798.patch.796453e2ba60@nixpkgs.nixlore.dev>
In-Reply-To: <467798@nixpkgs.nixlore.dev>
References: <467798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467798/commits/796453e2ba605c61ef47723e752bcfc68fd7bb20
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kup/default.nix | 63 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/misc/kup/default.nix

diff --git a/pkgs/applications/misc/kup/default.nix b/pkgs/applications/misc/kup/default.nix
deleted file mode 100644
index a956b7de416e..000000000000
--- a/pkgs/applications/misc/kup/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  extra-cmake-modules,
-  shared-mime-info,
-  wrapQtAppsHook,
-  kcoreaddons,
-  kdbusaddons,
-  ki18n,
-  kio,
-  solid,
-  kidletime,
-  knotifications,
-  kconfig,
-  kinit,
-  kjobwidgets,
-  kcmutils,
-  plasma-framework,
-  libgit2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "kup";
-  version = "0.10.0";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    repo = "kup";
-    owner = "system";
-    rev = "kup-${version}";
-    hash = "sha256-G/GXmcQI1OBnCE7saPHeHDAMeL2WR6nVttMlKV2e01I=";
-  };
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    shared-mime-info
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    kcoreaddons
-    kdbusaddons
-    ki18n
-    kio
-    solid
-    kidletime
-    knotifications
-    kconfig
-    kinit
-    kjobwidgets
-    plasma-framework
-    libgit2
-    kcmutils
-  ];
-
-  meta = {
-    description = "Backup tool for KDE";
-    homepage = "https://apps.kde.org/kup";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.pwoelfel ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 616a7fb71c05..59a4853b58d0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1000,6 +1000,7 @@ mapAliases {
   kube3d = throw "'kube3d' has been renamed to/replaced by 'k3d'"; # Converted to throw 2025-10-27
   kubei = throw "'kubei' has been renamed to/replaced by 'kubeclarity'"; # Converted to throw 2025-10-27
   kubo-migrator-all-fs-repo-migrations = throw "'kubo-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
+  kup = throw "The QT5 version of kup has been removed, please use `kdePackages.kup` that uses qt6 instead."; # Added 2025-12-04
   kwm = throw "'kwm' has been removed since upstream is a 404"; # Added 2025-12-21
   ladspaH = warnAlias "'ladspaH' has been renamed to 'ladspa-header'" ladspa-header; # Added 2026-02-08
   languageMachines.frog = frog; # Added 2025-10-7
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b825be4e14e8..b380180fb998 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9969,8 +9969,6 @@ with pkgs;
     callPackage ../applications/networking/cluster/helm/plugins { }
   );
 
-  kup = libsForQt5.callPackage ../applications/misc/kup { };
-
   kvirc = libsForQt5.callPackage ../applications/networking/irc/kvirc { };
 
   ladspaPlugins = callPackage ../applications/audio/ladspa-plugins {
