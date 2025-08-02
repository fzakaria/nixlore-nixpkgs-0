From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/59] kexi: drop
Date: Sat, 02 Aug 2025 07:02:26 +0000
Message-ID: <430298.patch.2a2fd793209f@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/2a2fd793209f1ee6887b717bfa9981e55c689ccc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old Qt5 version.
---
 pkgs/applications/office/kexi/default.nix | 112 ----------------------
 pkgs/top-level/aliases.nix                |   1 +
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 1 insertion(+), 114 deletions(-)
 delete mode 100644 pkgs/applications/office/kexi/default.nix

diff --git a/pkgs/applications/office/kexi/default.nix b/pkgs/applications/office/kexi/default.nix
deleted file mode 100644
index 5b07dff5b925..000000000000
--- a/pkgs/applications/office/kexi/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchurl,
-  fetchpatch,
-  extra-cmake-modules,
-  kdoctools,
-  boost,
-  qttools,
-  qtwebkit,
-  breeze-icons,
-  karchive,
-  kcodecs,
-  kcompletion,
-  kconfig,
-  kconfigwidgets,
-  kcoreaddons,
-  kcrash,
-  kguiaddons,
-  ki18n,
-  kiconthemes,
-  kitemviews,
-  kio,
-  ktexteditor,
-  ktextwidgets,
-  kwidgetsaddons,
-  kxmlgui,
-  kdb,
-  kproperty,
-  kreport,
-  lcms2,
-  libmysqlclient,
-  libpq,
-  marble,
-}:
-
-mkDerivation rec {
-  pname = "kexi";
-  version = "3.2.0";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/${pname}/src/${pname}-${version}.tar.xz";
-    sha256 = "1zy1q7q9rfdaws3rwf3my22ywkn6g747s3ixfcg9r80mm2g3z0bs";
-  };
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-  ];
-
-  buildInputs = [
-    boost
-    qttools
-    qtwebkit
-    breeze-icons
-    karchive
-    kcodecs
-    kcompletion
-    kconfig
-    kconfigwidgets
-    kcoreaddons
-    kcrash
-    kguiaddons
-    ki18n
-    kiconthemes
-    kitemviews
-    kio
-    ktexteditor
-    ktextwidgets
-    kwidgetsaddons
-    kxmlgui
-    kdb
-    kproperty
-    kreport
-    lcms2
-    libmysqlclient
-    libpq
-    marble
-  ];
-
-  propagatedUserEnvPkgs = [ kproperty ];
-
-  patches = [
-    # Changes in Qt 5.13 mean that QDate isn't exported from certain places,
-    # which the build was relying on. This patch explicitly imports QDate where
-    # needed.
-    # Should be unnecessary with kexi >= 3.3
-    (fetchpatch {
-      url = "https://cgit.kde.org/kexi.git/patch/src/plugins/forms/widgets/kexidbdatepicker.cpp?id=511d99b7745a6ce87a208bdbf69e631f1f136d53";
-      sha256 = "0m5cwq2v46gb1b12p7acck6dadvn7sw4xf8lkqikj9hvzq3r1dnj";
-    })
-  ];
-
-  meta = with lib; {
-    description = "Open source visual database applications creator, a long-awaited competitor for programs like MS Access or Filemaker";
-    longDescription = ''
-      Kexi is a visual database applications creator.
-      It can be used for creating database schemas,
-      inserting data, performing queries, and processing data.
-      Forms can be created to provide a custom interface to your data.
-      All database objects - tables, queries and forms - are stored in the database,
-      making it easy to share data and design.
-    '';
-    homepage = "https://kexi-project.org/";
-    maintainers = with maintainers; [ zraexy ];
-    platforms = platforms.linux;
-    license = with licenses; [
-      gpl2
-      lgpl2
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f262b3bfb2f7..17d058342536 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1011,6 +1011,7 @@ mapAliases {
   keepkey_agent = keepkey-agent; # added 2024-01-06
   kerberos = throw "'kerberos' has been renamed to/replaced by 'krb5'"; # Converted to throw 2024-10-17
   kexectools = throw "'kexectools' has been renamed to/replaced by 'kexec-tools'"; # Converted to throw 2024-10-17
+  kexi = makePlasma5Throw "kexi";
   keyfinger = throw "keyfinder has been removed as it was abandoned upstream and did not build; consider using mixxx or keyfinder-cli"; # Addd 2024-08-25
   keysmith = throw "'keysmith' has been renamed to/replaced by 'libsForQt5.kdeGear.keysmith'"; # Converted to throw 2024-10-17
   kgx = gnome-console; # Added 2022-02-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a6cb7b3e606..1518a659a41e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12388,8 +12388,6 @@ with pkgs;
 
   kbibtex = libsForQt5.callPackage ../applications/office/kbibtex { };
 
-  kexi = libsForQt5.callPackage ../applications/office/kexi { };
-
   kiwix = libsForQt5.callPackage ../applications/misc/kiwix { };
 
   kiwix-tools = callPackage ../applications/misc/kiwix/tools.nix { };
