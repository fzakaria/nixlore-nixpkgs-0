From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: split qtWrapperArgs properly
Date: Mon, 26 Oct 2026 19:16:07 +0000
Message-ID: <579353.patch.2cc41edeb90c@nixpkgs.nixlore.dev>
In-Reply-To: <579353@nixpkgs.nixlore.dev>
References: <579353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579353/commits/2cc41edeb90c2e2618089eb8ec029bfd0bfdca87
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped-ltr.nix  |  4 +-
 pkgs/applications/gis/qgis/unwrapped.nix      |  4 +-
 .../an/anilibria-winmaclinux/package.nix      | 25 ++++++-----
 pkgs/by-name/av/avogadro2/package.nix         |  7 ++-
 pkgs/by-name/bi/birdtray/package.nix          |  6 ++-
 pkgs/by-name/ca/calamares/package.nix         | 17 +++----
 pkgs/by-name/ca/cantata/package.nix           |  5 ++-
 pkgs/by-name/ch/chiaki-ng/package.nix         |  5 ++-
 pkgs/by-name/co/corectrl/package.nix          |  5 ++-
 pkgs/by-name/de/deskflow/package.nix          |  6 ++-
 pkgs/by-name/di/digitalbitbox/package.nix     |  7 ++-
 .../do/dolphin-emu-primehack/package.nix      |  9 +++-
 pkgs/by-name/do/dolphin-emu/package.nix       |  5 ++-
 pkgs/by-name/fl/flacon/package.nix            | 11 ++++-
 pkgs/by-name/fl/flashprint/package.nix        |  7 ++-
 pkgs/by-name/fl/flightgear/package.nix        |  6 ++-
 pkgs/by-name/fr/freecad/package.nix           | 22 +++++++--
 pkgs/by-name/ho/hotspot/package.nix           | 13 +++---
 pkgs/by-name/ip/ipe/package.nix               |  7 ++-
 pkgs/by-name/je/jellyfin-desktop/package.nix  |  9 +++-
 pkgs/by-name/ka/karp/package.nix              | 13 +++---
 pkgs/by-name/ki/kiwix/package.nix             |  5 ++-
 pkgs/by-name/ko/kontainer/package.nix         |  7 ++-
 pkgs/by-name/kp/kphotoalbum/package.nix       |  5 ++-
 pkgs/by-name/le/leocad/package.nix            |  4 +-
 pkgs/by-name/li/linssid/package.nix           | 13 +++---
 pkgs/by-name/li/linyaps/package.nix           | 31 ++++++-------
 pkgs/by-name/ma/makemkv/package.nix           |  7 ++-
 pkgs/by-name/me/media-downloader/package.nix  |  7 ++-
 pkgs/by-name/me/mediaelch/package.nix         |  5 ++-
 pkgs/by-name/me/melonds/package.nix           | 18 +++++---
 pkgs/by-name/me/meshlab/package.nix           |  6 ++-
 pkgs/by-name/mi/mixxx/package.nix             |  6 ++-
 .../by-name/op/opencl-caps-viewer/package.nix |  5 ++-
 pkgs/by-name/op/opentrack/package.nix         |  9 +++-
 pkgs/by-name/pa/parallel-launcher/package.nix | 33 +++++++-------
 pkgs/by-name/pc/pcsx2/package.nix             |  7 ++-
 pkgs/by-name/pr/prismlauncher/package.nix     | 20 +++++++--
 pkgs/by-name/qb/qbittorrent/package.nix       |  7 ++-
 pkgs/by-name/qc/qcad/package.nix              | 10 ++++-
 pkgs/by-name/qd/qdigidoc/package.nix          |  5 ++-
 pkgs/by-name/qi/qimgv/package.nix             |  5 ++-
 pkgs/by-name/qm/qmapshack/package.nix         | 13 +++---
 pkgs/by-name/qs/qsampler/package.nix          |  7 ++-
 pkgs/by-name/qt/qtcreator/package.nix         |  4 +-
 pkgs/by-name/qt/qtpass/package.nix            | 17 +++----
 pkgs/by-name/re/recoll/package.nix            |  5 ++-
 pkgs/by-name/ri/ricochet-refresh/package.nix  |  7 ++-
 pkgs/by-name/rm/rmg/package.nix               | 11 ++++-
 pkgs/by-name/rp/rpi-imager/package.nix        |  7 ++-
 pkgs/by-name/se/seadrive-gui/package.nix      |  5 ++-
 pkgs/by-name/se/seafile-client/package.nix    |  5 ++-
 pkgs/by-name/sh/shotcut/package.nix           | 19 +++++---
 pkgs/by-name/si/sirikali/package.nix          | 15 ++++---
 pkgs/by-name/su/supercell-wx/package.nix      |  4 +-
 pkgs/by-name/sy/syncthingtray/package.nix     |  5 ++-
 pkgs/by-name/te/teamviewer/package.nix        | 45 ++++++++++---------
 pkgs/by-name/tu/tulip/package.nix             |  7 ++-
 pkgs/by-name/ul/ultrastar-creator/package.nix | 13 +++---
 pkgs/by-name/un/unetbootin/package.nix        | 20 +++++----
 pkgs/by-name/vy/vym/package.nix               | 13 +++---
 pkgs/by-name/x2/x2goclient/package.nix        | 10 ++++-
 pkgs/by-name/x2/x2gokdriveclient/package.nix  |  4 +-
 pkgs/kde/gear/audiotube/default.nix           |  6 ++-
 pkgs/kde/gear/k3b/default.nix                 | 18 +++++---
 pkgs/kde/gear/kamoso/default.nix              |  6 ++-
 pkgs/kde/gear/kcachegrind/default.nix         |  5 ++-
 pkgs/kde/gear/kdenlive/default.nix            |  4 +-
 pkgs/kde/gear/kdepim-runtime/default.nix      | 13 +++---
 pkgs/kde/gear/kmahjongg/default.nix           |  8 +++-
 pkgs/kde/gear/kpat/default.nix                |  8 +++-
 pkgs/kde/misc/glaxnimate/default.nix          | 13 +++---
 pkgs/kde/plasma/kwin/default.nix              |  4 +-
 pkgs/kde/plasma/plasma-desktop/default.nix    |  7 ++-
 pkgs/kde/plasma/plasma-keyboard/default.nix   |  4 +-
 75 files changed, 507 insertions(+), 233 deletions(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped-ltr.nix b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
index de1b9da37113..b8db0523a0fc 100644
--- a/pkgs/applications/gis/qgis/unwrapped-ltr.nix
+++ b/pkgs/applications/gis/qgis/unwrapped-ltr.nix
@@ -198,7 +198,9 @@ mkDerivation rec {
   );
 
   qtWrapperArgs = [
-    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtbase}/${qtbase.qtPluginPrefix}/platforms"
+    "--set"
+    "QT_QPA_PLATFORM_PLUGIN_PATH"
+    "${qtbase}/${qtbase.qtPluginPrefix}/platforms"
   ];
 
   dontWrapGApps = true; # wrapper params passed below
diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 652217936127..c30f5603ee62 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -206,7 +206,9 @@ stdenv.mkDerivation rec {
   '';
 
   qtWrapperArgs = [
-    "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qtbase}/${qtbase.qtPluginPrefix}/platforms"
+    "--set"
+    "QT_QPA_PLATFORM_PLUGIN_PATH"
+    "${qtbase}/${qtbase.qtPluginPrefix}/platforms"
   ];
 
   dontWrapGApps = true; # wrapper params passed below
diff --git a/pkgs/by-name/an/anilibria-winmaclinux/package.nix b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
index 6416bac02f93..59a61f2d4545 100644
--- a/pkgs/by-name/an/anilibria-winmaclinux/package.nix
+++ b/pkgs/by-name/an/anilibria-winmaclinux/package.nix
@@ -45,18 +45,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix GST_PLUGIN_PATH : ${
-      (
-        with gst_all_1;
-        lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
-          gst-plugins-bad
-          gst-plugins-good
-          gst-plugins-base
-          gst-libav
-          gstreamer
-        ]
-      )
-    }"
+    "--prefix"
+    "GST_PLUGIN_PATH"
+    ":"
+    (lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" (
+      with gst_all_1;
+      [
+        gst-plugins-bad
+        gst-plugins-good
+        gst-plugins-base
+        gst-libav
+        gstreamer
+      ]
+    ))
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/av/avogadro2/package.nix b/pkgs/by-name/av/avogadro2/package.nix
index 4ec271a6fe3a..93d0d09b0327 100644
--- a/pkgs/by-name/av/avogadro2/package.nix
+++ b/pkgs/by-name/av/avogadro2/package.nix
@@ -51,7 +51,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ openbabel ];
 
-  qtWrapperArgs = [ "--prefix PATH : ${lib.getBin openbabel}/bin" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.getBin openbabel}/bin"
+  ];
 
   meta = {
     description = "Molecule editor and visualizer";
diff --git a/pkgs/by-name/bi/birdtray/package.nix b/pkgs/by-name/bi/birdtray/package.nix
index 73cd238cd10c..f795336311dd 100644
--- a/pkgs/by-name/bi/birdtray/package.nix
+++ b/pkgs/by-name/bi/birdtray/package.nix
@@ -40,7 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Wayland support is broken.
   # https://github.com/gyunaev/birdtray/issues/113#issuecomment-621742315
-  qtWrapperArgs = [ "--set QT_QPA_PLATFORM xcb" ];
+  qtWrapperArgs = [
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
+  ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/ca/calamares/package.nix b/pkgs/by-name/ca/calamares/package.nix
index 2db37990634d..dbe0f37c514c 100644
--- a/pkgs/by-name/ca/calamares/package.nix
+++ b/pkgs/by-name/ca/calamares/package.nix
@@ -98,14 +98,15 @@ stdenv.mkDerivation (finalAttrs: {
   separateDebugInfo = true;
 
   qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        ckbcomp
-        os-prober
-        util-linux
-        xdg-open-nixos
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      ckbcomp
+      os-prober
+      util-linux
+      xdg-open-nixos
+    ])
   ]
   ++ extraWrapperArgs;
 
diff --git a/pkgs/by-name/ca/cantata/package.nix b/pkgs/by-name/ca/cantata/package.nix
index 0e9336cff9b4..7bf76c416002 100644
--- a/pkgs/by-name/ca/cantata/package.nix
+++ b/pkgs/by-name/ca/cantata/package.nix
@@ -203,7 +203,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = lib.flatten (map (e: map (f: fstat e.enable f) e.names) options);
 
   qtWrapperArgs = lib.optionals (withHttpStream && !withLibVlc) [
-    "--prefix GST_PLUGIN_PATH : ${lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gst}"
+    "--prefix"
+    "GST_PLUGIN_PATH"
+    ":"
+    (lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gst)
   ];
 
   meta = {
diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
index b9a0fe2e3110..35eaa39d1056 100644
--- a/pkgs/by-name/ch/chiaki-ng/package.nix
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -89,7 +89,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${vulkan-loader}/lib"
   ];
 
   pythonPath = [
diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
index 7d556ebcc2b2..47f1de296664 100644
--- a/pkgs/by-name/co/corectrl/package.nix
+++ b/pkgs/by-name/co/corectrl/package.nix
@@ -69,7 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath finalAttrs.runtimeInputs)
   ];
 
   meta = {
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index 0ec0cce76c0e..ebab63420e79 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -108,7 +108,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-DSKIP_BUILD_TESTS=ON" # Perform unit tests in `checkPhase` manually, with one job at a time.
   ];
 
-  qtWrapperArgs = lib.optional stdenv.hostPlatform.isLinux "--set QT_QPA_PLATFORM_PLUGIN_PATH ${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}/platforms";
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+    "--set"
+    "QT_QPA_PLATFORM_PLUGIN_PATH"
+    "${qt6.qtwayland}/${qt6.qtbase.qtPluginPrefix}/platforms"
+  ];
 
   strictDeps = true;
 
