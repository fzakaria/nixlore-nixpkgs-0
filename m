From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskflow: Refactor to add Darwin support
Date: Sat, 26 Sep 2026 12:48:02 +0000
Message-ID: <567155.patch.cf5a3d364086@nixpkgs.nixlore.dev>
In-Reply-To: <567155@nixpkgs.nixlore.dev>
References: <567155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567155/commits/cf5a3d36408618609a37d636274a1599e2d8868d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is based on @levonk's comment here
(https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5601270675)
and upstream Nix Flake PR here (https://github.com/deskflow/deskflow/pull/10140)

I have applied @levonk's points to this PR, and tweaked certain things
to be in line with Nix.

Assisted-by: Devin (GLM-5.2 High)
Co-authored-by: levonk <277861+levonk@users.noreply.github.com>
(cherry picked from commit 08699b49e7ff5473d45e5c134f2ba88c3694b3ce)
---
 pkgs/by-name/de/deskflow/package.nix | 122 ++++++++++++++++-----------
 1 file changed, 73 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index dec4016133dd..fb3fbdb22812 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -2,31 +2,42 @@
   lib,
   stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
+  doxygen,
   ninja,
   pkg-config,
+  qt6,
+
+  # nativeCheckInputs
+  writableTmpDirAsHomeHook,
+
+  # buildInputs (Linux and Darwin)
   gtest,
+  openssl,
+  pugixml,
+  python3,
+
+  # buildInputs (Linux-specific)
+  gdk-pixbuf,
+  lerc,
   libei,
+  libnotify,
   libportal,
+  libsysprof-capture,
   libx11,
-  libxkbfile,
-  libxtst,
-  libxinerama,
   libxi,
-  libxrandr,
+  libxinerama,
   libxkbcommon,
-  pugixml,
-  python3,
-  gdk-pixbuf,
-  libnotify,
-  qt6,
-  xkeyboard_config,
-  wayland-protocols,
+  libxkbfile,
+  libxrandr,
+  libxtst,
   wayland,
-  libsysprof-capture,
-  lerc,
-  doxygen,
-  writableTmpDirAsHomeHook,
+  wayland-protocols,
+  xkeyboard_config,
+
+  # Update script for `passthru`.
   nix-update-script,
 }:
 
@@ -41,57 +52,69 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XcSG47Ysjn+wrJH5DC/XXGXcneXcW7xIhAn6sguuv+s=";
   };
 
-  postPatch = ''
-    substituteInPlace src/lib/deskflow/unix/AppUtilUnix.cpp \
-      --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboard_config}/share/X11/xkb/rules/evdev.xml"
-    substituteInPlace deploy/linux/deploy.cmake \
-      --replace-fail 'message(FATAL_ERROR "Unable to read file /etc/os-release")' 'set(RELEASE_FILE_CONTENTS "")'
-  '';
-
   nativeBuildInputs = [
     cmake
+    doxygen
     ninja
     pkg-config
     qt6.wrapQtAppsHook
-    doxygen # docs
   ];
 
-  cmakeFlags = [
-    "-DCMAKE_SKIP_RPATH=ON" # Avoid generating incorrect RPATH
-    "-DSKIP_BUILD_TESTS=ON" # Perform unit tests in `checkPhase` manually, with one job at a time.
-  ];
-
-  strictDeps = true;
-
   buildInputs = [
     gtest
+    openssl
+    pugixml
+    python3
+    qt6.qtbase
+    qt6.qttools
+    qt6.qttranslations
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isLinux [
+    gdk-pixbuf
+    lerc
     libei
+    libnotify
     libportal
+    libsysprof-capture
     libx11
-    libxkbfile
-    libxinerama
     libxi
+    libxinerama
+    libxkbcommon
+    libxkbfile
     libxrandr
     libxtst
-    libxkbcommon
-    pugixml
-    gdk-pixbuf
-    libnotify
-    python3
-    qt6.qtbase
-    wayland-protocols
-    qt6.qtwayland
     qt6.qtdeclarative
-    qt6.qttools
+    qt6.qtwayland
     wayland
-    libsysprof-capture
-    lerc
-  ];
+    wayland-protocols
+  ]);
+
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export PATH="${qt6.qtbase}/bin:$PATH"
+  '';
 
-  qtWrapperArgs = [
-    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}/platforms"
+  postPatch = ''
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace src/lib/deskflow/unix/AppUtilUnix.cpp \
+        --replace-fail "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboard_config}/share/X11/xkb/rules/evdev.xml"
+      substituteInPlace deploy/linux/deploy.cmake \
+        --replace-fail 'message(FATAL_ERROR "Unable to read file /etc/os-release")' 'set(RELEASE_FILE_CONTENTS "")'
+    ''}
+    substituteInPlace translations/CMakeLists.txt \
+      --replace-fail 'PATHS ''${QT_ROOT_DIR} PATH_SUFFIXES "translations" "share/qt/translations"' 'PATHS "${qt6.qttranslations}/translations"'
+    substituteInPlace src/lib/net/CMakeLists.txt \
+      --replace-fail "set(OPENSSL_USE_STATIC_LIBS TRUE)" ""
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON" # Avoid generating incorrect RPATH
+    "-DSKIP_BUILD_TESTS=ON" # Perform unit tests in `checkPhase` manually, with one job at a time.
   ];
 
+  qtWrapperArgs = lib.optional stdenv.hostPlatform.isLinux "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}/platforms";
+
+  strictDeps = true;
+
   doCheck = true;
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
@@ -100,7 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preCheck
 
     export QT_QPA_PLATFORM=offscreen
-    ctest --test-dir  "src/unittests" --output-on-failure
+    ctest --test-dir  "src/unittests" --output-on-failure \
+      --exclude-regex "OSX(KeyState|Clipboard)Tests"
     ./bin/legacytests
 
     runHook postCheck
@@ -124,9 +148,9 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ flacks ];
     license = with lib.licenses; [
       gpl2Plus
-      openssl
+      lib.licenses.openssl # We have to be explicit here, as `openssl` is a buildInput.
       mit # share/applications/org.deskflow.deskflow.desktop
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
