From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gst_all_1.gst-plugins-good: refactor mesonFlags
Date: Thu, 06 Aug 2026 15:04:36 +0000
Message-ID: <549902.patch.3c13877d44d3@nixpkgs.nixlore.dev>
In-Reply-To: <549902@nixpkgs.nixlore.dev>
References: <549902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549902/commits/3c13877d44d36f7c6f3f8c4ad3e76602d197d7b3
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/good/default.nix      | 85 +++++++++----------
 1 file changed, 41 insertions(+), 44 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index ab6bf03ba581..00b47201a47e 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   replaceVars,
   meson,
   nasm,
@@ -16,8 +15,6 @@
   libGL,
   libv4l,
   libdv,
-  libavc1394,
-  libiec61883,
   libvpx,
   libdrm,
   speex,
@@ -53,6 +50,10 @@
   libxext,
   libxdamage,
   ncurses,
+  enableFireWire ? stdenv.hostPlatform.isLinux,
+  libavc1394,
+  libiec61883,
+  enableOSS ? stdenv.hostPlatform.isLinux,
   enableWayland ? stdenv.hostPlatform.isLinux,
   wayland,
   wayland-protocols,
@@ -200,9 +201,11 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libv4l
     libpulseaudio
+    libgudev
+  ]
+  ++ lib.optionals enableFireWire [
     libavc1394
     libiec61883
-    libgudev
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_gstreamer
@@ -214,45 +217,38 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
   ];
 
-  mesonFlags = [
-    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
-    (lib.mesonEnable "doc" enableDocumentation)
-    (lib.mesonEnable "asm" true)
-  ]
-  ++ lib.optionals (!qt5Support) [
-    "-Dqt5=disabled"
-  ]
-  ++ lib.optionals (!qt6Support) [
-    "-Dqt6=disabled"
-  ]
-  ++ lib.optionals (!gtkSupport) [
-    "-Dgtk3=disabled"
-  ]
-  ++ lib.optionals (!enableX11) [
-    "-Dximagesrc=disabled" # Linux-only
-  ]
-  ++ lib.optionals (!enableJack) [
-    "-Djack=disabled"
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    "-Ddv1394=disabled" # Linux only
-    "-Doss4=disabled" # Linux only
-    "-Doss=disabled" # Linux only
-    "-Dpulse=disabled" # TODO check if we can keep this enabled
-    "-Dv4l2-gudev=disabled" # Linux-only
-    "-Dv4l2=disabled" # Linux-only
-  ]
-  ++ (
-    if raspiCameraSupport then
-      [
-        "-Drpi-lib-dir=${libraspberrypi}/lib"
-      ]
-    else
-      [
-        "-Drpicamsrc=disabled"
-      ]
-  );
+  mesonFlags =
+    lib.mapAttrsToList lib.mesonEnable {
+      orc = true;
+      orc-compiler = true;
+      nls = true;
+
+      tests = finalAttrs.finalPackage.doCheck;
+
+      examples = false; # requires many dependencies and probably not useful for our users
+      glib_debug = false; # cast checks should be disabled on stable releases
+      doc = enableDocumentation;
+      asm = true;
+      qt5 = qt5Support;
+      qt6 = qt6Support;
+      gtk3 = gtkSupport;
+      ximagesrc = enableX11; # Linux-only
+      jack = enableJack;
+
+      # Linux only
+      dv1394 = enableFireWire;
+      oss = enableOSS;
+      oss4 = enableOSS;
+      pulse = stdenv.hostPlatform.isLinux; # TODO check if we can keep this enabled
+      v4l2 = stdenv.hostPlatform.isLinux;
+      v4l2-gudev = stdenv.hostPlatform.isLinux;
+
+      rpicamsrc = raspiCameraSupport;
+    }
+    ++ lib.optionals raspiCameraSupport [
+      (lib.mesonOption "rpi-header-dir" "${lib.getDev libraspberrypi}/include")
+      (lib.mesonOption "rpi-lib-dir" "${lib.getLib libraspberrypi}/lib")
+    ];
 
   postPatch = ''
     patchShebangs \
@@ -264,7 +260,7 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_LDFLAGS =
       # linking error on Darwin
       # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
-      "-lncurses";
+      lib.optionalString stdenv.hostPlatform.isDarwin "-lncurses";
   };
 
   # fails 1 tests with "Unexpected critical/warning: g_object_set_is_valid_property: object class 'GstRtpStorage' has no property named ''"
@@ -273,6 +269,7 @@ stdenv.mkDerivation (finalAttrs: {
   # must be explicitly set since 5590e365
   dontWrapQtApps = true;
 
+  # Note: gst-plugins-good produces no pkg-config files unless building static libraries
   preFixup = ''
     moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
   '';
