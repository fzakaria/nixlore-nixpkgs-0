From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] magicq: 1.9.7.3 -> 1.9.9.0
Date: Sat, 10 Oct 2026 10:07:07 +0000
Message-ID: <572437.patch.d86275d11fcb@nixpkgs.nixlore.dev>
In-Reply-To: <572437@nixpkgs.nixlore.dev>
References: <572437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572437/commits/d86275d11fcb42bf6982e5432cc08bf83961eb83
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magicq/package.nix | 44 ++++++++++++++++++++----------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ma/magicq/package.nix b/pkgs/by-name/ma/magicq/package.nix
index 3c69572c5c15..fbd0ab7c8c7f 100644
--- a/pkgs/by-name/ma/magicq/package.nix
+++ b/pkgs/by-name/ma/magicq/package.nix
@@ -7,25 +7,30 @@
   makeDesktopItem,
   dpkg,
   alsa-lib-with-plugins,
-  ffmpeg_4,
+  ffmpeg_8,
   libGL,
   libGLU,
   libarchive,
   libgcc,
-  qt5,
+  qt6,
+  qt6Packages,
   libusb-compat-0_1,
   libusb1,
   libz,
   portaudio,
+  libtommath,
+  kissfftFloat,
+  pugixml,
+  pipewire,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "magicq";
-  version = "1.9.7.3";
+  version = "1.9.9.0";
   src_version = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
 
   src = fetchurl {
     url = "https://secure.chamsys.co.uk/downloads/v${finalAttrs.src_version}/magicq_ubuntu_v${finalAttrs.src_version}.deb";
-    hash = "sha256-FsVSt9iIhwL/wI2XYmKJrA7800wFQ2qJ/uF3bbMLw0Q=";
+    hash = "sha256-0aXbTrQJY+6l202NLw1PjxOFUgl5lUHz5G3RbGDNRkw=";
   };
 
   strictDeps = true;
@@ -35,39 +40,50 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
     copyDesktopItems
     dpkg
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
   buildInputs = [
     alsa-lib-with-plugins
-    ffmpeg_4
+    ffmpeg_8
     libGL
     libGLU
     libarchive
     libgcc
-    qt5.qtbase
-    qt5.qtmultimedia
-    qt5.qtbase
+    libtommath
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtwayland
+    qt6.qt5compat
+    qt6.qt3d
+    qt6Packages.qzxing
     libusb-compat-0_1
     libusb1
     libz
     portaudio
+    kissfftFloat
+    (pugixml.override {
+      shared = true;
+    })
   ];
 
   installPhase = ''
     mkdir $out
     cp -r . $out
-    rm -r $out/opt/magicq/lib
-    rm $out/opt/magicq/plugins/imageformats/libqtiff.so
-    rm $out/opt/magicq/plugins/printsupport/libcupsprintersupport.so
-    rm $out/opt/magicq/plugins/mediaservice/libgstcamerabin.so
+    rm -r $out/opt/magicq/lib/*
     mv $out/usr/share $out/share
     runHook postInstall
   '';
 
   postFixup = ''
+    # Fix magicq searching for the lower-case library name
+    ln -s ${qt6Packages.qzxing}/lib/libQZXing.so \
+    $out/opt/magicq/lib/libqzxing.so
+
     mkdir $out/bin
     makeWrapper $out/opt/magicq/bin/mqqt $out/bin/magicq \
-    --chdir $out/opt/magicq
+      --chdir $out/opt/magicq \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pipewire ]}
+
     wrapQtApp $out/bin/magicq
     sed "s|@out@|$out|g" -i $out/share/applications/magicq.desktop
   '';
