From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: build on darwin
Date: Sat, 05 Dec 2026 04:16:59 +0000
Message-ID: <597790.patch.6a36c69bda5b@nixpkgs.nixlore.dev>
In-Reply-To: <597790@nixpkgs.nixlore.dev>
References: <597790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597790/commits/6a36c69bda5b7f8228acf055292ce4a3c289ffec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Antigravity (Gemini 4 Hydrogen xhigh)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 3672b68fa70fbd2408e402f96bb6307e6a85272f)
---
 pkgs/by-name/cl/clementine/package.nix | 42 +++++++++++++++++++++++---
 1 file changed, 37 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index 3fe4f6ad4d62..0793cc0c0a59 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -7,6 +7,7 @@
   chromaprint,
   gettext,
   glib,
+  glib-networking,
   gst_all_1,
   libxml2,
   qt6,
@@ -24,6 +25,7 @@
   protobuf,
   pkg-config,
   sparsehash,
+  versionCheckHook,
   config,
   alsa-lib,
 
@@ -64,27 +66,30 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    alsa-lib
     boost
     chromaprint
     fftw
     gettext
     glib
+    glib-networking
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-bad
     gst_all_1.gstreamer
-    libGLU
-    libpulseaudio
     libxml2
     protobuf
     qt6.qtbase
     qt6.qt5compat
     qt6.qtsvg
-    qt6.qtwayland
     sqlite
     taglib
     zlib
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libGLU
+    libpulseaudio
+    qt6.qtwayland
+  ]
   # gst_plugins needed for setup-hooks
   ++ gst_plugins
   ++ lib.optionals withIpod [
@@ -108,21 +113,48 @@ stdenv.mkDerivation (finalAttrs: {
     # TODO: use pkgs.libprojectm once projectM 4.2 is released.
     # Requires projectm_opengl_render_frame_fbo (https://github.com/projectM-visualizer/projectm/pull/815)
     (lib.cmakeBool "USE_SYSTEM_PROJECTM" false)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Avoid macdeploy.py/codesign and bundle-relative Qt/GStreamer paths
+    (lib.cmakeBool "USE_BUNDLE" false)
+    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" stdenv.hostPlatform.darwinMinVersion)
+    # Qt6DBus is pulled in via qtbase on Darwin, enabling Linux D-Bus/UDisks2/Wiimote backends
+    (lib.cmakeBool "ENABLE_DBUS" false)
+    (lib.cmakeBool "ENABLE_UDISKS2" false)
+    (lib.cmakeBool "ENABLE_WIIMOTEDEV" false)
   ];
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r clementine.app $out/Applications/clementine.app
+    rm -f $out/Applications/clementine.app/Contents/Resources/qt.conf
+    cp clementine-tagreader $out/Applications/clementine.app/Contents/MacOS/clementine-tagreader
+  '';
+
   preFixup = ''
     qtWrapperArgs+=(
       --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+      --prefix GIO_EXTRA_MODULES : "${glib-networking.out}/lib/gio/modules"
     )
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/bin
+    ln -s ../Applications/clementine.app/Contents/MacOS/clementine $out/bin/clementine
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  # mac::MacMain() initializes NSApplication (_RegisterApplication) before parsing --version, which aborts inside the Darwin sandbox
+  doInstallCheck = stdenv.hostPlatform.isLinux;
+
   meta = {
     changelog = "https://github.com/clementine-player/Clementine/releases/tag/${finalAttrs.src.tag}";
     downloadPage = "https://github.com/clementine-player/Clementine";
     description = "Multiplatform music player";
     homepage = "https://www.clementine-player.org";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "clementine";
     maintainers = with lib.maintainers; [ phanirithvij ];
   };