diff --git a/pkgs/by-name/di/digitalbitbox/package.nix b/pkgs/by-name/di/digitalbitbox/package.nix
index 775e7c56adc6..607ac34ea2aa 100644
--- a/pkgs/by-name/di/digitalbitbox/package.nix
+++ b/pkgs/by-name/di/digitalbitbox/package.nix
@@ -101,7 +101,12 @@ stdenv.mkDerivation (finalAttrs: {
     "format"
   ];
 
-  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : $out/lib" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/lib"
+  ];
 
   postInstall = ''
     mkdir -p "$out/lib"
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 53d0363ffe9a..365457af4e93 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -129,10 +129,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${vulkan-loader}/lib"
     # https://bugs.dolphin-emu.org/issues/11807
     # The .desktop file should already set this, but Dolphin may be launched in other ways
-    "--set QT_QPA_PLATFORM xcb"
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
   ];
 
   # - Allow Dolphin to use nix-provided libraries instead of building them
diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index dfa83e297d70..3329002a3b90 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -159,7 +159,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ vulkan-loader ])
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/fl/flacon/package.nix b/pkgs/by-name/fl/flacon/package.nix
index 1e1cfaa909d4..2040c46baca1 100644
--- a/pkgs/by-name/fl/flacon/package.nix
+++ b/pkgs/by-name/fl/flacon/package.nix
@@ -62,8 +62,15 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   qtWrapperArgs = [
-    "--suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
-    "--prefix PATH : ${finalAttrs.bin_path}"
+    "--suffix"
+    "XDG_DATA_DIRS"
+    ":"
+    "${gtk3}/share/gsettings-schemas/${gtk3.name}"
+
+    "--prefix"
+    "PATH"
+    ":"
+    finalAttrs.bin_path
   ];
 
   meta = {
diff --git a/pkgs/by-name/fl/flashprint/package.nix b/pkgs/by-name/fl/flashprint/package.nix
index f0f381d12552..fbaffb39a722 100644
--- a/pkgs/by-name/fl/flashprint/package.nix
+++ b/pkgs/by-name/fl/flashprint/package.nix
@@ -28,7 +28,12 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
   ];
 
-  qtWrapperArgs = [ "--prefix QT_QPA_PLATFORM : xcb" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "QT_QPA_PLATFORM"
+    ":"
+    "xcb"
+  ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index f6205dbf096a..eb97eff8b5c9 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -91,7 +91,11 @@ stdenv.mkDerivation (finalAttrs: {
     lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" "11.0"
   );
 
-  qtWrapperArgs = [ "--set FG_ROOT ${finalAttrs.passthru.data}/share/FlightGear" ];
+  qtWrapperArgs = [
+    "--set"
+    "FG_ROOT"
+    "${finalAttrs.passthru.data}/share/FlightGear"
+  ];
 
   postInstall = ''
     # Remove redundant AppImage artifacts
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 33bbae455a7f..2c3837da9731 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -140,10 +140,24 @@ freecad-utils.makeCustomizable (
         ];
       in
       [
-        "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
-        "--prefix PATH : ${binPath}"
-        "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
-        "--prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
+        "--set"
+        "COIN_GL_NO_CURRENT_CONTEXT_CHECK"
+        "1"
+
+        "--prefix"
+        "PATH"
+        ":"
+        binPath
+
+        "--prefix"
+        "PYTHONPATH"
+        ":"
+        (python3Packages.makePythonPath pythonDeps)
+
+        "--prefix"
+        "XDG_DATA_DIRS"
+        ":"
+        "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}"
       ];
 
     postFixup = ''
diff --git a/pkgs/by-name/ho/hotspot/package.nix b/pkgs/by-name/ho/hotspot/package.nix
index a03208a3e9f8..8922bea5524b 100644
--- a/pkgs/by-name/ho/hotspot/package.nix
+++ b/pkgs/by-name/ho/hotspot/package.nix
@@ -64,12 +64,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   qtWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        perf
-        binutils
-      ]
-    }"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      perf
+      binutils
+    ])
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/ip/ipe/package.nix b/pkgs/by-name/ip/ipe/package.nix
index 6beaaefadcb0..ca80244df83a 100644
--- a/pkgs/by-name/ip/ipe/package.nix
+++ b/pkgs/by-name/ip/ipe/package.nix
@@ -85,7 +85,12 @@ stdenv.mkDerivation (finalAttrs: {
     "QHULL_CFLAGS=-I${qhull}/include/libqhull_r"
   ]);
 
