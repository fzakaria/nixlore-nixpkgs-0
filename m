From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kime: 3.1.1 -> 3.2.0 (#566861)
Date: Fri, 23 Oct 2026 12:17:31 +0000
Message-ID: <577828.patch.e4a4f248edaa@nixpkgs.nixlore.dev>
In-Reply-To: <577828@nixpkgs.nixlore.dev>
References: <577828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577828/commits/e4a4f248edaa585e9dfeb2e592fd4cca74c8d9d8
X-GitHub-Login: dfdgsdfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b26639c095ee67e2154f9f08e6c2155f7f7adcc6)
---
 pkgs/by-name/ki/kime/package.nix | 150 ++++++++++++++++++-------------
 1 file changed, 90 insertions(+), 60 deletions(-)

diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index 2ced131f418d..ca1cf7d2c3fb 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -5,9 +5,18 @@
   rustc,
   cargo,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
-  cmake,
-  kdePackages,
+  meson,
+  ninja,
+  makeWrapper,
+  libGL,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libxkbcommon,
+  wayland,
   withWayland ? true,
   withIndicator ? true,
   dbus,
@@ -25,73 +34,92 @@
   qt6,
 }:
 
-let
-  cmake_args =
-    lib.optionals withGtk3 [ "-DENABLE_GTK3=ON" ]
-    ++ lib.optionals withGtk4 [ "-DENABLE_GTK4=ON" ]
-    ++ lib.optionals withQt5 [ "-DENABLE_QT5=ON" ]
-    ++ lib.optionals withQt6 [ "-DENABLE_QT6=ON" ];
-
-  optFlag = w: (if w then "1" else "0");
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kime";
-  version = "3.1.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "Riey";
     repo = "kime";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-apQkxAUve7+2h9XACZZgroqBK1sCUYMNfsX/4nEnCPA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YQQ27pSyuznqOI5o5oqLQIdUPqnrw8UTmD65KL9su3c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    hash = "sha256-U3SOHZvgyPwv98wY41dnwSCUg+DTkb/LY6woffrAli8=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-FP7uHsLVozB6kpwCuNFrYY2j6RQUL6n41hfvlFN5/qI=";
   };
 
+  patches = [
+    # Qt5 input context discovery fix from upstream #785, merged after the 3.2.0 release.
+    (fetchpatch {
+      url = "https://github.com/Riey/kime/commit/8369b5faf78a49f3c1d0d0da0f43b5777fbda17d.patch";
+      excludes = [ "docs/CHANGELOG.md" ];
+      hash = "sha256-PTomeZnWegDtbyZGVxGHtdK+jp9fB7zp1Du9EdOsHuM=";
+    })
+  ];
+
   # Replace autostart path
   postPatch = ''
     substituteInPlace res/kime.desktop res/kime-xdg-autostart \
       --replace-warn "/usr/bin/kime" "kime"
+
   '';
 
-  dontUseCmakeConfigure = true;
   dontWrapQtApps = true;
