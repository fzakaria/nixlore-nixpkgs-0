From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xygrib: migrate to by-name
Date: Tue, 10 Feb 2026 23:11:48 +0000
Message-ID: <489241.patch.4387389a28b2@nixpkgs.nixlore.dev>
In-Reply-To: <489241@nixpkgs.nixlore.dev>
References: <489241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489241/commits/4387389a28b22e7bb42fc8c657d59f523c7e1211
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xygrib/default.nix | 81 -----------------------
 pkgs/by-name/xy/xygrib/package.nix        | 79 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 79 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/misc/xygrib/default.nix
 create mode 100644 pkgs/by-name/xy/xygrib/package.nix

diff --git a/pkgs/applications/misc/xygrib/default.nix b/pkgs/applications/misc/xygrib/default.nix
deleted file mode 100644
index 67d3e165702b..000000000000
--- a/pkgs/applications/misc/xygrib/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  cmake,
-  bzip2,
-  qtbase,
-  qttools,
-  libnova,
-  proj,
-  libpng,
-  openjpeg,
-}:
-
-stdenv.mkDerivation {
-  version = "unstable-2022-05-16";
-  pname = "xygrib";
-
-  src = fetchFromGitHub {
-    owner = "opengribs";
-    repo = "XyGrib";
-    rev = "88c425ca2d7f4ba5d7ab75bfa25e177bee02d310";
-    sha256 = "sha256-qMMeRYIQqJpVRE3YjbXIiXHwS/CHs9l2QihszwQIr/A=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    bzip2
-    qtbase
-    libnova
-    proj
-    openjpeg
-    libpng
-  ];
-  cmakeFlags = [
-    "-DOPENJPEG_INCLUDE_DIR=${openjpeg.dev}/include/openjpeg-${lib.versions.majorMinor openjpeg.version}"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DLIBNOVA_LIBRARY=${libnova}/lib/libnova.dylib" ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required (VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  postInstall =
-    if stdenv.hostPlatform.isDarwin then
-      ''
-        mkdir -p "$out/Applications" "$out/XyGrib/XyGrib.app/Contents/Resources"
-        cp "../data/img/xyGrib.icns" "$out/XyGrib/XyGrib.app/Contents/Resources/xyGrib.icns"
-        mv $out/XyGrib/XyGrib.app $out/Applications
-        wrapQtApp "$out/Applications/XyGrib.app/Contents/MacOS/XyGrib"
-      ''
-    else
-      ''
-        wrapQtApp $out/XyGrib/XyGrib
-        mkdir -p $out/bin
-        ln -s $out/XyGrib/XyGrib $out/bin/xygrib
-        install -Dm444 $src/debian/xygrib.png -t $out/share/icons/hicolor/32x32/apps
-        install -Dm444 $src/debian/xygrib.desktop -t $out/share/applications
-        substituteInPlace $out/share/applications/xygrib.desktop \
-          --replace 'Exec=XyGrib' 'Exec=xygrib'
-      '';
-
-  meta = {
-    homepage = "https://opengribs.org";
-    description = "Weather Forecast Visualization";
-    mainProgram = "xygrib";
-    longDescription = ''
-      XyGrib is a leading opensource weather visualization package.
-      It interacts with OpenGribs's Grib server providing a choice
-      of global and large area atmospheric and wave models.
-    '';
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/xy/xygrib/package.nix b/pkgs/by-name/xy/xygrib/package.nix
new file mode 100644
index 000000000000..ecac076e3eed
--- /dev/null
+++ b/pkgs/by-name/xy/xygrib/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  bzip2,
+  libnova,
+  proj,
+  libpng,
+  openjpeg,
+  qt5,
+}:
+
+stdenv.mkDerivation {
+  version = "unstable-2022-05-16";
+  pname = "xygrib";
+
+  src = fetchFromGitHub {
+    owner = "opengribs";
+    repo = "XyGrib";
+    rev = "88c425ca2d7f4ba5d7ab75bfa25e177bee02d310";
+    sha256 = "sha256-qMMeRYIQqJpVRE3YjbXIiXHwS/CHs9l2QihszwQIr/A=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    bzip2
+    qt5.qtbase
+    libnova
+    proj
+    openjpeg
+    libpng
+  ];
+  cmakeFlags = [
+    "-DOPENJPEG_INCLUDE_DIR=${openjpeg.dev}/include/openjpeg-${lib.versions.majorMinor openjpeg.version}"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ "-DLIBNOVA_LIBRARY=${libnova}/lib/libnova.dylib" ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required (VERSION 3.1.0)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  postInstall =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        mkdir -p "$out/Applications" "$out/XyGrib/XyGrib.app/Contents/Resources"
+        cp "../data/img/xyGrib.icns" "$out/XyGrib/XyGrib.app/Contents/Resources/xyGrib.icns"
+        mv $out/XyGrib/XyGrib.app $out/Applications
+        wrapQtApp "$out/Applications/XyGrib.app/Contents/MacOS/XyGrib"
+      ''
+    else
+      ''
+        wrapQtApp $out/XyGrib/XyGrib
+        mkdir -p $out/bin
+        ln -s $out/XyGrib/XyGrib $out/bin/xygrib
+        install -Dm444 $src/debian/xygrib.png -t $out/share/icons/hicolor/32x32/apps
+        install -Dm444 $src/debian/xygrib.desktop -t $out/share/applications
+        substituteInPlace $out/share/applications/xygrib.desktop \
+          --replace 'Exec=XyGrib' 'Exec=xygrib'
+      '';
+
+  meta = {
+    homepage = "https://opengribs.org";
+    description = "Weather Forecast Visualization";
+    mainProgram = "xygrib";
+    longDescription = ''
+      XyGrib is a leading opensource weather visualization package.
+      It interacts with OpenGribs's Grib server providing a choice
+      of global and large area atmospheric and wave models.
+    '';
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d8a8219a1fea..d9fdcc473d32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10969,8 +10969,6 @@ with pkgs;
     xppen_4
     ;
 
-  xygrib = libsForQt5.callPackage ../applications/misc/xygrib { };
-
   ydiff = with python3.pkgs; toPythonApplication ydiff;
 
   yokadi = python3Packages.callPackage ../applications/misc/yokadi { };
