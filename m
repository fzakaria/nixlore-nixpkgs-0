From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/32] virtualgl{,Lib}: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:18 +0000
Message-ID: <483842.patch.3c439f727510@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/3c439f727510191ec28d825b2f5a0b43aba2460c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/vi/virtualgl/package.nix    | 46 ++++++++++++++
 pkgs/by-name/vi/virtualglLib/package.nix | 76 ++++++++++++++++++++++++
 pkgs/tools/X11/virtualgl/default.nix     | 45 --------------
 pkgs/tools/X11/virtualgl/lib.nix         | 76 ------------------------
 pkgs/top-level/all-packages.nix          |  9 ---
 5 files changed, 122 insertions(+), 130 deletions(-)
 create mode 100644 pkgs/by-name/vi/virtualgl/package.nix
 create mode 100644 pkgs/by-name/vi/virtualglLib/package.nix
 delete mode 100644 pkgs/tools/X11/virtualgl/default.nix
 delete mode 100644 pkgs/tools/X11/virtualgl/lib.nix

diff --git a/pkgs/by-name/vi/virtualgl/package.nix b/pkgs/by-name/vi/virtualgl/package.nix
new file mode 100644
index 000000000000..ee8ec969d70a
--- /dev/null
+++ b/pkgs/by-name/vi/virtualgl/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  virtualglLib,
+  pkgsi686Linux,
+  makeWrapper,
+  vulkan-loader,
+  addDriverRunpath,
+  usei686VirtualglLib ? stdenv.hostPlatform.system == "x86_64-linux",
+}:
+
+stdenv.mkDerivation {
+  pname = "virtualgl";
+  version = lib.getVersion virtualglLib;
+
+  paths = [ virtualglLib ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = ''
+    mkdir -p $out/bin
+    for i in ${virtualglLib}/bin/* ${virtualglLib}/bin/.vglrun*; do
+      ln -s "$i" $out/bin
+    done
+
+    wrapProgram $out/bin/vglrun \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          virtualglLib
+          (if usei686VirtualglLib then pkgsi686Linux.virtualglLib else null) # TODO use lib.optional(s) for this
+
+          addDriverRunpath.driverLink
+
+          # Needed for vulkaninfo to work
+          vulkan-loader
+        ]
+      }"
+  ''
+  + lib.optionalString usei686VirtualglLib ''
+    ln -sf ${pkgsi686Linux.virtualglLib}/bin/.vglrun.vars32 $out/bin
+  '';
+
+  meta = {
+    platforms = lib.platforms.linux;
+    inherit (virtualglLib.meta) license;
+  };
+}
diff --git a/pkgs/by-name/vi/virtualglLib/package.nix b/pkgs/by-name/vi/virtualglLib/package.nix
new file mode 100644
index 000000000000..3160ac60d939
--- /dev/null
+++ b/pkgs/by-name/vi/virtualglLib/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  libGL,
+  libGLU,
+  libXv,
+  libXtst,
+  libXi,
+  libjpeg_turbo,
+  fltk_1_3,
+  libxcb-keysyms,
+  opencl-headers,
+  opencl-clhpp,
+  ocl-icd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "virtualgl-lib";
+  version = "3.0.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/virtualgl/VirtualGL-${version}.tar.gz";
+    sha256 = "sha256-OIEbwAQ71yOuHIzM+iaK7QkUJrKg6sXpGuFQOUPjM2w=";
+  };
+
+  postPatch = ''
+    # the unit tests take significant hacks to build and can't run anyway due to the lack
+    # of a 3D X server in the build sandbox. so we just chop out their build instructions.
+    head -n $(grep -n 'UNIT TESTS' server/CMakeLists.txt | cut -d : -f 1) server/CMakeLists.txt > server/CMakeLists2.txt
+    mv server/CMakeLists2.txt server/CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    "-DVGL_SYSTEMFLTK=1"
+    "-DTJPEG_LIBRARY=${libjpeg_turbo.out}/lib/libturbojpeg.so"
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "4.0")
+  ];
+
+  makeFlags = [ "PREFIX=$(out)" ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libjpeg_turbo
+    libGL
+    libGLU
+    fltk_1_3
+    libXv
+    libXtst
+    libXi
+    libxcb-keysyms
+    opencl-headers
+    opencl-clhpp
+    ocl-icd
+  ];
+
+  fixupPhase = ''
+    substituteInPlace $out/bin/vglrun \
+      --replace "LD_PRELOAD=libvglfaker" "LD_PRELOAD=$out/lib/libvglfaker" \
+      --replace "LD_PRELOAD=libdlfaker" "LD_PRELOAD=$out/lib/libdlfaker" \
+      --replace "LD_PRELOAD=libgefaker" "LD_PRELOAD=$out/lib/libgefaker"
+  '';
+
+  meta = {
+    homepage = "https://www.virtualgl.org/";
+    description = "X11 GL rendering in a remote computer with full 3D hw acceleration";
+    license = with lib.licenses; [
+      lgpl2Plus
+      wxWindowsException31
+    ];
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/X11/virtualgl/default.nix b/pkgs/tools/X11/virtualgl/default.nix
deleted file mode 100644
index 15de52551f3e..000000000000
--- a/pkgs/tools/X11/virtualgl/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  stdenv,
-  lib,
-  virtualglLib,
-  virtualglLib_i686 ? null,
-  makeWrapper,
-  vulkan-loader,
-  addDriverRunpath,
-}:
-
-stdenv.mkDerivation {
-  pname = "virtualgl";
-  version = lib.getVersion virtualglLib;
-
-  paths = [ virtualglLib ];
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand = ''
-    mkdir -p $out/bin
-    for i in ${virtualglLib}/bin/* ${virtualglLib}/bin/.vglrun*; do
-      ln -s "$i" $out/bin
-    done
-
-    wrapProgram $out/bin/vglrun \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          virtualglLib
-          virtualglLib_i686
-
-          addDriverRunpath.driverLink
-
-          # Needed for vulkaninfo to work
-          vulkan-loader
-        ]
-      }"
-  ''
-  + lib.optionalString (virtualglLib_i686 != null) ''
-    ln -sf ${virtualglLib_i686}/bin/.vglrun.vars32 $out/bin
-  '';
-
-  meta = {
-    platforms = lib.platforms.linux;
-    inherit (virtualglLib.meta) license;
-  };
-}
diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
deleted file mode 100644
index bd4d5e9edf72..000000000000
--- a/pkgs/tools/X11/virtualgl/lib.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  libGL,
-  libGLU,
-  libXv,
-  libXtst,
-  libXi,
-  libjpeg_turbo,
-  fltk,
-  libxcb-keysyms,
-  opencl-headers,
-  opencl-clhpp,
-  ocl-icd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "virtualgl-lib";
-  version = "3.0.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/virtualgl/VirtualGL-${version}.tar.gz";
-    sha256 = "sha256-OIEbwAQ71yOuHIzM+iaK7QkUJrKg6sXpGuFQOUPjM2w=";
-  };
-
-  postPatch = ''
-    # the unit tests take significant hacks to build and can't run anyway due to the lack
-    # of a 3D X server in the build sandbox. so we just chop out their build instructions.
-    head -n $(grep -n 'UNIT TESTS' server/CMakeLists.txt | cut -d : -f 1) server/CMakeLists.txt > server/CMakeLists2.txt
-    mv server/CMakeLists2.txt server/CMakeLists.txt
-  '';
-
-  cmakeFlags = [
-    "-DVGL_SYSTEMFLTK=1"
-    "-DTJPEG_LIBRARY=${libjpeg_turbo.out}/lib/libturbojpeg.so"
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "4.0")
-  ];
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    libjpeg_turbo
-    libGL
-    libGLU
-    fltk
-    libXv
-    libXtst
-    libXi
-    libxcb-keysyms
-    opencl-headers
-    opencl-clhpp
-    ocl-icd
-  ];
-
-  fixupPhase = ''
-    substituteInPlace $out/bin/vglrun \
-      --replace "LD_PRELOAD=libvglfaker" "LD_PRELOAD=$out/lib/libvglfaker" \
-      --replace "LD_PRELOAD=libdlfaker" "LD_PRELOAD=$out/lib/libdlfaker" \
-      --replace "LD_PRELOAD=libgefaker" "LD_PRELOAD=$out/lib/libgefaker"
-  '';
-
-  meta = {
-    homepage = "https://www.virtualgl.org/";
-    description = "X11 GL rendering in a remote computer with full 3D hw acceleration";
-    license = with lib.licenses; [
-      lgpl2Plus
-      wxWindowsException31
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c7f500e18cf..65e66133af50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11546,15 +11546,6 @@ with pkgs;
     }
   );
 
-  virtualglLib = callPackage ../tools/X11/virtualgl/lib.nix {
-    fltk = fltk_1_3;
-  };
-
-  virtualgl = callPackage ../tools/X11/virtualgl {
-    virtualglLib_i686 =
-      if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.virtualglLib else null;
-  };
-
   vlc-bin-universal = vlc-bin.override { variant = "universal"; };
 
   libvlc = vlc.override {
