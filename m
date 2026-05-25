From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] klayout: migrate to by-name
Date: Mon, 25 May 2026 16:02:24 +0000
Message-ID: <524077.patch.e8f0c54d4bb8@nixpkgs.nixlore.dev>
In-Reply-To: <524077@nixpkgs.nixlore.dev>
References: <524077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524077/commits/e8f0c54d4bb83da8dc56372d88950f8b94c73487
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/klayout/default.nix | 139 ---------------------
 pkgs/by-name/kl/klayout/package.nix        | 133 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   2 -
 3 files changed, 133 insertions(+), 141 deletions(-)
 delete mode 100644 pkgs/applications/misc/klayout/default.nix
 create mode 100644 pkgs/by-name/kl/klayout/package.nix

diff --git a/pkgs/applications/misc/klayout/default.nix b/pkgs/applications/misc/klayout/default.nix
deleted file mode 100644
index be1903c6310f..000000000000
--- a/pkgs/applications/misc/klayout/default.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  nix-update-script,
-  python3,
-  python3Packages,
-  ruby,
-  which,
-  perl,
-  libgit2,
-  libpng,
-  expat,
-  curl,
-  zlib,
-  wrapQtAppsHook,
-  qmake,
-  qtbase,
-  qtmultimedia,
-  qtsvg,
-  qttools,
-  qt5compat,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "klayout";
-  version = "0.30.8";
-
-  src = fetchFromGitHub {
-    owner = "KLayout";
-    repo = "klayout";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-RjMH6hrc0jyCLgG1D6cztBp5Fb3W5HgTxVTfI2bxgCs=";
-  };
-
-  strictDeps = true;
-
-  postPatch = ''
-    patchShebangs --build .
-  '';
-
-  dontUseQmakeConfigure = true;
-  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
-
-  nativeBuildInputs = [
-    (python3.withPackages (ps: [ ps.tomli ]))
-    installShellFiles
-    perl
-    ruby
-    which
-    wrapQtAppsHook
-    qmake
-    qtbase
-    qtmultimedia
-    qtsvg
-    qttools
-    qt5compat
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtsvg
-    qttools
-    qt5compat
-    libgit2
-    libpng
-    expat
-    curl
-    zlib
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    mkdir -p $out/lib
-
-    ./build.sh \
-      -prefix $out/lib \
-      -option "-j$NIX_BUILD_CORES" \
-      -rpath $out/lib \
-      -libpng \
-      -libcurl \
-      -libexpat
-
-    runHook postBuild
-  '';
-
-  postBuild =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -Dm444 etc/klayout.desktop -t $out/share/applications
-      install -Dm444 etc/logo.png $out/share/icons/hicolor/256x256/apps/klayout.png
-
-      installBin $out/lib/klayout
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      mv $out/lib/klayout.app $out/Applications/
-    '';
-
-  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    exec_name=$out/Applications/klayout.app/Contents/MacOS/klayout
-
-    for lib in $out/lib/libklayout_*.0.dylib; do
-      base_name=$(basename $lib)
-      install_name_tool -change "$base_name" "@rpath/$base_name" "$exec_name"
-    done
-
-    wrapQtApp "$out/Applications/klayout.app/Contents/MacOS/klayout"
-  '';
-
-  env = {
-    NIX_CFLAGS_COMPILE = toString [ "-Wno-parentheses" ];
-    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
-  };
-
-  # Installation is handled manually in buildPhase/postBuild via build.sh -prefix
-  dontInstall = true;
-
-  # Fix for: "gsiDeclQMessageLogger.cc: error: format not a string literal"
-  hardeningDisable = [ "format" ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = {
-      pythonPackage = python3Packages.klayout;
-    };
-  };
-
-  meta = {
-    description = "High performance layout viewer and editor with support for GDS and OASIS";
-    mainProgram = "klayout";
-    license = with lib.licenses; [ gpl2Plus ];
-    homepage = "https://www.klayout.de/";
-    changelog = "https://www.klayout.de/development.html#${finalAttrs.version}";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/kl/klayout/package.nix b/pkgs/by-name/kl/klayout/package.nix
new file mode 100644
index 000000000000..4c9bf9a24672
--- /dev/null
+++ b/pkgs/by-name/kl/klayout/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+  python3,
+  python3Packages,
+  ruby,
+  which,
+  perl,
+  libgit2,
+  libpng,
+  expat,
+  curl,
+  zlib,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "klayout";
+  version = "0.30.8";
+
+  src = fetchFromGitHub {
+    owner = "KLayout";
+    repo = "klayout";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-RjMH6hrc0jyCLgG1D6cztBp5Fb3W5HgTxVTfI2bxgCs=";
+  };
+
+  strictDeps = true;
+
+  postPatch = ''
+    patchShebangs --build .
+  '';
+
+  dontUseQmakeConfigure = true;
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  nativeBuildInputs = [
+    (python3.withPackages (ps: [ ps.tomli ]))
+    installShellFiles
+    perl
+    ruby
+    which
+    qt6.wrapQtAppsHook
+    qt6.qmake
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qt5compat
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qt5compat
+    libgit2
+    libpng
+    expat
+    curl
+    zlib
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p $out/lib
+
+    ./build.sh \
+      -prefix $out/lib \
+      -option "-j$NIX_BUILD_CORES" \
+      -rpath $out/lib \
+      -libpng \
+      -libcurl \
+      -libexpat
+
+    runHook postBuild
+  '';
+
+  postBuild =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm444 etc/klayout.desktop -t $out/share/applications
+      install -Dm444 etc/logo.png $out/share/icons/hicolor/256x256/apps/klayout.png
+
+      installBin $out/lib/klayout
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/lib/klayout.app $out/Applications/
+    '';
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    exec_name=$out/Applications/klayout.app/Contents/MacOS/klayout
+
+    for lib in $out/lib/libklayout_*.0.dylib; do
+      base_name=$(basename $lib)
+      install_name_tool -change "$base_name" "@rpath/$base_name" "$exec_name"
+    done
+
+    wrapQtApp "$out/Applications/klayout.app/Contents/MacOS/klayout"
+  '';
+
+  env = {
+    NIX_CFLAGS_COMPILE = toString [ "-Wno-parentheses" ];
+    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-headerpad_max_install_names";
+  };
+
+  # Installation is handled manually in buildPhase/postBuild via build.sh -prefix
+  dontInstall = true;
+
+  # Fix for: "gsiDeclQMessageLogger.cc: error: format not a string literal"
+  hardeningDisable = [ "format" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      pythonPackage = python3Packages.klayout;
+    };
+  };
+
+  meta = {
+    description = "High performance layout viewer and editor with support for GDS and OASIS";
+    mainProgram = "klayout";
+    license = with lib.licenses; [ gpl2Plus ];
+    homepage = "https://www.klayout.de/";
+    changelog = "https://www.klayout.de/development.html#${finalAttrs.version}";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02866760494f..69b5292102aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9459,8 +9459,6 @@ with pkgs;
     ;
   k3s = k3s_1_35;
 
-  klayout = qt6Packages.callPackage ../applications/misc/klayout { };
-
   kotatogram-desktop =
     callPackage ../applications/networking/instant-messengers/telegram/kotatogram-desktop
       { };
