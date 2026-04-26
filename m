From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/44] kdesvn: drop
Date: Sun, 26 Apr 2026 12:56:44 +0000
Message-ID: <513691.patch.52edaba901fc@nixpkgs.nixlore.dev>
In-Reply-To: <513691@nixpkgs.nixlore.dev>
References: <513691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513691/commits/52edaba901fc6eaf9e5bca0c549ea81da53be47f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdesvn/package.nix | 79 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 79 deletions(-)
 delete mode 100644 pkgs/by-name/kd/kdesvn/package.nix

diff --git a/pkgs/by-name/kd/kdesvn/package.nix b/pkgs/by-name/kd/kdesvn/package.nix
deleted file mode 100644
index eba7462c7c7a..000000000000
--- a/pkgs/by-name/kd/kdesvn/package.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  cmake,
-  qt5,
-  apr,
-  aprutil,
-  subversion,
-  subversionClient,
-  libsForQt5,
-  extra-cmake-modules,
-}:
-
-stdenv.mkDerivation {
-  pname = "kdesvn";
-  version = "2.1";
-
-  src = fetchFromGitLab {
-    domain = "invent.kde.org";
-    owner = "sdk";
-    repo = "kdesvn";
-    rev = "2028bc2f3621510db05e437e33f5cc225a7cd16b";
-    hash = "sha256-IaERXT648v2nTW89V6gpf7Dt95GJd92QmC50de+Knq8=";
-  };
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  cmakeFlags = [
-    "-DSUBVERSION_INSTALL_PATH=${lib.getDev subversion}"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    qt5.wrapQtAppsHook
-    apr.dev
-    aprutil.dev
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    qt5.qtbase
-    subversion
-    subversionClient
-    libsForQt5.kbookmarks
-    libsForQt5.kcodecs
-    libsForQt5.kcompletion
-    libsForQt5.kconfig
-    libsForQt5.kconfigwidgets
-    libsForQt5.kcoreaddons
-    libsForQt5.kdbusaddons
-    libsForQt5.kdoctools
-    libsForQt5.ki18n
-    libsForQt5.kiconthemes
-    libsForQt5.kitemviews
-    libsForQt5.kjobwidgets
-    libsForQt5.kio
-    libsForQt5.knotifications
-    libsForQt5.kparts
-    libsForQt5.kservice
-    libsForQt5.ktextwidgets
-    libsForQt5.kwallet
-    libsForQt5.kwidgetsaddons
-    libsForQt5.kxmlgui
-  ];
-
-  meta = {
-    homepage = "https://invent.kde.org/sdk/kdesvn";
-    platforms = lib.platforms.unix;
-    badPlatforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ bot-wxt1221 ];
-    mainProgram = "kdesvn";
-    description = "Subversion client by KDE";
-    license = lib.licenses.agpl3Plus;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e6c18937982d..b39fe34e6a92 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1023,6 +1023,7 @@ mapAliases {
   kchmviewer = throw "'kchmviewer' has been removed as it was unmaintained upstream since 2022 and depended on qt5 webengine. Consider switching to 'uchmviewer', a fork of 'kchmviewer'."; # Added 2026-02-10
   kcli = throw "kcli has been removed because it has been marked as broken since at least November 2024."; # Added 2025-09-28
   kdeltacht = throw "'kdeltachat' has been removed as it depended on EOL qt5 webengine and was unmaintained"; # Added 2026-04-17
+  kdesvn = throw "'kdesvn' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   keepkey_agent = throw "'keepkey_agent' has been renamed to/replaced by 'keepkey-agent'"; # Converted to throw 2025-10-27
   keydb = throw "'keydb' has been removed as it was broken, vulnerable, and unmaintained upstream"; # Added 2025-11-08
   kgx = throw "'kgx' has been renamed to/replaced by 'gnome-console'"; # Converted to throw 2025-10-27
