From: "nbresler" <nbresler@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: add macOS support to apmplanner2
Date: Sat, 15 Nov 2025 03:37:57 +0000
Message-ID: <461806.patch.9f977eae0986@nixpkgs.nixlore.dev>
In-Reply-To: <461806@nixpkgs.nixlore.dev>
References: <461806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461806/commits/9f977eae09865e02a5001b710ebef884199ae0a4
X-GitHub-Login: NoahBres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/apmplanner2/default.nix  | 84 +++++++++++++++++--
 1 file changed, 75 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/robotics/apmplanner2/default.nix b/pkgs/applications/science/robotics/apmplanner2/default.nix
index e606edb0fe0e..637c49de76d8 100644
--- a/pkgs/applications/science/robotics/apmplanner2/default.nix
+++ b/pkgs/applications/science/robotics/apmplanner2/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
+  stdenv,
   mkDerivation,
   fetchFromGitHub,
   qmake,
   qtbase,
   qtscript,
-  qtwebkit,
+  qtmultimedia,
   qtserialport,
   qtsvg,
   qtdeclarative,
@@ -29,28 +30,91 @@ mkDerivation rec {
     sha256 = "0wvbfjnnf7sh6fpgw8gimh5hgzywj3nwrgr80r782f5gayd3v2l1";
   };
 
+  # After qmake generates the Makefile, fix bundled framework and QML references
+  postConfigure = lib.optionalString stdenv.isDarwin ''
+    # Remove references to bundled SDL2 framework and use nix SDL2 instead
+    substituteInPlace Makefile \
+      --replace-fail \
+        "-F$PWD/libs/lib/Frameworks -framework SDL2" \
+        "-L${lib.getLib SDL2}/lib -lSDL2" \
+      --replace-fail \
+        "-I$PWD/libs/lib/Frameworks/SDL2.framework/Headers" \
+        "-I${lib.getDev SDL2}/include/SDL2"
+
+    # Remove bundled framework copy command (doesn't support arm64)
+    substituteInPlace Makefile \
+      --replace-fail \
+        "cp -f -R -L $PWD/libs/lib/Frameworks" \
+        "true # skip bundled frameworks copy"
+
+    # Remove install_name_tool command for bundled SDL2 framework
+    substituteInPlace Makefile \
+      --replace-fail \
+        "install_name_tool -change @rpath/SDL2.framework/Versions/A/SDL2" \
+        "true # skip SDL2 install_name_tool ||"
+
+    # Fix QtQuick QML copy commands - qtdeclarative has qml dir, not qtbase
+    substituteInPlace Makefile \
+      --replace-fail \
+        "/qml/QtQuick " \
+        "/lib/qt-${qtbase.qtCompatVersion}/qml/QtQuick " \
+      --replace-fail \
+        "/qml/QtQuick.2 " \
+        "/lib/qt-${qtbase.qtCompatVersion}/qml/QtQuick.2 "
+  '';
+
   buildInputs = [
-    alsa-lib
-    libsndfile
-    flite
-    openssl
-    udev
-    SDL2
     qtbase
     qtscript
-    qtwebkit
+    qtmultimedia
     qtserialport
     qtsvg
     qtdeclarative
     qtquickcontrols2
+    SDL2
+  ]
+  ++ lib.optionals stdenv.isLinux [
+    alsa-lib
+    libsndfile
+    flite
+    openssl
+    udev
   ];
 
   nativeBuildInputs = [ qmake ];
 
   qmakeFlags = [ "apm_planner.pro" ];
 
+  # Add SDL2 include path for Darwin
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev SDL2}/include/SDL2";
+
+  # Link Darwin frameworks needed by SDL2
+  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin (toString [
+    "-L${SDL2}/lib"
+    "-lSDL2"
+    "-framework ApplicationServices"
+    "-framework CoreAudio"
+    "-framework AudioToolbox"
+    "-framework CoreFoundation"
+    "-framework IOKit"
+  ]);
+
+  # Post-install fixup for macOS bundle
+  postInstall = lib.optionalString stdenv.isDarwin ''
+        mkdir -p $out/Applications
+        cp -r release/apmplanner2.app $out/Applications/
+
+        # Create a wrapper script in bin for nix run
+        mkdir -p $out/bin
+        cat > $out/bin/apmplanner2 <<EOF
+    #!/bin/sh
+    exec "$out/Applications/apmplanner2.app/Contents/MacOS/apmplanner2" "\$@"
+    EOF
+        chmod +x $out/bin/apmplanner2
+  '';
+
   # this ugly hack is necessary, as `bin/apmplanner2` needs the contents of `share/APMPlanner2` inside of `bin/`
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.isLinux ''
     ln --relative --symbolic $out/share/APMPlanner2/* $out/bin/
     substituteInPlace $out/share/applications/apmplanner2.desktop \
       --replace /usr $out
@@ -65,5 +129,7 @@ mkDerivation rec {
     homepage = "https://ardupilot.org/planner2/";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ wucke13 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "apmplanner2";
   };
 }