-  qtWrapperArgs = lib.optionals withTeXLive [ "--prefix PATH : ${lib.makeBinPath [ texliveSmall ]}" ];
+  qtWrapperArgs = lib.optionals withTeXLive [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ texliveSmall ])
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index b94574183d02..4ae18297916b 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -61,8 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) "-DUSE_STATIC_MPVQT=OFF";
 
   qtWrapperArgs = [
-    "--set QT_STYLE_OVERRIDE Fusion"
-    "--set NIX_SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt"
+    "--set"
+    "QT_STYLE_OVERRIDE"
+    "Fusion"
+
+    "--set"
+    "NIX_SSL_CERT_FILE"
+    "${cacert}/etc/ssl/certs/ca-bundle.crt"
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/ka/karp/package.nix b/pkgs/by-name/ka/karp/package.nix
index aa14648060a0..5a43ee361ab2 100644
--- a/pkgs/by-name/ka/karp/package.nix
+++ b/pkgs/by-name/ka/karp/package.nix
@@ -31,12 +31,13 @@ stdenv.mkDerivation {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        qpdf
-        ghostscript
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      qpdf
+      ghostscript
+    ])
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ki/kiwix/package.nix b/pkgs/by-name/ki/kiwix/package.nix
index 03b9e0ab4710..15739c9eea60 100644
--- a/pkgs/by-name/ki/kiwix/package.nix
+++ b/pkgs/by-name/ki/kiwix/package.nix
@@ -39,7 +39,10 @@ stdenv.mkDerivation rec {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ aria2 ]}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ aria2 ])
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/ko/kontainer/package.nix b/pkgs/by-name/ko/kontainer/package.nix
index 8c1606283d4d..ce045010c1d7 100644
--- a/pkgs/by-name/ko/kontainer/package.nix
+++ b/pkgs/by-name/ko/kontainer/package.nix
@@ -46,7 +46,12 @@ stdenv.mkDerivation (finalAttrs: {
     kio
   ]);
 
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ distrobox ]}" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ distrobox ])
+  ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/kp/kphotoalbum/package.nix b/pkgs/by-name/kp/kphotoalbum/package.nix
index cfb248f4bc35..42903e2a05e7 100644
--- a/pkgs/by-name/kp/kphotoalbum/package.nix
+++ b/pkgs/by-name/kp/kphotoalbum/package.nix
@@ -45,7 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ ffmpeg ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/le/leocad/package.nix b/pkgs/by-name/le/leocad/package.nix
index 9f5fd988c3b9..94a0f7e01d6c 100644
--- a/pkgs/by-name/le/leocad/package.nix
+++ b/pkgs/by-name/le/leocad/package.nix
@@ -60,7 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--set-default LEOCAD_LIB ${parts}"
+    "--set-default"
+    "LEOCAD_LIB"
+    parts
   ];
 
   passthru = {
diff --git a/pkgs/by-name/li/linssid/package.nix b/pkgs/by-name/li/linssid/package.nix
index d0974b9161c1..06f798654745 100644
--- a/pkgs/by-name/li/linssid/package.nix
+++ b/pkgs/by-name/li/linssid/package.nix
@@ -45,12 +45,13 @@ stdenv.mkDerivation rec {
   '';
 
   qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        wirelesstools
-        iw
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      wirelesstools
+      iw
+    ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
index efefde270e81..532ca970d9bd 100644
--- a/pkgs/by-name/li/linyaps/package.nix
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -114,21 +114,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Add runtime dependencies to PATH for all wrapped binaries
   qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        bash
-        binutils
-        coreutils
-        desktop-file-utils
-        erofs-utils
-        fuse3
-        fuse-overlayfs
-        glib
-        gnutar
-        shared-mime-info
-        linyaps-box
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      bash
+      binutils
+      coreutils
+      desktop-file-utils
+      erofs-utils
+      fuse3
+      fuse-overlayfs
+      glib
+      gnutar
+      shared-mime-info
+      linyaps-box
+    ])
   ];
 
   # Note: ll-init must be statically linked and should not be wrapped
diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index ca3e11562901..4b0e44af98df 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -69,7 +69,12 @@ stdenv.mkDerivation (
       let
         binPath = lib.makeBinPath [ jre_headless ];
       in
-      lib.optionals withJava [ "--prefix PATH : ${binPath}" ];
+      lib.optionals withJava [
+        "--prefix"
+        "PATH"
+        ":"
+        binPath
+      ];
 
     installPhase = ''
       runHook preInstall
diff --git a/pkgs/by-name/me/media-downloader/package.nix b/pkgs/by-name/me/media-downloader/package.nix
index 6e7ea387bb07..7b7e0c86ef71 100644
--- a/pkgs/by-name/me/media-downloader/package.nix
+++ b/pkgs/by-name/me/media-downloader/package.nix
@@ -35,7 +35,12 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtwayland
   ];
 
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath extraPackages}" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath extraPackages)
+  ];
 
   meta = {
     description = "Qt/C++ GUI front end for yt-dlp and others";
diff --git a/pkgs/by-name/me/mediaelch/package.nix b/pkgs/by-name/me/mediaelch/package.nix
index e9e30dc6f788..3ebbcab21238 100644
--- a/pkgs/by-name/me/mediaelch/package.nix
+++ b/pkgs/by-name/me/mediaelch/package.nix
@@ -80,7 +80,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   # libmediainfo.so.0 is loaded dynamically
   qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${libmediainfo}/lib"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${libmediainfo}/lib"
   ];
 
   env = {
diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index 279301bd0720..34d6d476d425 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -67,15 +67,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   qtWrapperArgs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libpcap
-          wayland
-        ]
-      }"
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath [
+        libpcap
+        wayland
+      ])
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
+      "--prefix"
+      "DYLD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath [ libpcap ])
     ];
 
   passthru = {
diff --git a/pkgs/by-name/me/meshlab/package.nix b/pkgs/by-name/me/meshlab/package.nix
index 104fbc3a03d2..ccb07b4f37fd 100644
--- a/pkgs/by-name/me/meshlab/package.nix
+++ b/pkgs/by-name/me/meshlab/package.nix
@@ -129,7 +129,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # display a black screen on wayland, so force XWayland for now.
   # Might be fixed when upstream will be ready for Qt6.
-  qtWrapperArgs = lib.optional stdenv.hostPlatform.isLinux "--set QT_QPA_PLATFORM xcb";
+  qtWrapperArgs = lib.optionals stdenv.hostPlatform.isLinux [
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
+  ];
 
   postFixup =
     lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/mi/mixxx/package.nix b/pkgs/by-name/mi/mixxx/package.nix
index 64def560d5c0..c13b5b74a153 100644
--- a/pkgs/by-name/mi/mixxx/package.nix
+++ b/pkgs/by-name/mi/mixxx/package.nix
@@ -122,7 +122,11 @@ stdenv.mkDerivation (finalAttrs: {
     wavpack
   ];
 
-  qtWrapperArgs = [ "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive" ];
+  qtWrapperArgs = [
+    "--set"
+    "LOCALE_ARCHIVE"
+    "${glibcLocales}/lib/locale/locale-archive"
+  ];
 
   # mixxx installs udev rules to DATADIR instead of SYSCONFDIR
   # let's disable this and install udev rules manually via postInstall
diff --git a/pkgs/by-name/op/opencl-caps-viewer/package.nix b/pkgs/by-name/op/opencl-caps-viewer/package.nix
index 11fe0005439a..f8de222ed281 100644
--- a/pkgs/by-name/op/opencl-caps-viewer/package.nix
+++ b/pkgs/by-name/op/opencl-caps-viewer/package.nix
@@ -52,7 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${ocl-icd}/lib"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${ocl-icd}/lib"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 3778dd34e441..d066941a0d38 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -139,10 +139,15 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapQtApps = true;
   qtWrapperArgs =
     lib.optionals isLinux [
-      "--prefix PATH : ${lib.makeBinPath [ v4l-utils ]}"
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [ v4l-utils ])
     ]
     ++ lib.optionals isDarwin [
-      "--set DYLD_LIBRARY_PATH ${placeholder "out"}/Library"
+      "--set"
+      "DYLD_LIBRARY_PATH"
+      "${placeholder "out"}/Library"
     ];
   preFixup =
     lib.optionalString isLinux ''
diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
index af52524a9d1c..1c9d3c0c0330 100644
--- a/pkgs/by-name/pa/parallel-launcher/package.nix
+++ b/pkgs/by-name/pa/parallel-launcher/package.nix
@@ -102,22 +102,25 @@ stdenv.mkDerivation (
     ];
 
     qtWrapperArgs = [
-      "--prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          dosfstools
-          findutils
-          xdg-utils
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [
+        coreutils
+        dosfstools
+        findutils
+        xdg-utils
+      ])
+
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath (
+        [
+          vulkan-loader
         ]
-      }"
-      "--prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath (
-          [
-            vulkan-loader
-          ]
-          ++ lib.optional withDiscordRpc discord-rpc
-        )
-      }"
+        ++ lib.optional withDiscordRpc discord-rpc
+      ))
     ];
 
     qmakeFlags = [
diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
index 82c9c8b0226c..6d5a9a8dfb9c 100644
--- a/pkgs/by-name/pc/pcsx2/package.nix
+++ b/pkgs/by-name/pc/pcsx2/package.nix
@@ -129,7 +129,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
         shaderc
       ];
     in
