From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alice-tools: move to by-name
Date: Sun, 28 Dec 2025 23:32:04 +0000
Message-ID: <474910.patch.49e4dad9e9ba@nixpkgs.nixlore.dev>
In-Reply-To: <474910@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910/commits/49e4dad9e9ba985124b3221806f67378467c5043
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alice-tools/package.nix  | 107 +++++++++++++++++++++++
 pkgs/tools/games/alice-tools/default.nix | 107 -----------------------
 pkgs/top-level/all-packages.nix          |   6 +-
 3 files changed, 110 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/al/alice-tools/package.nix
 delete mode 100644 pkgs/tools/games/alice-tools/default.nix

diff --git a/pkgs/by-name/al/alice-tools/package.nix b/pkgs/by-name/al/alice-tools/package.nix
new file mode 100644
index 000000000000..b70300a65871
--- /dev/null
+++ b/pkgs/by-name/al/alice-tools/package.nix
@@ -0,0 +1,107 @@
+{
+  stdenv,
+  lib,
+  gitUpdater,
+  testers,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  bison,
+  flex,
+  libiconv,
+  libpng,
+  libjpeg,
+  libwebp,
+  zlib,
+  withGUI ? true,
+  qtbase ? null,
+  wrapQtAppsHook ? null,
+}:
+
+assert withGUI -> qtbase != null && wrapQtAppsHook != null;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "alice-tools" + lib.optionalString withGUI "-qt${lib.versions.major qtbase.version}";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "nunuhara";
+    repo = "alice-tools";
+    rev = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-DazWnBeI5XShkIx41GFZLP3BbE0O8T9uflvKIZUXCHo=";
+  };
+
+  postPatch = lib.optionalString (withGUI && lib.versionAtLeast qtbase.version "6.0") ''
+    # Use Meson's Qt6 module
+    substituteInPlace src/meson.build \
+      --replace qt5 qt6
+
+    # For some reason Meson uses QMake instead of pkg-config detection method for Qt6 on Darwin, which gives wrong search paths for tools
+    export PATH=${qtbase.dev}/libexec:$PATH
+  '';
+
+  mesonFlags = lib.optionals (withGUI && lib.versionAtLeast qtbase.version "6.0") [
+    # Qt6 requires at least C++17, project uses compiler's default, default too old on Darwin & aarch64-linux
+    "-Dcpp_std=c++17"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    bison
+    flex
+  ]
+  ++ lib.optionals withGUI [
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libiconv
+    libpng
+    libjpeg
+    libwebp
+    zlib
+  ]
+  ++ lib.optionals withGUI [
+    qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  # Default install step only installs a static library of a build dependency
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 src/alice $out/bin/alice
+  ''
+  + lib.optionalString withGUI ''
+    install -Dm755 src/galice $out/bin/galice
+    wrapQtApp $out/bin/galice
+  ''
+  + ''
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command =
+        lib.optionalString withGUI "env QT_QPA_PLATFORM=minimal "
+        + "${lib.getExe finalAttrs.finalPackage} --version";
+    };
+  };
+
+  meta = {
+    description = "Tools for extracting/editing files from AliceSoft games";
+    homepage = "https://github.com/nunuhara/alice-tools";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    mainProgram = if withGUI then "galice" else "alice";
+  };
+})
diff --git a/pkgs/tools/games/alice-tools/default.nix b/pkgs/tools/games/alice-tools/default.nix
deleted file mode 100644
index b70300a65871..000000000000
--- a/pkgs/tools/games/alice-tools/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  stdenv,
-  lib,
-  gitUpdater,
-  testers,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  bison,
-  flex,
-  libiconv,
-  libpng,
-  libjpeg,
-  libwebp,
-  zlib,
-  withGUI ? true,
-  qtbase ? null,
-  wrapQtAppsHook ? null,
-}:
-
-assert withGUI -> qtbase != null && wrapQtAppsHook != null;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "alice-tools" + lib.optionalString withGUI "-qt${lib.versions.major qtbase.version}";
-  version = "0.13.0";
-
-  src = fetchFromGitHub {
-    owner = "nunuhara";
-    repo = "alice-tools";
-    rev = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-DazWnBeI5XShkIx41GFZLP3BbE0O8T9uflvKIZUXCHo=";
-  };
-
-  postPatch = lib.optionalString (withGUI && lib.versionAtLeast qtbase.version "6.0") ''
-    # Use Meson's Qt6 module
-    substituteInPlace src/meson.build \
-      --replace qt5 qt6
-
-    # For some reason Meson uses QMake instead of pkg-config detection method for Qt6 on Darwin, which gives wrong search paths for tools
-    export PATH=${qtbase.dev}/libexec:$PATH
-  '';
-
-  mesonFlags = lib.optionals (withGUI && lib.versionAtLeast qtbase.version "6.0") [
-    # Qt6 requires at least C++17, project uses compiler's default, default too old on Darwin & aarch64-linux
-    "-Dcpp_std=c++17"
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    bison
-    flex
-  ]
-  ++ lib.optionals withGUI [
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libiconv
-    libpng
-    libjpeg
-    libwebp
-    zlib
-  ]
-  ++ lib.optionals withGUI [
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  # Default install step only installs a static library of a build dependency
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 src/alice $out/bin/alice
-  ''
-  + lib.optionalString withGUI ''
-    install -Dm755 src/galice $out/bin/galice
-    wrapQtApp $out/bin/galice
-  ''
-  + ''
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = gitUpdater { };
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command =
-        lib.optionalString withGUI "env QT_QPA_PLATFORM=minimal "
-        + "${lib.getExe finalAttrs.finalPackage} --version";
-    };
-  };
-
-  meta = {
-    description = "Tools for extracting/editing files from AliceSoft games";
-    homepage = "https://github.com/nunuhara/alice-tools";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    mainProgram = if withGUI then "galice" else "alice";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c710b9473bd4..ed09a65de2a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -988,13 +988,13 @@ with pkgs;
     akkuPackages
     ;
 
-  alice-tools = callPackage ../tools/games/alice-tools {
+  alice-tools = callPackage ../by-name/al/alice-tools/package.nix {
     withGUI = false;
   };
 
-  alice-tools-qt5 = libsForQt5.callPackage ../tools/games/alice-tools { };
+  alice-tools-qt5 = libsForQt5.callPackage ../by-name/al/alice-tools/package.nix { };
 
-  alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
+  alice-tools-qt6 = qt6Packages.callPackage ../by-name/al/alice-tools/package.nix { };
 
   auditwheel = with python3Packages; toPythonApplication auditwheel;
 
