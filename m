From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {encfs,pdfsam-basic,razergenie,tytools,vc}: migrate to by-name
Date: Sat, 29 Nov 2025 23:10:19 +0000
Message-ID: <466418.patch.e2e98ff4ef62@nixpkgs.nixlore.dev>
In-Reply-To: <466418@nixpkgs.nixlore.dev>
References: <466418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466418/commits/e2e98ff4ef623ff8669c62f54ef0ee21f1e62e39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 001afb80b70deb43fa33a9c5f10f7c04352b4e57)
---
 .../misc/pdfsam-basic/default.nix             | 97 -------------------
 pkgs/applications/misc/razergenie/default.nix | 82 ----------------
 pkgs/by-name/en/encfs/package.nix             | 73 ++++++++++++++
 pkgs/by-name/pd/pdfsam-basic/package.nix      | 97 +++++++++++++++++++
 pkgs/by-name/ra/razergenie/package.nix        | 82 ++++++++++++++++
 pkgs/by-name/ty/tytools/package.nix           | 56 +++++++++++
 pkgs/by-name/vc/vc/package.nix                | 33 +++++++
 pkgs/development/embedded/tytools/default.nix | 56 -----------
 pkgs/development/libraries/vc/default.nix     | 33 -------
 pkgs/tools/filesystems/encfs/default.nix      | 73 --------------
 pkgs/top-level/all-packages.nix               | 10 --
 11 files changed, 341 insertions(+), 351 deletions(-)
 delete mode 100644 pkgs/applications/misc/pdfsam-basic/default.nix
 delete mode 100644 pkgs/applications/misc/razergenie/default.nix
 create mode 100644 pkgs/by-name/en/encfs/package.nix
 create mode 100644 pkgs/by-name/pd/pdfsam-basic/package.nix
 create mode 100644 pkgs/by-name/ra/razergenie/package.nix
 create mode 100644 pkgs/by-name/ty/tytools/package.nix
 create mode 100644 pkgs/by-name/vc/vc/package.nix
 delete mode 100644 pkgs/development/embedded/tytools/default.nix
 delete mode 100644 pkgs/development/libraries/vc/default.nix
 delete mode 100644 pkgs/tools/filesystems/encfs/default.nix

diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
deleted file mode 100644
index f6b12b600ba7..000000000000
--- a/pkgs/applications/misc/pdfsam-basic/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeDesktopItem,
-  fetchurl,
-  temurin-jre-bin-21,
-  javaPackages,
-  wrapGAppsHook3,
-  dpkg,
-  xorg,
-  gtk3,
-  libGL,
-  alsa-lib,
-  nix-update-script,
-  desktop-file-utils,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "pdfsam-basic";
-  version = "5.4.1";
-
-  src = fetchurl {
-    url = "https://github.com/torakiki/pdfsam/releases/download/v${finalAttrs.version}/pdfsam-basic_${finalAttrs.version}-1_amd64.deb";
-    hash = "sha256-iM0avC0YwxaB2prWbiKJZ9Fzd/HcdDWJg5IWRmNlVkM=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    wrapGAppsHook3
-    desktop-file-utils
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    desktop-file-edit usr/share/applications/pdfsam-basic.desktop \
-         --set-key="Exec" --set-value="pdfsam-basic %F" \
-         --set-key="Path" --set-value="$out/share/pdfsam-basic" \
-         --set-icon="pdfsam-basic"
-       mkdir $out
-       cp -r usr/share $out/share
-       mkdir $out/share/pdfsam-basic
-       cp -r opt/pdfsam-basic/lib $out/share/pdfsam-basic/lib
-       install -Dm0644 opt/pdfsam-basic/splash.png $out/share/pdfsam-basic/splash.png
-       install -Dm0644 opt/pdfsam-basic/icon.svg $out/share/icons/hicolor/scalable/apps/pdfsam-basic.svg
-       mkdir $out/bin
-       makeWrapper ${temurin-jre-bin-21}/bin/java $out/bin/pdfsam-basic \
-         "''${gappsWrapperArgs[@]}" \
-         --set JAVA_HOME ${temurin-jre-bin-21} \
-         --set PDFSAM_JAVA_PATH ${temurin-jre-bin-21} \
-         --prefix LD_LIBRARY_PATH : ${
-           lib.makeLibraryPath [
-             javaPackages.openjfx25 # PDFSam Basic requires JDK 21 and JavaFX 23 https://github.com/torakiki/pdfsam/issues/785#issuecomment-3446564717
-             xorg.libXxf86vm
-             xorg.libXtst
-             gtk3
-             libGL
-             alsa-lib
-           ]
-         } \
-         --add-flags ${
-           lib.escapeShellArg (
-             lib.escapeShellArgs [
-               "--enable-preview"
-               "--module-path"
-               "${placeholder "out"}/share/pdfsam-basic/lib"
-               "--module"
-               "org.pdfsam.basic/org.pdfsam.basic.App"
-               "-Xmx512M"
-               "-splash:${placeholder "out"}/share/pdfsam-basic/splash.png"
-               "-Dapp.name=\"pdfsam-basic\""
-               "-Dapp.pid=\"$$\""
-               "-Dapp.home=\"${placeholder "out"}/share/pdfsam-basic\""
-               "-Dbasedir=\"${placeholder "out"}/share/pdfsam-basic\""
-               "-Dprism.lcdtext=false"
-             ]
-           )
-         }
-    runHook postInstall
-  '';
-
-  dontWrapGApps = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://github.com/torakiki/pdfsam";
-    description = "Multi-platform software designed to extract pages, split, merge, mix and rotate PDF files";
-    mainProgram = "pdfsam-basic";
-    sourceProvenance = with lib.sourceTypes; [
-      binaryBytecode
-      binaryNativeCode
-    ];
-    license = lib.licenses.agpl3Plus;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ _1000101 ];
-  };
-})
diff --git a/pkgs/applications/misc/razergenie/default.nix b/pkgs/applications/misc/razergenie/default.nix
deleted file mode 100644
index 9e72a1dde834..000000000000
--- a/pkgs/applications/misc/razergenie/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  meson,
-  ninja,
-  pkg-config,
-  qt6,
-  cmake,
-}:
-
-let
-  libopenrazer = stdenv.mkDerivation (finalAttrs: {
-    pname = "libopenrazer";
-    version = "0.4.0";
-
-    src = fetchFromGitHub {
-      owner = "z3ntu";
-      repo = "libopenrazer";
-      tag = "v${finalAttrs.version}";
-      hash = "sha256-2RH4mevJS5HaEkb5lDNwoMaMNACXJGUVA5RWSYSsakI=";
-    };
-
-    nativeBuildInputs = [
-      pkg-config
-      meson
-      ninja
-    ];
-
-    buildInputs = [
-      qt6.qtbase
-      qt6.qttools
-    ];
-
-    dontWrapQtApps = true;
-
-    meta = {
-      homepage = "https://github.com/z3ntu/libopenrazer";
-      description = "Qt wrapper around the D-Bus API from OpenRazer";
-      license = lib.licenses.gpl3Plus;
-      platforms = lib.platforms.linux;
-    };
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "razergenie";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "z3ntu";
-    repo = "RazerGenie";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-TxW6IUHmEaNdJPeEGwo57a3EGH6MMyitVTmzStVmZjc=";
-  };
-
-  postUnpack = ''ln -s ${libopenrazer} libopenrazer'';
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qt6.qtbase
-    qt6.qttools
-    libopenrazer
-  ];
-
-  meta = {
-    homepage = "https://github.com/z3ntu/RazerGenie";
-    description = "Qt application for configuring your Razer devices under GNU/Linux";
-    mainProgram = "razergenie";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      f4814n
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/en/encfs/package.nix b/pkgs/by-name/en/encfs/package.nix
new file mode 100644
index 000000000000..abd5279b69d6
--- /dev/null
+++ b/pkgs/by-name/en/encfs/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  perl,
+  gettext,
+  fuse,
+  openssl,
+  tinyxml-2,
+  gtest,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "encfs";
+  version = "1.9.5";
+
+  src = fetchFromGitHub {
+    sha256 = "099rjb02knr6yz7przlnyj62ic0ag5ncs7vvcc36ikyqrmpqsdch";
+    rev = "v${version}";
+    repo = "encfs";
+    owner = "vgough";
+  };
+
+  patches = lib.optionals stdenv.cc.isClang [
+    # Fixes a build failure when building with newer versions of clang.
+    # https://github.com/vgough/encfs/pull/650
+    (fetchpatch {
+      url = "https://github.com/vgough/encfs/commit/406b63bfe234864710d1d23329bf41d48001fbfa.patch";
+      hash = "sha256-VunC5ICRJBgCXqkr7ad7DPzweRJr1bdOpo1LKNCs4zY=";
+    })
+  ];
+
+  buildInputs = [
+    fuse
+    openssl
+    tinyxml-2
+    gtest
+  ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    perl
+    gettext
+  ];
+  strictDeps = true;
+
+  cmakeFlags = [
+    "-DUSE_INTERNAL_TINYXML=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DINSTALL_LIBENCFS=ON"
+
+    # Fix the build with CMake 4.
+    #
+    # Upstream is deprecated, so it won’t be fixed there. We should
+    # probably phase this package out.
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
+  ];
+
+  meta = with lib; {
+    description = "Encrypted filesystem in user-space via FUSE";
+    homepage = "https://vgough.github.io/encfs";
+    license = with licenses; [
+      gpl3Plus
+      lgpl3Plus
+    ];
+    platforms = platforms.unix;
+    # The last successful Darwin Hydra build was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
new file mode 100644
index 000000000000..f6b12b600ba7
--- /dev/null
+++ b/pkgs/by-name/pd/pdfsam-basic/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  makeDesktopItem,
+  fetchurl,
+  temurin-jre-bin-21,
+  javaPackages,
+  wrapGAppsHook3,
+  dpkg,
+  xorg,
+  gtk3,
+  libGL,
+  alsa-lib,
+  nix-update-script,
+  desktop-file-utils,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pdfsam-basic";
+  version = "5.4.1";
+
+  src = fetchurl {
+    url = "https://github.com/torakiki/pdfsam/releases/download/v${finalAttrs.version}/pdfsam-basic_${finalAttrs.version}-1_amd64.deb";
+    hash = "sha256-iM0avC0YwxaB2prWbiKJZ9Fzd/HcdDWJg5IWRmNlVkM=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    wrapGAppsHook3
+    desktop-file-utils
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    desktop-file-edit usr/share/applications/pdfsam-basic.desktop \
+         --set-key="Exec" --set-value="pdfsam-basic %F" \
+         --set-key="Path" --set-value="$out/share/pdfsam-basic" \
+         --set-icon="pdfsam-basic"
+       mkdir $out
+       cp -r usr/share $out/share
+       mkdir $out/share/pdfsam-basic
+       cp -r opt/pdfsam-basic/lib $out/share/pdfsam-basic/lib
+       install -Dm0644 opt/pdfsam-basic/splash.png $out/share/pdfsam-basic/splash.png
+       install -Dm0644 opt/pdfsam-basic/icon.svg $out/share/icons/hicolor/scalable/apps/pdfsam-basic.svg
+       mkdir $out/bin
+       makeWrapper ${temurin-jre-bin-21}/bin/java $out/bin/pdfsam-basic \
+         "''${gappsWrapperArgs[@]}" \
+         --set JAVA_HOME ${temurin-jre-bin-21} \
+         --set PDFSAM_JAVA_PATH ${temurin-jre-bin-21} \
+         --prefix LD_LIBRARY_PATH : ${
+           lib.makeLibraryPath [
+             javaPackages.openjfx25 # PDFSam Basic requires JDK 21 and JavaFX 23 https://github.com/torakiki/pdfsam/issues/785#issuecomment-3446564717
+             xorg.libXxf86vm
+             xorg.libXtst
+             gtk3
+             libGL
+             alsa-lib
+           ]
+         } \
+         --add-flags ${
+           lib.escapeShellArg (
+             lib.escapeShellArgs [
+               "--enable-preview"
+               "--module-path"
+               "${placeholder "out"}/share/pdfsam-basic/lib"
+               "--module"
+               "org.pdfsam.basic/org.pdfsam.basic.App"
+               "-Xmx512M"
+               "-splash:${placeholder "out"}/share/pdfsam-basic/splash.png"
+               "-Dapp.name=\"pdfsam-basic\""
+               "-Dapp.pid=\"$$\""
+               "-Dapp.home=\"${placeholder "out"}/share/pdfsam-basic\""
+               "-Dbasedir=\"${placeholder "out"}/share/pdfsam-basic\""
+               "-Dprism.lcdtext=false"
+             ]
+           )
+         }
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/torakiki/pdfsam";
+    description = "Multi-platform software designed to extract pages, split, merge, mix and rotate PDF files";
+    mainProgram = "pdfsam-basic";
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    license = lib.licenses.agpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ _1000101 ];
+  };
+})
diff --git a/pkgs/by-name/ra/razergenie/package.nix b/pkgs/by-name/ra/razergenie/package.nix
new file mode 100644
index 000000000000..9e72a1dde834
--- /dev/null
+++ b/pkgs/by-name/ra/razergenie/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  meson,
+  ninja,
+  pkg-config,
+  qt6,
+  cmake,
+}:
+
+let
+  libopenrazer = stdenv.mkDerivation (finalAttrs: {
+    pname = "libopenrazer";
+    version = "0.4.0";
+
+    src = fetchFromGitHub {
+      owner = "z3ntu";
+      repo = "libopenrazer";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-2RH4mevJS5HaEkb5lDNwoMaMNACXJGUVA5RWSYSsakI=";
+    };
+
+    nativeBuildInputs = [
+      pkg-config
+      meson
+      ninja
+    ];
+
+    buildInputs = [
+      qt6.qtbase
+      qt6.qttools
+    ];
+
+    dontWrapQtApps = true;
+
+    meta = {
+      homepage = "https://github.com/z3ntu/libopenrazer";
+      description = "Qt wrapper around the D-Bus API from OpenRazer";
+      license = lib.licenses.gpl3Plus;
+      platforms = lib.platforms.linux;
+    };
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "razergenie";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "z3ntu";
+    repo = "RazerGenie";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TxW6IUHmEaNdJPeEGwo57a3EGH6MMyitVTmzStVmZjc=";
+  };
+
+  postUnpack = ''ln -s ${libopenrazer} libopenrazer'';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qttools
+    libopenrazer
+  ];
+
+  meta = {
+    homepage = "https://github.com/z3ntu/RazerGenie";
+    description = "Qt application for configuring your Razer devices under GNU/Linux";
+    mainProgram = "razergenie";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      f4814n
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ty/tytools/package.nix b/pkgs/by-name/ty/tytools/package.nix
new file mode 100644
index 000000000000..b69880f20822
--- /dev/null
+++ b/pkgs/by-name/ty/tytools/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tytools";
+  version = "0.9.9";
+
+  src = fetchFromGitHub {
+    owner = "Koromix";
+    repo = "rygel";
+    tag = "tytools/${finalAttrs.version}";
+    hash = "sha256-nQZaNYOTkx79UC0RHencKIQFSYUnQ9resdmmWTmgQxA=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./bootstrap.sh
+    ./felix -pFast tycmd tycommander tyuploader
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    installBin bin/Fast/tycmd bin/Fast/tycommander bin/Fast/tyuploader
+    install -D --mode 0644 src/tytools/tycommander/tycommander_linux.desktop $out/share/applications/tycommander.desktop
+    install -D --mode 0644 src/tytools/tyuploader/tyuploader_linux.desktop $out/share/applications/tyuploader.desktop
+    install -D --mode 0644 src/tytools/assets/images/tycommander.png $out/share/icons/hicolor/512x512/apps/tycommander.png
+    install -D --mode 0644 src/tytools/assets/images/tyuploader.png $out/share/icons/hicolor/512x512/apps/tyuploader.png
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Collection of tools to manage Teensy boards";
+    homepage = "https://koromix.dev/tytools";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ahuzik ];
+  };
+})
diff --git a/pkgs/by-name/vc/vc/package.nix b/pkgs/by-name/vc/vc/package.nix
new file mode 100644
index 000000000000..4bf520a6c55c
--- /dev/null
+++ b/pkgs/by-name/vc/vc/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "Vc";
+  version = "1.4.5";
+
+  src = fetchFromGitHub {
+    owner = "VcDevel";
+    repo = "Vc";
+    rev = version;
+    sha256 = "sha256-A2qUzjXv50unFcoZp2nRVinkph+CoHyiU7AgOphDphM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  postPatch = ''
+    sed -i '/OptimizeForArchitecture()/d' cmake/VcMacros.cmake
+    sed -i '/AutodetectHostArchitecture()/d' print_target_architecture.cmake
+  '';
+
+  meta = with lib; {
+    description = "Library for multiprecision complex arithmetic with exact rounding";
+    homepage = "https://github.com/VcDevel/Vc";
+    license = licenses.bsd3;
+    platforms = platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
deleted file mode 100644
index b69880f20822..000000000000
--- a/pkgs/development/embedded/tytools/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  qt6,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tytools";
-  version = "0.9.9";
-
-  src = fetchFromGitHub {
-    owner = "Koromix";
-    repo = "rygel";
-    tag = "tytools/${finalAttrs.version}";
-    hash = "sha256-nQZaNYOTkx79UC0RHencKIQFSYUnQ9resdmmWTmgQxA=";
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    qt6.wrapQtAppsHook
-  ];
-  buildInputs = [
-    qt6.qtbase
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    ./bootstrap.sh
-    ./felix -pFast tycmd tycommander tyuploader
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    installBin bin/Fast/tycmd bin/Fast/tycommander bin/Fast/tyuploader
-    install -D --mode 0644 src/tytools/tycommander/tycommander_linux.desktop $out/share/applications/tycommander.desktop
-    install -D --mode 0644 src/tytools/tyuploader/tyuploader_linux.desktop $out/share/applications/tyuploader.desktop
-    install -D --mode 0644 src/tytools/assets/images/tycommander.png $out/share/icons/hicolor/512x512/apps/tycommander.png
-    install -D --mode 0644 src/tytools/assets/images/tyuploader.png $out/share/icons/hicolor/512x512/apps/tyuploader.png
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Collection of tools to manage Teensy boards";
-    homepage = "https://koromix.dev/tytools";
-    license = lib.licenses.unlicense;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ahuzik ];
-  };
-})
diff --git a/pkgs/development/libraries/vc/default.nix b/pkgs/development/libraries/vc/default.nix
deleted file mode 100644
index 4bf520a6c55c..000000000000
--- a/pkgs/development/libraries/vc/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "Vc";
-  version = "1.4.5";
-
-  src = fetchFromGitHub {
-    owner = "VcDevel";
-    repo = "Vc";
-    rev = version;
-    sha256 = "sha256-A2qUzjXv50unFcoZp2nRVinkph+CoHyiU7AgOphDphM=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  postPatch = ''
-    sed -i '/OptimizeForArchitecture()/d' cmake/VcMacros.cmake
-    sed -i '/AutodetectHostArchitecture()/d' print_target_architecture.cmake
-  '';
-
-  meta = with lib; {
-    description = "Library for multiprecision complex arithmetic with exact rounding";
-    homepage = "https://github.com/VcDevel/Vc";
-    license = licenses.bsd3;
-    platforms = platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/filesystems/encfs/default.nix b/pkgs/tools/filesystems/encfs/default.nix
deleted file mode 100644
index abd5279b69d6..000000000000
--- a/pkgs/tools/filesystems/encfs/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  perl,
-  gettext,
-  fuse,
-  openssl,
-  tinyxml-2,
-  gtest,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "encfs";
-  version = "1.9.5";
-
-  src = fetchFromGitHub {
-    sha256 = "099rjb02knr6yz7przlnyj62ic0ag5ncs7vvcc36ikyqrmpqsdch";
-    rev = "v${version}";
-    repo = "encfs";
-    owner = "vgough";
-  };
-
-  patches = lib.optionals stdenv.cc.isClang [
-    # Fixes a build failure when building with newer versions of clang.
-    # https://github.com/vgough/encfs/pull/650
-    (fetchpatch {
-      url = "https://github.com/vgough/encfs/commit/406b63bfe234864710d1d23329bf41d48001fbfa.patch";
-      hash = "sha256-VunC5ICRJBgCXqkr7ad7DPzweRJr1bdOpo1LKNCs4zY=";
-    })
-  ];
-
-  buildInputs = [
-    fuse
-    openssl
-    tinyxml-2
-    gtest
-  ];
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    perl
-    gettext
-  ];
-  strictDeps = true;
-
-  cmakeFlags = [
-    "-DUSE_INTERNAL_TINYXML=OFF"
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DINSTALL_LIBENCFS=ON"
-
-    # Fix the build with CMake 4.
-    #
-    # Upstream is deprecated, so it won’t be fixed there. We should
-    # probably phase this package out.
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
-  ];
-
-  meta = with lib; {
-    description = "Encrypted filesystem in user-space via FUSE";
-    homepage = "https://vgough.github.io/encfs";
-    license = with licenses; [
-      gpl3Plus
-      lgpl3Plus
-    ];
-    platforms = platforms.unix;
-    # The last successful Darwin Hydra build was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7304554adee..4e33af375ca8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2194,8 +2194,6 @@ with pkgs;
     rainloop-standard
     ;
 
-  razergenie = callPackage ../applications/misc/razergenie { };
-
   roundcube = callPackage ../servers/roundcube { };
 
   roundcubePlugins = recurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
@@ -2631,8 +2629,6 @@ with pkgs;
 
   emborg = python3Packages.callPackage ../development/python-modules/emborg { };
 
-  encfs = callPackage ../tools/filesystems/encfs { };
-
   ethercalc = callPackage ../servers/web-apps/ethercalc { };
 
   evtest-qt = libsForQt5.callPackage ../applications/misc/evtest-qt { };
@@ -6752,8 +6748,6 @@ with pkgs;
     withTeensyduino = true;
   };
 
-  tytools = callPackage ../development/embedded/tytools { };
-
   texinfoPackages = callPackages ../development/tools/misc/texinfo/packages.nix { };
   inherit (texinfoPackages)
     texinfo6
@@ -8606,8 +8600,6 @@ with pkgs;
     };
   };
 
-  vc = callPackage ../development/libraries/vc { };
-
   vencord-web-extension = callPackage ../by-name/ve/vencord/package.nix { buildWebExtension = true; };
 
   vid-stab = callPackage ../development/libraries/vid-stab {
@@ -11763,8 +11755,6 @@ with pkgs;
     lua = lua5;
   };
 
-  pdfsam-basic = callPackage ../applications/misc/pdfsam-basic { };
-
   mupdf-headless = mupdf.override {
     enableX11 = false;
     enableGL = false;
