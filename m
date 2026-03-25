From: "SandWood Jones" <sandwoodjones@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mauiman, mauikit: init at 4.0.2
Date: Wed, 25 Mar 2026 01:24:21 +0000
Message-ID: <503209.patch.d0734f100aca@nixpkgs.nixlore.dev>
In-Reply-To: <503209@nixpkgs.nixlore.dev>
References: <503209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503209/commits/d0734f100aca4490064e7f50dd5f7474355a2750
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mauikit/package.nix | 54 +++++++++++++++++++++++++++++
 pkgs/by-name/ma/mauiman/package.nix | 45 ++++++++++++++++++++++++
 pkgs/top-level/aliases.nix          |  2 --
 3 files changed, 99 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/ma/mauikit/package.nix
 create mode 100644 pkgs/by-name/ma/mauiman/package.nix

diff --git a/pkgs/by-name/ma/mauikit/package.nix b/pkgs/by-name/ma/mauikit/package.nix
new file mode 100644
index 000000000000..5c66a324a296
--- /dev/null
+++ b/pkgs/by-name/ma/mauikit/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  extra-cmake-modules,
+  qt6,
+  kdePackages,
+  mauiman,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mauikit";
+  version = "4.0.2";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "maui";
+    repo = "mauikit";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OHP7aDNaf/iJ/6lfY5jFlEKgdow0sD0vMCyjLhT6Y1A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    kdePackages.ki18n
+    kdePackages.kcoreaddons
+    kdePackages.knotifications
+    kdePackages.kwindowsystem
+    mauiman
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+    "-DBUILD_DEMO=OFF"
+    "-DBUNDLE_LUV_ICONS=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  meta = {
+    description = "Toolkit for multi-adaptable user interfaces";
+    homepage = "https://invent.kde.org/maui/mauikit";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sandwoodjones ];
+  };
+})
diff --git a/pkgs/by-name/ma/mauiman/package.nix b/pkgs/by-name/ma/mauiman/package.nix
new file mode 100644
index 000000000000..8bdcd19ca8e5
--- /dev/null
+++ b/pkgs/by-name/ma/mauiman/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  extra-cmake-modules,
+  qt6,
+  kdePackages,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mauiman";
+  version = "4.0.2";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "maui";
+    repo = "mauiman";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1ia06/haUeb27p11EwDdJ/am5VDUzb9Up0/PgDplluQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    kdePackages.kdbusaddons
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_TESTING=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
+  ];
+
+  meta = {
+    description = "Maui manager library - server and library";
+    homepage = "https://invent.kde.org/maui/mauiman";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.sandwoodjones ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9718610bf171..8d3d293d2a48 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -147,7 +147,6 @@ let
       lightly
       mailcommon
       mailimporter
-      mauikit
       mauikit-accounts
       mauikit-calendar
       mauikit-documents
@@ -155,7 +154,6 @@ let
       mauikit-imagetools
       mauikit-terminal
       mauikit-texteditor
-      mauiman
       mbox-importer
       messagelib
       oxygen-sounds
