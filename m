From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] pokefinder: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:31 +0000
Message-ID: <483842.patch.bc59787bc1c9@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/bc59787bc1c93ee97061d024f0498ccc5371fd7b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/po/pokefinder/package.nix        | 89 ++++++++++++++++++
 .../po/pokefinder/set-desktop-file-name.patch | 12 +++
 pkgs/tools/games/pokefinder/default.nix       | 93 -------------------
 .../pokefinder/set-desktop-file-name.patch    | 12 ---
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 101 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/po/pokefinder/package.nix
 create mode 100644 pkgs/by-name/po/pokefinder/set-desktop-file-name.patch
 delete mode 100644 pkgs/tools/games/pokefinder/default.nix
 delete mode 100644 pkgs/tools/games/pokefinder/set-desktop-file-name.patch

diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
new file mode 100644
index 000000000000..8755f55770f4
--- /dev/null
+++ b/pkgs/by-name/po/pokefinder/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  copyDesktopItems,
+  makeDesktopItem,
+  fetchFromGitHub,
+  cmake,
+  python3,
+  qt6,
+  imagemagick,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pokefinder";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Admiral-Fish";
+    repo = "PokeFinder";
+    rev = "v${version}";
+    sha256 = "wjHqox0Vxc73/UTcE7LSo/cG9o4eOqkcjTIW99BxsAc=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    ./set-desktop-file-name.patch
+  ];
+
+  postPatch = ''
+    patchShebangs Source/Core/Resources/
+  '';
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
+    mkdir -p $out/Applications
+    cp -R Source/PokeFinder.app $out/Applications
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    install -D Source/PokeFinder $out/bin/PokeFinder
+    mkdir -p $out/share/pixmaps
+    convert "$src/Source/Form/Images/pokefinder.ico[-1]" $out/share/pixmaps/pokefinder.png
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    python3
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    copyDesktopItems
+    imagemagick
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "pokefinder";
+      exec = "PokeFinder";
+      icon = "pokefinder";
+      comment = "Cross platform Pokémon RNG tool";
+      desktopName = "PokéFinder";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ qt6.qtwayland ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    homepage = "https://github.com/Admiral-Fish/PokeFinder";
+    description = "Cross platform Pokémon RNG tool";
+    mainProgram = "PokeFinder";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ leo60228 ];
+  };
+}
diff --git a/pkgs/by-name/po/pokefinder/set-desktop-file-name.patch b/pkgs/by-name/po/pokefinder/set-desktop-file-name.patch
new file mode 100644
index 000000000000..e22046f6fd0a
--- /dev/null
+++ b/pkgs/by-name/po/pokefinder/set-desktop-file-name.patch
@@ -0,0 +1,12 @@
+diff --git a/Source/main.cpp b/Source/main.cpp
+index 3e58a381..2e7e4a86 100644
+--- a/Source/main.cpp
++++ b/Source/main.cpp
+@@ -69,6 +69,7 @@ int main(int argc, char *argv[])
+ {
+     QApplication a(argc, argv);
+     a.setApplicationName("PokeFinder");
++    a.setDesktopFileName("pokefinder");
+     a.setOrganizationName("PokeFinder Team");
+ 
+     Q_INIT_RESOURCE(resources);
diff --git a/pkgs/tools/games/pokefinder/default.nix b/pkgs/tools/games/pokefinder/default.nix
deleted file mode 100644
index f291d461e23e..000000000000
--- a/pkgs/tools/games/pokefinder/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  copyDesktopItems,
-  makeDesktopItem,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  python3,
-  qtbase,
-  qttools,
-  qtwayland,
-  imagemagick,
-  wrapQtAppsHook,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pokefinder";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "Admiral-Fish";
-    repo = "PokeFinder";
-    rev = "v${version}";
-    sha256 = "wjHqox0Vxc73/UTcE7LSo/cG9o4eOqkcjTIW99BxsAc=";
-    fetchSubmodules = true;
-  };
-
-  patches = [
-    ./set-desktop-file-name.patch
-  ];
-
-  postPatch = ''
-    patchShebangs Source/Core/Resources/
-  '';
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin) ''
-    mkdir -p $out/Applications
-    cp -R Source/PokeFinder.app $out/Applications
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    install -D Source/PokeFinder $out/bin/PokeFinder
-    mkdir -p $out/share/pixmaps
-    convert "$src/Source/Form/Images/pokefinder.ico[-1]" $out/share/pixmaps/pokefinder.png
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    python3
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    copyDesktopItems
-    imagemagick
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "pokefinder";
-      exec = "PokeFinder";
-      icon = "pokefinder";
-      comment = "Cross platform Pokémon RNG tool";
-      desktopName = "PokéFinder";
-      categories = [ "Utility" ];
-    })
-  ];
-
-  buildInputs = [
-    qtbase
-    qttools
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ qtwayland ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = {
-    homepage = "https://github.com/Admiral-Fish/PokeFinder";
-    description = "Cross platform Pokémon RNG tool";
-    mainProgram = "PokeFinder";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ leo60228 ];
-  };
-}
diff --git a/pkgs/tools/games/pokefinder/set-desktop-file-name.patch b/pkgs/tools/games/pokefinder/set-desktop-file-name.patch
deleted file mode 100644
index e22046f6fd0a..000000000000
--- a/pkgs/tools/games/pokefinder/set-desktop-file-name.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Source/main.cpp b/Source/main.cpp
-index 3e58a381..2e7e4a86 100644
---- a/Source/main.cpp
-+++ b/Source/main.cpp
-@@ -69,6 +69,7 @@ int main(int argc, char *argv[])
- {
-     QApplication a(argc, argv);
-     a.setApplicationName("PokeFinder");
-+    a.setDesktopFileName("pokefinder");
-     a.setOrganizationName("PokeFinder Team");
- 
-     Q_INIT_RESOURCE(resources);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca13df5fe111..39a2b6c7aa9f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10943,8 +10943,6 @@ with pkgs;
 
   plover = recurseIntoAttrs (libsForQt5.callPackage ../applications/misc/plover { });
 
-  pokefinder = qt6Packages.callPackage ../tools/games/pokefinder { };
-
   pothos = libsForQt5.callPackage ../applications/radio/pothos { };
 
   # perhaps there are better apps for this task? It's how I had configured my previous system.
