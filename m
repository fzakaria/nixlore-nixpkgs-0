From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kodi: add `cecSupport` flag that defaults to true
Date: Thu, 03 Dec 2026 17:47:27 +0000
Message-ID: <597141.patch.43daf4a51534@nixpkgs.nixlore.dev>
In-Reply-To: <597141@nixpkgs.nixlore.dev>
References: <597141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597141/commits/43daf4a515349d0a908e2a221e1f3457824b911d
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run [cecdaemon](https://github.com/simons-public/cecdaemon),
I don't want it fighting with kodi for control of my cec device.
---
 pkgs/applications/video/kodi/unwrapped.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index ccde76e7413b..b9c16ec5cedf 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -9,6 +9,7 @@
   libtool,
   makeWrapper,
   pkg-config,
+  cecSupport ? true,
   cmake,
   yasm,
   python3Packages,
@@ -341,8 +342,6 @@ stdenv.mkDerivation (
       zip
       unzip
       mesa-demos
-      libcec
-      libcec_platform
       dcadec
       libuuid
       libxcrypt
@@ -381,6 +380,10 @@ stdenv.mkDerivation (
       libxtst
       libxfixes
     ]
+    ++ lib.optionals cecSupport [
+      libcec
+      libcec_platform
+    ]
     ++ lib.optional dbusSupport dbus
     ++ lib.optional nfsSupport libnfs
     ++ lib.optional pulseSupport libpulseaudio
@@ -448,6 +451,7 @@ stdenv.mkDerivation (
       "-DENABLE_INTERNAL_RapidJSON=OFF"
       "-DENABLE_OPTICAL=${if opticalSupport then "ON" else "OFF"}"
       "-DENABLE_VDPAU=${if vdpauSupport then "ON" else "OFF"}"
+      "-DENABLE_CEC=${if cecSupport then "ON" else "OFF"}"
       "-DSWIG_EXECUTABLE=${buildPackages.swig}/bin/swig"
       "-DFLATBUFFERS_FLATC_EXECUTABLE=${buildPackages.flatbuffers}/bin/flatc"
       "-DPYTHON_EXECUTABLE=${buildPackages.python3Packages.python}/bin/python"
@@ -508,13 +512,15 @@ stdenv.mkDerivation (
               [
                 curl
                 libmad
-                libcec
-                libcec_platform
                 libass
               ]
               ++ lib.optional vdpauSupport libvdpau
               ++ lib.optional nfsSupport libnfs
               ++ lib.optional rtmpSupport rtmpdump
+              ++ lib.optionals cecSupport [
+                libcec
+                libcec_platform
+              ]
             )
           }"
       done
