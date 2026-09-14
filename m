From: "Celio Grand" <celiogrand@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] todesk: 4.7.2.0 -> 4.9.6.0
Date: Mon, 14 Sep 2026 06:40:06 +0000
Message-ID: <563106.patch.a82b6862b1de@nixpkgs.nixlore.dev>
In-Reply-To: <563106@nixpkgs.nixlore.dev>
References: <563106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563106/commits/a82b6862b1de15d5cdeb10da993f556abf447299
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the current upstream release. This needs more than a version and
hash bump: the 4.9.6.0 binaries no longer start with the existing wrapper.

- Add libgbm, libpng, libxcb, libxcb-util, libxcb-keysyms and libxcb-wm to
  targetPkgs. 4.9.6.0 links against libgbm.so.1, libpng16.so.16 and a number
  of xcb libraries that 4.7.2.0 did not.
- Copy libzulerLog.so from $out/bin to $out/lib. It is a new vendored
  library that only exists in opt/todesk/bin, which is not part of the FHS
  environment's ld search path. Same reason the existing libmfx.so.1 and
  libglut.so.3 copies exist.
- Copy libigdgmm.so.12 the same way. The bundled Intel VA-API driver
  (iHD_drv_video.so) has an empty RUNPATH and needs it to be findable, so
  without the copy libva cannot load the driver and falls back to software
  video. This one is pre-existing and not caused by the update.
- Export GDK_BACKEND=x11. Under the Wayland backend the GUI aborts with
  "xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb"
  followed by "Gdk-ERROR: Failed to create XKB context". The FHS environment
  has no /usr/share/X11/xkb to point libxkbcommon at. Upstream's own launcher
  (usr/local/bin/todesk) forces the X11 backend for this reason.
- Drop the unused bash, coreutils, glibc and procps. buildFHSEnv already
  provides the first three from its base package list, and nothing in the
  package links against a library from procps or calls one of its binaries.
  Verified by building and running the package without them.

Verified on x86_64-linux: both `todesk` (GUI window renders) and
`todesk service` (daemon listens on 127.0.0.1:35600, writes config.ini and
reg.conf to /var/lib/todesk and registers a client ID) start successfully.

Refs: #523167
---
 pkgs/by-name/to/todesk/package.nix | 33 +++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index af90b505eaae..8be26ff3281d 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  procps,
   fetchurl,
   dpkg,
   writeShellScript,
@@ -14,14 +13,17 @@
   libxext,
   libx11,
   libxrandr,
-  glibc,
   cairo,
   libva,
+  libgbm,
+  libpng,
+  libxcb,
+  libxcb-util,
+  libxcb-keysyms,
+  libxcb-wm,
   libdrm,
-  coreutils,
   libxi,
   libGL,
-  bash,
   libxcomposite,
   libxdamage,
   libxfixes,
@@ -36,13 +38,13 @@
 }:
 
 let
-  version = "4.7.2.0";
+  version = "4.9.6.0";
   todesk-unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "todesk-unwrapped";
     version = version;
     src = fetchurl {
-      url = "https://web.archive.org/web/20250302114501if_/https://newdl.todesk.com/linux/todesk-v4.7.2.0-amd64.deb";
-      hash = "sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=";
+      url = "https://web.archive.org/web/20260908130616if_/https://dl.todesk.com/linux/todesk-v4.9.6.0-amd64.deb";
+      hash = "sha256-t+KgiUmW7k40/LPd+zlpLHKUPAWxM6c69J9IBD19rBY=";
     };
     nativeBuildInputs = [ dpkg ];
 
@@ -60,6 +62,8 @@ let
       mv "$out/opt/todesk/bin" "$out/bin"
       cp "$out/bin/libmfx.so.1" "$out/lib"
       cp "$out/bin/libglut.so.3" "$out/lib"
+      cp "$out/bin/libzulerLog.so" "$out/lib"
+      cp "$out/bin/libigdgmm.so.12" "$out/lib"
       mkdir "$out/opt/todesk/config"
       mkdir "$out/opt/todesk/bin"
       mkdir -p "$out/share/applications"
@@ -82,15 +86,11 @@ buildFHSEnv {
     systemdMinimal
     glib
     libz
-    bash
-    coreutils
     libx11
     libxext
     libxrandr
-    glibc
     libdrm
     libGL
-    procps
     cairo
     libxcomposite
     libxdamage
@@ -102,16 +102,25 @@ buildFHSEnv {
     gdk-pixbuf
     pango
     libva
+    libgbm
+    libpng
+    libxcb
+    libxcb-util
+    libxcb-keysyms
+    libxcb-wm
   ];
   extraBwrapArgs = [
     "--tmpfs /opt/todesk"
-    "--bind /var/lib/todesk /opt/todesk/config" # create the folder before bind to avoid permission denided.
+    # /var/lib/todesk must already exist: bwrap treats a missing --bind source
+    # as a fatal error. On NixOS, services.todesk creates it via StateDirectory.
+    "--bind /var/lib/todesk /opt/todesk/config"
     "--bind ${todesk-unwrapped}/bin /opt/todesk/bin"
     "--bind /var/lib/todesk /etc/todesk" # service write uuid here. Such a pain!
   ]; # soft link doesn't work so that we should bind ourselves
   runScript = writeShellScript "ToDesk.sh" ''
     export LIBVA_DRIVER_NAME=iHD
     export LIBVA_DRIVERS_PATH=${todesk-unwrapped}/bin
+    export GDK_BACKEND=x11
     if [ "''${1}" = 'service' ]
     then
         /opt/todesk/bin/ToDesk_Service
