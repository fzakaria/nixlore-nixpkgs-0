From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] portaudio: fix mingw/windows builds
Date: Tue, 24 Feb 2026 03:49:23 +0000
Message-ID: <493549.patch.8488c023edb0@nixpkgs.nixlore.dev>
In-Reply-To: <493549@nixpkgs.nixlore.dev>
References: <493549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493549/commits/8488c023edb04891edffbe3f4e50e1890cb6996f
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 30 ++++++++++++++++++---------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 00098602e013..10577e1bcd29 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -6,8 +6,11 @@
   libjack2,
   pkg-config,
   which,
-}:
+  cmake,
+}: let
+  hp = stdenv.hostPlatform;
 
+in
 stdenv.mkDerivation rec {
   pname = "portaudio";
   version = "190700_20210406";
@@ -21,19 +24,26 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     which
-  ];
-  buildInputs =
-    [
-      libjack2
-    ]
-    # Enabling alsa causes linux-only sources to be built
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+  ] ++ lib.optional hp.isWindows
+    # zynaddsubfx cannot find portaudio without also building portaudio via
+    # cmake suspect fixable, but will have to look in to why.
+    cmake
+  ;
+
+  buildInputs = lib.optionals (!hp.isWindows) [
+    libjack2
+  ]
+  # Enabling alsa causes linux-only sources to be built
+  ++ lib.optionals hp.isLinux [ alsa-lib ];
 
   configureFlags = [
     "--disable-mac-universal"
     "--enable-cxx"
   ];
 
+  # for some reason we can't link this driver, needs investigating.
+  # ASIO or jack support is could be considered for windows targets
+  cmakeFlags =  lib.optional hp.isWindows "-DPA_USE_WDMKS=0";
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=nullability-inferred-on-nested-type -Wno-error=nullability-completeness-on-arrays -Wno-error=implicit-const-int-float-conversion";
 
   # Disable parallel build as it fails as:
@@ -53,11 +63,11 @@ stdenv.mkDerivation rec {
     ''
       make install
     ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
+    + lib.optionalString hp.isLinux ''
       # fixup .pc file to find alsa library
       sed -i "s|-lasound|-L${alsa-lib.out}/lib -lasound|" "$out/lib/pkgconfig/"*.pc
     ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    + lib.optionalString hp.isDarwin ''
       cp include/pa_mac_core.h $out/include/pa_mac_core.h
     '';
 
