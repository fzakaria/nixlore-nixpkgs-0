From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] kbibtex: drop
Date: Fri, 22 Aug 2025 08:03:16 +0000
Message-ID: <435812.patch.50021ed95d54@nixpkgs.nixlore.dev>
In-Reply-To: <435812@nixpkgs.nixlore.dev>
References: <435812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435812/commits/50021ed95d54a83ceb77649e5f955cb54af7e819
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/kbibtex/cpp-17-for-icu.patch       | 13 ---
 pkgs/applications/office/kbibtex/default.nix  | 91 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 4 files changed, 1 insertion(+), 106 deletions(-)
 delete mode 100644 pkgs/applications/office/kbibtex/cpp-17-for-icu.patch
 delete mode 100644 pkgs/applications/office/kbibtex/default.nix

diff --git a/pkgs/applications/office/kbibtex/cpp-17-for-icu.patch b/pkgs/applications/office/kbibtex/cpp-17-for-icu.patch
deleted file mode 100644
index 0bb72f184b6a..000000000000
--- a/pkgs/applications/office/kbibtex/cpp-17-for-icu.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 901e6979..d4fd549e 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -10,7 +10,7 @@ project(
-     LANGUAGES CXX
- )
- 
--set(CMAKE_CXX_STANDARD 11)
-+set(CMAKE_CXX_STANDARD 17)
- set(QT_MIN_VERSION 5.9.0)
- # Somewhat arbitrary chosen version number ...
- set(KF5_MIN_VERSION 5.51)
diff --git a/pkgs/applications/office/kbibtex/default.nix b/pkgs/applications/office/kbibtex/default.nix
deleted file mode 100644
index 8465279a6063..000000000000
--- a/pkgs/applications/office/kbibtex/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchurl,
-  # build-time
-  extra-cmake-modules,
-  shared-mime-info,
-  # Qt
-  qtxmlpatterns,
-  qtwebengine,
-  qca-qt5,
-  qtnetworkauth,
-  # KDE
-  ki18n,
-  kxmlgui,
-  kio,
-  kiconthemes,
-  kitemviews,
-  kparts,
-  kcoreaddons,
-  kservice,
-  ktexteditor,
-  kdoctools,
-  kwallet,
-  kcrash,
-  # other
-  poppler,
-  bibutils,
-}:
-
-mkDerivation rec {
-  pname = "kbibtex";
-  version = "0.10.0";
-
-  src =
-    let
-      majorMinorPatch = lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version));
-    in
-    fetchurl {
-      url = "mirror://kde/stable/KBibTeX/${majorMinorPatch}/kbibtex-${version}.tar.xz";
-      hash = "sha256-sSeyQKfNd8U4YZ3IgqOZs8bM13oEQopJevkG8U0JuMQ=";
-    };
-
-  patches = [
-    # TODO remove when kbibtex updates past 0.10.0
-    ./cpp-17-for-icu.patch
-  ];
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    shared-mime-info
-  ];
-
-  buildInputs = [
-    qtxmlpatterns
-    qtwebengine
-    qca-qt5
-    qtnetworkauth
-    # TODO qtoauth
-    ki18n
-    kxmlgui
-    kio
-    kiconthemes
-    kitemviews
-    kparts
-    kcoreaddons
-    kservice
-    ktexteditor
-    kdoctools
-    kwallet
-    kcrash
-    poppler
-  ];
-
-  qtWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    "${lib.makeBinPath [ bibutils ]}"
-  ];
-
-  meta = {
-    description = "Bibliography editor for KDE";
-    mainProgram = "kbibtex";
-    homepage = "https://userbase.kde.org/KBibTeX";
-    changelog = "https://invent.kde.org/office/kbibtex/-/raw/v${version}/ChangeLog";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ dotlambda ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 06decd7bd8db..c5c80f817179 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1226,6 +1226,7 @@ mapAliases {
   kanidm_1_3 = throw "'kanidm_1_3' has been removed as it has reached end of life"; # Added 2025-03-10
   kanidm_1_4 = throw "'kanidm_1_4' has been removed as it has reached end of life"; # Added 2025-06-18
   kanidmWithSecretProvisioning_1_4 = throw "'kanidmWithSecretProvisioning_1_4' has been removed as it has reached end of life"; # Added 2025-06-18
+  kbibtex = throw "'kbibtex' has been removed, as it is unmaintained upstream"; # Added 2025-08-30
   kdbplus = throw "'kdbplus' has been removed from nixpkgs"; # Added 2024-05-06
   kdeconnect = throw "'kdeconnect' has been renamed to/replaced by 'plasma5Packages.kdeconnect-kde'"; # Converted to throw 2024-10-17
   keepkey_agent = keepkey-agent; # added 2024-01-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7dd36b61c0dd..dc54e40067f5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12159,8 +12159,6 @@ with pkgs;
 
   k4dirstat = libsForQt5.callPackage ../applications/misc/k4dirstat { };
 
-  kbibtex = libsForQt5.callPackage ../applications/office/kbibtex { };
-
   kiwix = libsForQt5.callPackage ../applications/misc/kiwix { };
 
   kiwix-tools = callPackage ../applications/misc/kiwix/tools.nix { };