-    [ "--prefix LD_LIBRARY_PATH : ${libs}" ];
+    [
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      libs
+    ];
 
   dontWrapGApps = true;
 
diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 3a4f6442374e..6e1110420636 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -127,12 +127,24 @@ symlinkJoin {
 
     in
     [
-      "--set NIX_LAUNCHER_WRAPPER ${placeholder "out"}/bin/prismlauncher"
-      "--prefix PRISMLAUNCHER_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"
+      "--set"
+      "NIX_LAUNCHER_WRAPPER"
+      "${placeholder "out"}/bin/prismlauncher"
+
+      "--prefix"
+      "PRISMLAUNCHER_JAVA_PATHS"
+      ":"
+      (lib.makeSearchPath "bin/java" jdks)
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
-      "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
+      "--set"
+      "LD_LIBRARY_PATH"
+      "${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
+
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath runtimePrograms)
     ];
 
   meta = {
diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
index 54e17cebcdc6..69453cf070d2 100644
--- a/pkgs/by-name/qb/qbittorrent/package.nix
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -60,7 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!webuiSupport) [ "-DWEBUI=OFF" ];
 
-  qtWrapperArgs = lib.optionals trackerSearch [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
+  qtWrapperArgs = lib.optionals trackerSearch [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ python3 ])
+  ];
 
   dontWrapGApps = true;
 
diff --git a/pkgs/by-name/qc/qcad/package.nix b/pkgs/by-name/qc/qcad/package.nix
index 029d2da5f4a0..484e0280253e 100644
--- a/pkgs/by-name/qc/qcad/package.nix
+++ b/pkgs/by-name/qc/qcad/package.nix
@@ -66,10 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   qtWrapperArgs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib"
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      "${placeholder "out"}/lib"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "--prefix DYLD_LIBRARY_PATH : ${placeholder "out"}/lib"
+      "--prefix"
+      "DYLD_LIBRARY_PATH"
+      ":"
+      "${placeholder "out"}/lib"
     ];
 
   installPhase = ''
diff --git a/pkgs/by-name/qd/qdigidoc/package.nix b/pkgs/by-name/qd/qdigidoc/package.nix
index a536029a9465..974028a48e1d 100644
--- a/pkgs/by-name/qd/qdigidoc/package.nix
+++ b/pkgs/by-name/qd/qdigidoc/package.nix
@@ -64,7 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
   # LD_LIBRARY_PATH takes precedence for all calling objects, see dlopen(3).
   # https://github.com/open-eid/cmake/pull/35 might be an alternative.
   qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${opensc}/lib/pkcs11/"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${opensc}/lib/pkcs11/"
   ];
 
   meta = {
diff --git a/pkgs/by-name/qi/qimgv/package.nix b/pkgs/by-name/qi/qimgv/package.nix
index c4caf2161b4a..ab4c6098c542 100644
--- a/pkgs/by-name/qi/qimgv/package.nix
+++ b/pkgs/by-name/qi/qimgv/package.nix
@@ -53,7 +53,10 @@ stdenv.mkDerivation {
   # Wrap the library path so it can see `libqimgv_player_mpv.so`, which is used
   # to play video files within qimgv itself.
   qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${placeholder "out"}/lib"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${placeholder "out"}/lib"
   ];
 
   meta = {
diff --git a/pkgs/by-name/qm/qmapshack/package.nix b/pkgs/by-name/qm/qmapshack/package.nix
index 3bc802520ffd..5ead427849d6 100644
--- a/pkgs/by-name/qm/qmapshack/package.nix
+++ b/pkgs/by-name/qm/qmapshack/package.nix
@@ -50,12 +50,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        gdal
-        routino
-      ]
-    }"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      gdal
+      routino
+    ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/qs/qsampler/package.nix b/pkgs/by-name/qs/qsampler/package.nix
index e784f137971f..d024becd0e02 100644
--- a/pkgs/by-name/qs/qsampler/package.nix
+++ b/pkgs/by-name/qs/qsampler/package.nix
@@ -30,7 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
   ];
 
