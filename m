From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] maia-icon-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:34 +0000
Message-ID: <468303.patch.a8dd36b2f6c9@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/a8dd36b2f6c9dfd3ba04fbb2ec07edfbbc5d3795
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maia-icon-theme/package.nix | 60 ++++++++++++++++++++
 pkgs/data/icons/maia-icon-theme/default.nix | 61 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 60 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/ma/maia-icon-theme/package.nix
 delete mode 100644 pkgs/data/icons/maia-icon-theme/default.nix

diff --git a/pkgs/by-name/ma/maia-icon-theme/package.nix b/pkgs/by-name/ma/maia-icon-theme/package.nix
new file mode 100644
index 000000000000..818a8cf9f167
--- /dev/null
+++ b/pkgs/by-name/ma/maia-icon-theme/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  extra-cmake-modules,
+  gtk3,
+  hicolor-icon-theme,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "maia-icon-theme";
+  version = "2018-02-24";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.manjaro.org";
+    group = "artwork";
+    owner = "themes";
+    repo = "maia";
+    rev = "b61312cc80cb9d12b0d8a55b3e61668eb6b77d2d";
+    sha256 = "1g98snlh96z4sqw9sfd7fxgamh45pcj3lh1kcmng7mirvrcn2pam";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    gtk3
+    libsForQt5.plasma-framework
+    libsForQt5.kwindowsystem
+  ];
+
+  propagatedBuildInputs = [
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  dontWrapQtApps = true;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace {icons,icons-dark}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  postInstall = ''
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+  '';
+
+  meta = {
+    description = "Icons based on Breeze and Super Flat Remix";
+    homepage = "https://gitlab.manjaro.org/artwork/themes/maia";
+    license = lib.licenses.lgpl3;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/data/icons/maia-icon-theme/default.nix b/pkgs/data/icons/maia-icon-theme/default.nix
deleted file mode 100644
index 2d087781d1ba..000000000000
--- a/pkgs/data/icons/maia-icon-theme/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  extra-cmake-modules,
-  gtk3,
-  plasma-framework,
-  kwindowsystem,
-  hicolor-icon-theme,
-}:
-
-stdenv.mkDerivation {
-  pname = "maia-icon-theme";
-  version = "2018-02-24";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.manjaro.org";
-    group = "artwork";
-    owner = "themes";
-    repo = "maia";
-    rev = "b61312cc80cb9d12b0d8a55b3e61668eb6b77d2d";
-    sha256 = "1g98snlh96z4sqw9sfd7fxgamh45pcj3lh1kcmng7mirvrcn2pam";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    gtk3
-    plasma-framework
-    kwindowsystem
-  ];
-
-  propagatedBuildInputs = [
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  dontWrapQtApps = true;
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.0.0 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace {icons,icons-dark}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  postInstall = ''
-    for theme in $out/share/icons/*; do
-      gtk-update-icon-cache $theme
-    done
-  '';
-
-  meta = with lib; {
-    description = "Icons based on Breeze and Super Flat Remix";
-    homepage = "https://gitlab.manjaro.org/artwork/themes/maia";
-    license = licenses.lgpl3;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 12e579569a43..9e253086941a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10406,8 +10406,6 @@ with pkgs;
   # lohit-fonts.kashmiri lohit-fonts.konkani lohit-fonts.maithili lohit-fonts.sindhi
   lohit-fonts = recurseIntoAttrs (callPackages ../data/fonts/lohit-fonts { });
 
-  maia-icon-theme = libsForQt5.callPackage ../data/icons/maia-icon-theme { };
-
   marwaita-icons = callPackage ../by-name/ma/marwaita-icons/package.nix {
     inherit (kdePackages) breeze-icons;
   };
