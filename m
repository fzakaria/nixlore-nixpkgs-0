From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] material-kwin-decoration: migrate to by-name
Date: Tue, 29 Jul 2025 14:25:10 +0000
Message-ID: <429365.patch.90adcba21336@nixpkgs.nixlore.dev>
In-Reply-To: <429365@nixpkgs.nixlore.dev>
References: <429365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429365/commits/90adcba2133616da92370ba5a5246be1c58dbe86
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

material-kwin-decoration: move out of toplevel
---
 .../ma/material-kwin-decoration/package.nix   | 59 +++++++++++++++++
 .../material-kwin-decoration/default.nix      | 65 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 59 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/ma/material-kwin-decoration/package.nix
 delete mode 100644 pkgs/data/themes/material-kwin-decoration/default.nix

diff --git a/pkgs/by-name/ma/material-kwin-decoration/package.nix b/pkgs/by-name/ma/material-kwin-decoration/package.nix
new file mode 100644
index 000000000000..6d005b7a838d
--- /dev/null
+++ b/pkgs/by-name/ma/material-kwin-decoration/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "material-kwin-decoration";
+  version = "7-unstable-2023-01-15";
+
+  src = fetchFromGitHub {
+    owner = "Zren";
+    repo = "material-decoration";
+    rev = "0e989e5b815b64ee5bca989f983da68fa5556644";
+    hash = "sha256-Ncn5jxkuN4ZBWihfycdQwpJ0j4sRpBGMCl6RNiH4mXg=";
+  };
+
+  # Remove -Werror since it uses deprecated methods
+  postPatch = ''
+    substituteInPlace ./CMakeLists.txt \
+      --replace "add_definitions (-Wall -Werror)" "add_definitions (-Wall)"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ (with libsForQt5; [
+    extra-cmake-modules
+    wrapQtAppsHook
+  ]);
+
+  buildInputs = with libsForQt5; [
+    qtx11extras
+    kcoreaddons
+    kguiaddons
+    kdecoration
+    kconfig
+    kconfigwidgets
+    kwindowsystem
+    kiconthemes
+    kwayland
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater {
+      tagPrefix = "v";
+    };
+  };
+
+  meta = {
+    description = "Material-ish window decoration theme for KWin";
+    homepage = "https://github.com/Zren/material-decoration";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ nickcao ];
+  };
+}
diff --git a/pkgs/data/themes/material-kwin-decoration/default.nix b/pkgs/data/themes/material-kwin-decoration/default.nix
deleted file mode 100644
index 037a786a5b5f..000000000000
--- a/pkgs/data/themes/material-kwin-decoration/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  extra-cmake-modules,
-  qtx11extras,
-  kcoreaddons,
-  kguiaddons,
-  kconfig,
-  kdecoration,
-  kconfigwidgets,
-  kwindowsystem,
-  kiconthemes,
-  kwayland,
-  unstableGitUpdater,
-}:
-
-mkDerivation {
-  pname = "material-kwin-decoration";
-  version = "7-unstable-2023-01-15";
-
-  src = fetchFromGitHub {
-    owner = "Zren";
-    repo = "material-decoration";
-    rev = "0e989e5b815b64ee5bca989f983da68fa5556644";
-    sha256 = "sha256-Ncn5jxkuN4ZBWihfycdQwpJ0j4sRpBGMCl6RNiH4mXg=";
-  };
-
-  # Remove -Werror since it uses deprecated methods
-  postPatch = ''
-    substituteInPlace ./CMakeLists.txt \
-      --replace "add_definitions (-Wall -Werror)" "add_definitions (-Wall)"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-  ];
-
-  buildInputs = [
-    qtx11extras
-    kcoreaddons
-    kguiaddons
-    kdecoration
-    kconfig
-    kconfigwidgets
-    kwindowsystem
-    kiconthemes
-    kwayland
-  ];
-
-  passthru = {
-    updateScript = unstableGitUpdater {
-      tagPrefix = "v";
-    };
-  };
-
-  meta = with lib; {
-    description = "Material-ish window decoration theme for KWin";
-    homepage = "https://github.com/Zren/material-decoration";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ nickcao ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..0b93384f6faf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11520,8 +11520,6 @@ with pkgs;
     inherit (kdePackages) breeze-icons;
   };
 
-  material-kwin-decoration = libsForQt5.callPackage ../data/themes/material-kwin-decoration { };
-
   mplus-outline-fonts = recurseIntoAttrs (callPackage ../data/fonts/mplus-outline-fonts { });
 
   noto-fonts-cjk-serif-static = callPackage ../by-name/no/noto-fonts-cjk-serif/package.nix {