-  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libgig ]}" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ libgig ])
+  ];
 
   meta = {
     homepage = "https://qsampler.sourceforge.io";
diff --git a/pkgs/by-name/qt/qtcreator/package.nix b/pkgs/by-name/qt/qtcreator/package.nix
index 332dc2b396a9..45a4fd55fc87 100644
--- a/pkgs/by-name/qt/qtcreator/package.nix
+++ b/pkgs/by-name/qt/qtcreator/package.nix
@@ -99,7 +99,9 @@ stdenv'.mkDerivation {
   '';
 
   qtWrapperArgs = [
-    "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin"
+    "--set-default"
+    "PERFPROFILER_PARSER_FILEPATH"
+    "${lib.getBin perf}/bin"
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index af2d1694003c..a782ba848915 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -54,14 +54,15 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        git
-        gnupg
-        pass
-        pwgen
-      ]
-    }"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      git
+      gnupg
+      pass
+      pwgen
+    ])
   ];
 
   installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/by-name/re/recoll/package.nix b/pkgs/by-name/re/recoll/package.nix
index cdffbfe18ee5..60c6bdceec3c 100644
--- a/pkgs/by-name/re/recoll/package.nix
+++ b/pkgs/by-name/re/recoll/package.nix
@@ -150,7 +150,10 @@ stdenv.mkDerivation rec {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${filterPath}"
+    "--prefix"
+    "PATH"
+    ":"
+    filterPath
   ];
 
   # the filters search through ${PATH} using a sh proc 'checkcmds' for the
diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
index 7f3f0a7c8e49..d7e694b9f98c 100644
--- a/pkgs/by-name/ri/ricochet-refresh/package.nix
+++ b/pkgs/by-name/ri/ricochet-refresh/package.nix
@@ -48,7 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Ricochet Refresh expects the Tor executable to be available in PATH.
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ tor ]}" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ tor ])
+  ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/rm/rmg/package.nix b/pkgs/by-name/rm/rmg/package.nix
index 8192570ab4f8..b0349fdbdb46 100644
--- a/pkgs/by-name/rm/rmg/package.nix
+++ b/pkgs/by-name/rm/rmg/package.nix
@@ -84,9 +84,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   qtWrapperArgs =
     lib.optionals stdenv.hostPlatform.isLinux [
-      "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath [ vulkan-loader ])
     ]
-    ++ lib.optional withWayland "--set RMG_ALLOW_WAYLAND 1";
+    ++ lib.optionals withWayland [
+      "--set"
+      "RMG_ALLOW_WAYLAND"
+      "1"
+    ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 35da5a1ad1c1..91994edad736 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -97,8 +97,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--unset QT_QPA_PLATFORMTHEME"
-    "--unset QT_STYLE_OVERRIDE"
+    "--unset"
+    "QT_QPA_PLATFORMTHEME"
+
+    "--unset"
+    "QT_STYLE_OVERRIDE"
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
index c9a7d34d3c4b..432b5596e2db 100644
--- a/pkgs/by-name/se/seadrive-gui/package.nix
+++ b/pkgs/by-name/se/seadrive-gui/package.nix
@@ -55,7 +55,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ seadrive-fuse ]}"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ seadrive-fuse ])
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/se/seafile-client/package.nix b/pkgs/by-name/se/seafile-client/package.nix
index b4f1ea6534e7..a504ee11e3cf 100644
--- a/pkgs/by-name/se/seafile-client/package.nix
+++ b/pkgs/by-name/se/seafile-client/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = lib.optional withShibboleth "-DBUILD_SHIBBOLETH_SUPPORT=ON";
 
   qtWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ seafile-shared ]}"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ seafile-shared ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index d84a8f4eb9d2..5ec00133126b 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -68,13 +68,18 @@ stdenv.mkDerivation (finalAttrs: {
   dontWrapGApps = true;
 
   qtWrapperArgs = [
-    "--set FREI0R_PATH ${
-      (frei0r.override { opencv = opencv4.override { ffmpeg_8-headless = ffmpeg_8; }; })
-    }/lib/frei0r-1"
-    "--set LADSPA_PATH ${ladspaPlugins}/lib/ladspa"
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath ([ SDL2 ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ jack1 ])
-    }"
+    "--set"
+    "FREI0R_PATH"
+    "${(frei0r.override { opencv = opencv4.override { ffmpeg_8-headless = ffmpeg_8; }; })}/lib/frei0r-1"
+
+    "--set"
+    "LADSPA_PATH"
+    "${ladspaPlugins}/lib/ladspa"
+
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath ([ SDL2 ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ jack1 ]))
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/si/sirikali/package.nix b/pkgs/by-name/si/sirikali/package.nix
index 3435d3660f58..ec764798060f 100644
--- a/pkgs/by-name/si/sirikali/package.nix
+++ b/pkgs/by-name/si/sirikali/package.nix
@@ -44,13 +44,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        fscrypt
-        gocryptfs
-        sshfs
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      fscrypt
+      gocryptfs
+      sshfs
+    ])
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 96461b3b4748..744e0a41a84e 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -162,7 +162,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Currently crashes on wayland; must force X11
   qtWrapperArgs = [
-    "--set QT_QPA_PLATFORM xcb"
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 9fe5d0439d1a..487692da34f5 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -108,7 +108,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ xdg-utils ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 3ebcd4c84c2a..7b0ebc7c6530 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -115,27 +115,30 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        getconf
-        coreutils
-      ]
-    }"
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        libxrandr
-        libx11
-        libxext
-        libxdamage
-        libxtst
-        libsm
-        libxfixes
-        dbus
-        icu63
-        # dlopen'd by TeamViewer_Desktop for the Wayland ScreenCast portal
-        pipewire
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      getconf
+      coreutils
+    ])
+
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [
+      libxrandr
+      libx11
+      libxext
+      libxdamage
+      libxtst
+      libsm
+      libxfixes
+      dbus
+      icu63
+      # dlopen'd by TeamViewer_Desktop for the Wayland ScreenCast portal
+      pipewire
+    ])
   ];
 
   postFixup = ''
