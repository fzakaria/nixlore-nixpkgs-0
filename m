From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pipewire: 1.4.10 -> 1.6.0, enable structuredAttrs
Date: Fri, 20 Feb 2026 15:12:12 +0000
Message-ID: <492490.patch.863e6a3d7cab@nixpkgs.nixlore.dev>
In-Reply-To: <492490@nixpkgs.nixlore.dev>
References: <492490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492490/commits/863e6a3d7cabc8fef5d698dc13d33bf6dcd945f2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipewire/package.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index d787e2c7af78..a87dfcd6d32c 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -51,8 +51,12 @@
   fdk_aac,
   libopus,
   ldacbt,
+  libldac-dec,
+  spandsp,
   modemmanager,
   libpulseaudio,
+  onnxruntimeSupport ? false,
+  onnxruntime,
   zeroconfSupport ? true,
   avahi,
   raopSupport ? true,
@@ -84,7 +88,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pipewire";
-  version = "1.4.10";
+  version = "1.6.0";
 
   outputs = [
     "out"
@@ -99,8 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "pipewire";
     repo = "pipewire";
-    rev = finalAttrs.version;
-    sha256 = "sha256-/Av2iXWInsY6S+PdbfCm1AFtHEFt4LXhgRJ6r9lqOpM=";
+    tag = finalAttrs.version;
+    hash = "sha256-Xc5ouBvT8v0hA3lPfCjhCicoem0jk4knevj7LJJipJ4=";
   };
 
   patches = [
@@ -111,6 +115,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     docutils
@@ -160,7 +166,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional webrtcAudioProcessingSupport webrtc-audio-processing
   ++ lib.optional stdenv.hostPlatform.isLinux alsa-lib
-  ++ lib.optional ldacbtSupport ldacbt
+  ++ lib.optionals ldacbtSupport [
+    ldacbt
+    libldac-dec
+  ]
   ++ lib.optional libcameraSupport libcamera
   ++ lib.optional zeroconfSupport avahi
   ++ lib.optional raopSupport openssl
@@ -182,9 +191,11 @@ stdenv.mkDerivation (finalAttrs: {
     liblc3
     sbc
     fdk_aac
+    spandsp
   ]
   ++ lib.optional ffadoSupport ffado
   ++ lib.optional stdenv.hostPlatform.isLinux libselinux
+  ++ lib.optional onnxruntimeSupport onnxruntime
   ++ lib.optional modemmanagerSupport modemmanager;
 
   # Valgrind binary is required for running one optional test.
@@ -212,7 +223,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "avb" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "v4l2" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "pipewire-v4l2" stdenv.hostPlatform.isLinux)
-    (lib.mesonEnable "systemd" enableSystemd)
+    (lib.mesonEnable "libsystemd" enableSystemd)
     (lib.mesonEnable "systemd-system-service" enableSystemd)
     (lib.mesonEnable "udev" (!enableSystemd && stdenv.hostPlatform.isLinux))
     (lib.mesonEnable "ffmpeg" true)
@@ -241,6 +252,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "compress-offload" true)
     (lib.mesonEnable "man" true)
     (lib.mesonEnable "snap" false) # we don't currently have a working snapd
+    (lib.mesonEnable "onnxruntime" onnxruntimeSupport)
   ];
 
   # Fontconfig error: Cannot load default config file
@@ -253,8 +265,9 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs doc/*.py
     patchShebangs doc/input-filter-h.sh
 
-    # Remove installed-test that runs forever
+    # Remove problematic installed-tests
     sed -i -e "/test-pipewire-alsa-stress/d" pipewire-alsa/tests/meson.build
+    sed -i -e "/benchmark-aec/d" spa/tests/meson.build
   '';
 
   postInstall = ''