-  buildPhase = ''
-    runHook preBuild
-    export KIME_BUILD_CHECK=1
-    export KIME_BUILD_INDICATOR=${optFlag withIndicator}
-    export KIME_BUILD_XIM=${optFlag withXim}
-    export KIME_BUILD_WAYLAND=${optFlag withWayland}
-    export KIME_BUILD_KIME=1
-    export KIME_CARGO_ARGS="-j$NIX_BUILD_CORES --frozen"
-    export KIME_MAKE_ARGS="-j$NIX_BUILD_CORES"
-    export KIME_CMAKE_ARGS="${lib.concatStringsSep " " cmake_args}"
-    bash scripts/build.sh -r
-    runHook postBuild
+
+  mesonFlags = [
+    # Upstream prepends the install prefix when installing the Cargo library.
+    "--libdir=lib"
+    (lib.mesonEnable "gtk3" withGtk3)
+    (lib.mesonEnable "gtk4" withGtk4)
+    (lib.mesonEnable "qt5" withQt5)
+    (lib.mesonEnable "qt6" withQt6)
+    (lib.mesonEnable "indicator" withIndicator)
+    (lib.mesonEnable "xim" withXim)
+    (lib.mesonEnable "wayland" withWayland)
+    (lib.mesonOption "cargo_profile" "release")
+  ]
+  ++ lib.optional withQt5 (
+    lib.mesonOption "qt5_plugindir" "${placeholder "out"}/${qt5.qtbase.qtPluginPrefix}"
+  )
+  ++ lib.optional withQt6 (
+    lib.mesonOption "qt6_plugindir" "${placeholder "out"}/${qt6.qtbase.qtPluginPrefix}"
+  );
+
+  # Qt5 and Qt6 setup hooks cannot be loaded together. Let Meson discover Qt6
+  # explicitly when both input modules are enabled.
+  preConfigure = lib.optionalString (withQt5 && withQt6) ''
+    export PATH="${qt6.qtbase}/bin:$PATH"
+    export NIX_LDFLAGS="''${NIX_LDFLAGS:-} -rpath ${lib.getLib qt6.qtbase}/lib"
+    export PKG_CONFIG_PATH="${qt6.qtbase}/lib/pkgconfig''${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"
+  '';
+
+  preBuild = ''
+    export CARGO_BUILD_JOBS="$NIX_BUILD_CORES"
   '';
 
   doCheck = true;
   checkPhase = ''
     runHook preCheck
-    cargo test --release --frozen
+    (cd .. && cargo test --release --frozen)
     runHook postCheck
   '';
 
-  installPhase = ''
-    runHook preInstall
-    export KIME_BIN_DIR=bin
-    export KIME_INSTALL_HEADER=1
-    export KIME_INSTALL_DOC=1
-    export KIME_INCLUDE_DIR=include
-    export KIME_DOC_DIR=share/doc/kime
-    export KIME_ICON_DIR=share/icons
-    export KIME_LIB_DIR=lib
-    export KIME_QT5_DIR=lib/qt-${qt5.qtbase.version}
-    export KIME_QT6_DIR=lib/qt-${qt6.qtbase.version}
-    bash scripts/install.sh "$out"
-    runHook postInstall
+  # The egui candidate window loads its display and OpenGL libraries at runtime.
+  postFixup = ''
+    wrapProgram "$out/bin/kime-candidate-window" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libGL
+          libx11
+          libxcursor
+          libxi
+          libxrandr
+          libxkbcommon
+          wayland
+        ]
+      }"
   '';
 
   doInstallCheck = true;
@@ -104,24 +132,28 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  buildInputs =
-    lib.optionals withIndicator [
-      dbus
-      libdbusmenu
-    ]
-    ++ lib.optionals withXim [
-      libxcb
-      cairo
-    ]
-    ++ lib.optionals withGtk3 [ gtk3 ]
-    ++ lib.optionals withGtk4 [ gtk4 ]
-    ++ lib.optionals withQt5 [ qt5.qtbase ]
-    ++ lib.optionals withQt6 [ qt6.qtbase ];
+  buildInputs = [
+    libxkbcommon
+    wayland
+  ]
+  ++ lib.optionals withIndicator [
+    dbus
+    libdbusmenu
+  ]
+  ++ lib.optionals withXim [
+    libxcb
+    cairo
+  ]
+  ++ lib.optionals withGtk3 [ gtk3 ]
+  ++ lib.optionals withGtk4 [ gtk4 ]
+  ++ lib.optionals withQt5 [ qt5.qtbase ]
+  ++ lib.optionals (withQt6 && !withQt5) [ qt6.qtbase ];
 
   nativeBuildInputs = [
     pkg-config
-    cmake
-    kdePackages.extra-cmake-modules
+    meson
+    ninja
+    makeWrapper
     rustPlatform.bindgenHook
     rustPlatform.cargoSetupHook
     rustc
@@ -130,8 +162,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     RUST_BACKTRACE = 1;
-    # https://github.com/Riey/kime/issues/688
-    RUSTFLAGS = "-Clink-args=-L./target/release";
   };
 
   meta = {