diff --git a/pkgs/by-name/tu/tulip/package.nix b/pkgs/by-name/tu/tulip/package.nix
index 07eb9781ad8d..930e076d9718 100644
--- a/pkgs/by-name/tu/tulip/package.nix
+++ b/pkgs/by-name/tu/tulip/package.nix
@@ -47,7 +47,12 @@ stdenv.mkDerivation rec {
     libGL
   ];
 
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ python3 ])
+  ];
 
   env.NIX_CFLAGS_COMPILE =
     # error: invalid conversion from 'unsigned char*' to 'char*'
diff --git a/pkgs/by-name/ul/ultrastar-creator/package.nix b/pkgs/by-name/ul/ultrastar-creator/package.nix
index cee19b476b27..f56248fe69c0 100644
--- a/pkgs/by-name/ul/ultrastar-creator/package.nix
+++ b/pkgs/by-name/ul/ultrastar-creator/package.nix
@@ -58,12 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        alsa-lib
-        pulseaudio
-      ]
-    }"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [
+      alsa-lib
+      pulseaudio
+    ])
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/un/unetbootin/package.nix b/pkgs/by-name/un/unetbootin/package.nix
index 8a5f06d1e107..be6d9d920edf 100644
--- a/pkgs/by-name/un/unetbootin/package.nix
+++ b/pkgs/by-name/un/unetbootin/package.nix
@@ -68,14 +68,18 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        mtools
-        p7zip
-        which
-      ]
-    }"
-    "--set QT_X11_NO_MITSHM 1"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      mtools
+      p7zip
+      which
+    ])
+
+    "--set"
+    "QT_X11_NO_MITSHM"
+    "1"
   ];
 
   meta = {
diff --git a/pkgs/by-name/vy/vym/package.nix b/pkgs/by-name/vy/vym/package.nix
index 4d442e8d56be..e3b8b06dc704 100644
--- a/pkgs/by-name/vy/vym/package.nix
+++ b/pkgs/by-name/vy/vym/package.nix
@@ -54,12 +54,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        unzip
-        zip
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      unzip
+      zip
+    ])
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/x2/x2goclient/package.nix b/pkgs/by-name/x2/x2goclient/package.nix
index 99073bcc7865..f56845863faf 100644
--- a/pkgs/by-name/x2/x2goclient/package.nix
+++ b/pkgs/by-name/x2/x2goclient/package.nix
@@ -67,8 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--suffix PATH : ${nx-libs}/bin:${openssh}/libexec"
-    "--set QT_QPA_PLATFORM xcb"
+    "--suffix"
+    "PATH"
+    ":"
+    "${nx-libs}/bin:${openssh}/libexec"
+
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
   ];
 
   meta = {
diff --git a/pkgs/by-name/x2/x2gokdriveclient/package.nix b/pkgs/by-name/x2/x2gokdriveclient/package.nix
index e339c39a3a21..c44e5b4a8066 100644
--- a/pkgs/by-name/x2/x2gokdriveclient/package.nix
+++ b/pkgs/by-name/x2/x2gokdriveclient/package.nix
@@ -60,7 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = [
-    "--set QT_QPA_PLATFORM xcb"
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
   ];
 
   meta = {
diff --git a/pkgs/kde/gear/audiotube/default.nix b/pkgs/kde/gear/audiotube/default.nix
index 1d0c223d6685..a3b0ad1166b2 100644
--- a/pkgs/kde/gear/audiotube/default.nix
+++ b/pkgs/kde/gear/audiotube/default.nix
@@ -49,7 +49,11 @@ mkKdeDerivation {
   ++ pythonDeps;
 
   qtWrapperArgs = [
-    "--prefix PYTHONPATH : ${ps.makePythonPath pythonDeps}"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    (ps.makePythonPath pythonDeps)
   ];
+
   meta.mainProgram = "audiotube";
 }
diff --git a/pkgs/kde/gear/k3b/default.nix b/pkgs/kde/gear/k3b/default.nix
index 35375253a8d1..aa6b9f043b52 100644
--- a/pkgs/kde/gear/k3b/default.nix
+++ b/pkgs/kde/gear/k3b/default.nix
@@ -42,7 +42,10 @@ mkKdeDerivation {
   ];
 
   qtWrapperArgs = [
-    "--prefix PATH : /run/wrappers/bin:${
+    "--prefix"
+    "PATH"
+    ":"
+    "/run/wrappers/bin:${
       lib.makeBinPath [
         cdrdao
         cdrtools
@@ -56,12 +59,13 @@ mkKdeDerivation {
     }"
 
     # FIXME: this should really be done with patchelf --add-rpath, but it breaks the binary somehow
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        cdparanoia
-        libdvdcss
-      ]
-    }"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [
+      cdparanoia
+      libdvdcss
+    ])
   ];
 
   meta.mainProgram = "k3b";
diff --git a/pkgs/kde/gear/kamoso/default.nix b/pkgs/kde/gear/kamoso/default.nix
index 160eacf6ac7a..7f4fa2cf75ce 100644
--- a/pkgs/kde/gear/kamoso/default.nix
+++ b/pkgs/kde/gear/kamoso/default.nix
@@ -16,7 +16,11 @@ mkKdeDerivation {
     gst_all_1.gst-plugins-bad
   ];
 
-  qtWrapperArgs = [ "--set FREI0R_PATH ${frei0r}/lib/frei0r-1" ];
+  qtWrapperArgs = [
+    "--set"
+    "FREI0R_PATH"
+    "${frei0r}/lib/frei0r-1"
+  ];
 
   preFixup = ''
     qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
