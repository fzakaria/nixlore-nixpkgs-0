From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] goldendict-ng: move to by-name
Date: Sat, 31 Jan 2026 21:26:34 +0000
Message-ID: <485734.patch.74297e1ac8b7@nixpkgs.nixlore.dev>
In-Reply-To: <485734@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734/commits/74297e1ac8b761024c11d8e8cb413777cbc9789a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/goldendict-ng/default.nix            | 102 ------------------
 pkgs/by-name/go/goldendict-ng/package.nix     |  95 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 -
 3 files changed, 95 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/misc/goldendict-ng/default.nix
 create mode 100644 pkgs/by-name/go/goldendict-ng/package.nix

diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
deleted file mode 100644
index 3083af21c1da..000000000000
--- a/pkgs/applications/misc/goldendict-ng/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  libvorbis,
-  libeb,
-  hunspell,
-  opencc,
-  xapian,
-  libzim,
-  lzo,
-  xz,
-  tomlplusplus,
-  fmt,
-  bzip2,
-  libiconv,
-  libxtst,
-  qtbase,
-  qtsvg,
-  qtwebengine,
-  qttools,
-  qtwayland,
-  qt5compat,
-  qtmultimedia,
-  wrapQtAppsHook,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "goldendict-ng";
-  version = "25.10.2";
-
-  src = fetchFromGitHub {
-    owner = "xiaoyifang";
-    repo = "goldendict-ng";
-    tag = "v${finalAttrs.version}-Release.673d1b90";
-    hash = "sha256-afzMUko09vGmQvu6sob8jYfVUvQECoUdAmIbLIoh1Dw=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    wrapQtAppsHook
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-    qttools
-    qtwebengine
-    qt5compat
-    qtmultimedia
-    qtwayland
-    libvorbis
-    tomlplusplus
-    fmt
-    hunspell
-    xz
-    lzo
-    libxtst
-    bzip2
-    libiconv
-    opencc
-    libeb
-    xapian
-    libzim
-  ];
-
-  # Prevent double wrapping of wrapQtApps and wrapGApps
-  dontWrapGApps = true;
-
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  cmakeFlags = [
-    "-DWITH_XAPIAN=ON"
-    "-DWITH_ZIM=ON"
-    "-DWITH_FFMPEG_PLAYER=OFF"
-    "-DWITH_EPWING_SUPPORT=ON"
-    "-DUSE_SYSTEM_FMT=ON"
-    "-DUSE_SYSTEM_TOML=ON"
-  ];
-
-  meta = {
-    homepage = "https://xiaoyifang.github.io/goldendict-ng/";
-    description = "Advanced multi-dictionary lookup program";
-    platforms = lib.platforms.linux;
-    mainProgram = "goldendict";
-    maintainers = with lib.maintainers; [
-      slbtty
-      michojel
-      linsui
-    ];
-    license = lib.licenses.gpl3Plus;
-  };
-})
diff --git a/pkgs/by-name/go/goldendict-ng/package.nix b/pkgs/by-name/go/goldendict-ng/package.nix
new file mode 100644
index 000000000000..600081eb7b6e
--- /dev/null
+++ b/pkgs/by-name/go/goldendict-ng/package.nix
@@ -0,0 +1,95 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  libvorbis,
+  libeb,
+  hunspell,
+  opencc,
+  xapian,
+  libzim,
+  lzo,
+  xz,
+  tomlplusplus,
+  fmt,
+  bzip2,
+  libiconv,
+  libxtst,
+  qt6,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "goldendict-ng";
+  version = "25.10.2";
+
+  src = fetchFromGitHub {
+    owner = "xiaoyifang";
+    repo = "goldendict-ng";
+    tag = "v${finalAttrs.version}-Release.673d1b90";
+    hash = "sha256-afzMUko09vGmQvu6sob8jYfVUvQECoUdAmIbLIoh1Dw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qtwebengine
+    qt6.qt5compat
+    qt6.qtmultimedia
+    qt6.qtwayland
+    libvorbis
+    tomlplusplus
+    fmt
+    hunspell
+    xz
+    lzo
+    libxtst
+    bzip2
+    libiconv
+    opencc
+    libeb
+    xapian
+    libzim
+  ];
+
+  # Prevent double wrapping of wrapQtApps and wrapGApps
+  dontWrapGApps = true;
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  cmakeFlags = [
+    "-DWITH_XAPIAN=ON"
+    "-DWITH_ZIM=ON"
+    "-DWITH_FFMPEG_PLAYER=OFF"
+    "-DWITH_EPWING_SUPPORT=ON"
+    "-DUSE_SYSTEM_FMT=ON"
+    "-DUSE_SYSTEM_TOML=ON"
+  ];
+
+  meta = {
+    homepage = "https://xiaoyifang.github.io/goldendict-ng/";
+    description = "Advanced multi-dictionary lookup program";
+    platforms = lib.platforms.linux;
+    mainProgram = "goldendict";
+    maintainers = with lib.maintainers; [
+      slbtty
+      michojel
+      linsui
+    ];
+    license = lib.licenses.gpl3Plus;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c87b3f879ff8..28e8a7fe7623 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9823,7 +9823,6 @@ with pkgs;
   gnuradioPackages = recurseIntoAttrs gnuradio.pkgs;
 
   goldendict = libsForQt5.callPackage ../applications/misc/goldendict { };
-  goldendict-ng = qt6Packages.callPackage ../applications/misc/goldendict-ng { };
 
   inherit (ocamlPackages) google-drive-ocamlfuse;
 