diff --git a/pkgs/kde/gear/kcachegrind/default.nix b/pkgs/kde/gear/kcachegrind/default.nix
index d657c059ca22..638a7c8d1dea 100644
--- a/pkgs/kde/gear/kcachegrind/default.nix
+++ b/pkgs/kde/gear/kcachegrind/default.nix
@@ -10,6 +10,9 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ qttools ];
 
   qtWrapperArgs = [
-    "--suffix PATH : ${lib.makeBinPath [ graphviz ]}"
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ graphviz ])
   ];
 }
diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
index c7f691ea7147..8db1e6a43563 100644
--- a/pkgs/kde/gear/kdenlive/default.nix
+++ b/pkgs/kde/gear/kdenlive/default.nix
@@ -57,7 +57,9 @@ mkKdeDerivation {
   ];
 
   qtWrapperArgs = [
-    "--set FREI0R_PATH ${frei0r}/lib/frei0r-1"
+    "--set"
+    "FREI0R_PATH"
+    "${frei0r}/lib/frei0r-1"
   ];
 
   meta.mainProgram = "kdenlive";
diff --git a/pkgs/kde/gear/kdepim-runtime/default.nix b/pkgs/kde/gear/kdepim-runtime/default.nix
index e3cd581afcd5..9586f4f27636 100644
--- a/pkgs/kde/gear/kdepim-runtime/default.nix
+++ b/pkgs/kde/gear/kdepim-runtime/default.nix
@@ -29,11 +29,12 @@ mkKdeDerivation {
   ];
 
   qtWrapperArgs = [
-    "--prefix SASL_PATH : ${
-      lib.makeSearchPath "lib/sasl2" [
-        cyrus_sasl.out
-        libkgapi
-      ]
-    }"
+    "--prefix"
+    "SASL_PATH"
+    ":"
+    (lib.makeSearchPath "lib/sasl2" [
+      cyrus_sasl.out
+      libkgapi
+    ])
   ];
 }
diff --git a/pkgs/kde/gear/kmahjongg/default.nix b/pkgs/kde/gear/kmahjongg/default.nix
index 1816b16f283c..6a5bb49f1560 100644
--- a/pkgs/kde/gear/kmahjongg/default.nix
+++ b/pkgs/kde/gear/kmahjongg/default.nix
@@ -12,6 +12,12 @@ mkKdeDerivation {
     qtsvg
   ];
 
-  qtWrapperArgs = [ "--prefix XDG_DATA_DIRS : ${libkmahjongg}/share" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "XDG_DATA_DIRS"
+    ":"
+    "${libkmahjongg}/share"
+  ];
+
   meta.mainProgram = "kmahjongg";
 }
diff --git a/pkgs/kde/gear/kpat/default.nix b/pkgs/kde/gear/kpat/default.nix
index 0462c8c4f9aa..c27efa5819f0 100644
--- a/pkgs/kde/gear/kpat/default.nix
+++ b/pkgs/kde/gear/kpat/default.nix
@@ -20,6 +20,12 @@ mkKdeDerivation {
     freecell-solver
   ];
 
-  qtWrapperArgs = [ "--prefix XDG_DATA_DIRS : ${libkdegames}/share" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "XDG_DATA_DIRS"
+    ":"
+    "${libkdegames}/share"
+  ];
+
   meta.mainProgram = "kpat";
 }
diff --git a/pkgs/kde/misc/glaxnimate/default.nix b/pkgs/kde/misc/glaxnimate/default.nix
index 130589b0f34f..61d9c3212025 100644
--- a/pkgs/kde/misc/glaxnimate/default.nix
+++ b/pkgs/kde/misc/glaxnimate/default.nix
@@ -34,12 +34,13 @@ mkKdeDerivation rec {
   ];
 
   qtWrapperArgs = [
-    "--prefix PYTHONPATH : ${
-      python3Packages.makePythonPath [
-        python3Packages.pillow
-        python3Packages.lottie
-      ]
-    }"
+    "--prefix"
+    "PYTHONPATH"
+    ":"
+    (python3Packages.makePythonPath [
+      python3Packages.pillow
+      python3Packages.lottie
+    ])
   ];
 
   passthru.tests.version = testers.testVersion {
diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index 7f4bbb429471..b19e9c6471f8 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -35,7 +35,9 @@ mkKdeDerivation {
   # TZDIR may be unset when running through the kwin_wayland wrapper,
   # but we need it for the lockscreen clock to render
   qtWrapperArgs = [
-    "--set-default TZDIR /etc/zoneinfo"
+    "--set-default"
+    "TZDIR"
+    "/etc/zoneinfo"
   ];
 
   extraNativeBuildInputs = [
diff --git a/pkgs/kde/plasma/plasma-desktop/default.nix b/pkgs/kde/plasma/plasma-desktop/default.nix
index e9fa2ec669f4..aa5bfc92cfbb 100644
--- a/pkgs/kde/plasma/plasma-desktop/default.nix
+++ b/pkgs/kde/plasma/plasma-desktop/default.nix
@@ -64,5 +64,10 @@ mkKdeDerivation {
   ];
 
   # wrap kaccess with wrapped gsettings so it can access accessibility schemas
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ gsettings-wrapper ]}" ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ gsettings-wrapper ])
+  ];
 }
diff --git a/pkgs/kde/plasma/plasma-keyboard/default.nix b/pkgs/kde/plasma/plasma-keyboard/default.nix
index be510d3ef01d..e12d11b68841 100644
--- a/pkgs/kde/plasma/plasma-keyboard/default.nix
+++ b/pkgs/kde/plasma/plasma-keyboard/default.nix
@@ -18,7 +18,9 @@ mkKdeDerivation {
 
   qtWrapperArgs = [
     # FIXME: fix this upstream? This should probably be XDG_DATA_DIRS
-    "--set QT_VIRTUALKEYBOARD_HUNSPELL_DATA_PATH /run/current-system/sw/share/hunspell/"
+    "--set"
+    "QT_VIRTUALKEYBOARD_HUNSPELL_DATA_PATH"
+    "/run/current-system/sw/share/hunspell/"
   ];
 
   # themes rely on non-global imports
