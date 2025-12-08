From: "Christoph Hrdinka" <c.git@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hugin: move to by-name/
Date: Mon, 08 Dec 2025 19:44:54 +0000
Message-ID: <469077.patch.425ffa2cdc19@nixpkgs.nixlore.dev>
In-Reply-To: <469077@nixpkgs.nixlore.dev>
References: <469077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469077/commits/425ffa2cdc191c7e83c9632a04a2369173d224dd
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/hugin/default.nix | 107 -------------------
 pkgs/by-name/hu/hugin/package.nix            | 107 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 +-
 3 files changed, 108 insertions(+), 108 deletions(-)
 delete mode 100644 pkgs/applications/graphics/hugin/default.nix
 create mode 100644 pkgs/by-name/hu/hugin/package.nix

diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
deleted file mode 100644
index 1e9f0c735191..000000000000
--- a/pkgs/applications/graphics/hugin/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchurl,
-  gnumake,
-  makeWrapper,
-  pkg-config,
-  boost,
-  cairo,
-  enblend-enfuse,
-  exiv2,
-  fftw,
-  flann,
-  gettext,
-  glew,
-  lcms2,
-  lensfun,
-  libjpeg,
-  libpng,
-  libtiff,
-  libX11,
-  libXi,
-  libXmu,
-  libGLU,
-  libGL,
-  openexr,
-  panotools,
-  perlPackages,
-  sqlite,
-  vigra,
-  wrapGAppsHook3,
-  wxGTK,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "hugin";
-  version = "2025.0.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/hugin/hugin-${version}.tar.bz2";
-    hash = "sha256-DeJ6XVQy421OXTisJde8r8e33VQqqwMWQKYe1mdnB2w";
-  };
-
-  buildInputs = [
-    boost
-    cairo
-    exiv2
-    fftw
-    flann
-    gettext
-    glew
-    lcms2
-    lensfun
-    libjpeg
-    libpng
-    libtiff
-    libX11
-    libXi
-    libXmu
-    libGLU
-    libGL
-    openexr
-    panotools
-    sqlite
-    vigra
-    wxGTK
-    zlib
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    makeWrapper
-    pkg-config
-    wrapGAppsHook3
-    wxGTK
-  ];
-
-  strictDeps = true;
-
-  # disable installation of the python scripting interface
-  cmakeFlags = [ "-DBUILD_HSI:BOOl=OFF" ];
-
-  # hugin libs are added to NEEDED but not to RUNPATH
-  postFixup = ''
-    for p in $out/bin/..*; do
-      patchelf "$p" --add-rpath $out/lib/hugin
-    done
-  '';
-
-  postInstall = ''
-    for p in $out/bin/*; do
-      wrapProgram "$p" \
-        --suffix PATH : ${enblend-enfuse}/bin \
-        --suffix PATH : ${gnumake}/bin \
-        --suffix PATH : ${perlPackages.ImageExifTool}/bin
-    done
-  '';
-
-  meta = {
-    homepage = "https://hugin.sourceforge.io/";
-    description = "Toolkit for stitching photographs and assembling panoramas, together with an easy to use graphical front end";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
new file mode 100644
index 000000000000..1e9f0c735191
--- /dev/null
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchurl,
+  gnumake,
+  makeWrapper,
+  pkg-config,
+  boost,
+  cairo,
+  enblend-enfuse,
+  exiv2,
+  fftw,
+  flann,
+  gettext,
+  glew,
+  lcms2,
+  lensfun,
+  libjpeg,
+  libpng,
+  libtiff,
+  libX11,
+  libXi,
+  libXmu,
+  libGLU,
+  libGL,
+  openexr,
+  panotools,
+  perlPackages,
+  sqlite,
+  vigra,
+  wrapGAppsHook3,
+  wxGTK,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hugin";
+  version = "2025.0.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/hugin/hugin-${version}.tar.bz2";
+    hash = "sha256-DeJ6XVQy421OXTisJde8r8e33VQqqwMWQKYe1mdnB2w";
+  };
+
+  buildInputs = [
+    boost
+    cairo
+    exiv2
+    fftw
+    flann
+    gettext
+    glew
+    lcms2
+    lensfun
+    libjpeg
+    libpng
+    libtiff
+    libX11
+    libXi
+    libXmu
+    libGLU
+    libGL
+    openexr
+    panotools
+    sqlite
+    vigra
+    wxGTK
+    zlib
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+    pkg-config
+    wrapGAppsHook3
+    wxGTK
+  ];
+
+  strictDeps = true;
+
+  # disable installation of the python scripting interface
+  cmakeFlags = [ "-DBUILD_HSI:BOOl=OFF" ];
+
+  # hugin libs are added to NEEDED but not to RUNPATH
+  postFixup = ''
+    for p in $out/bin/..*; do
+      patchelf "$p" --add-rpath $out/lib/hugin
+    done
+  '';
+
+  postInstall = ''
+    for p in $out/bin/*; do
+      wrapProgram "$p" \
+        --suffix PATH : ${enblend-enfuse}/bin \
+        --suffix PATH : ${gnumake}/bin \
+        --suffix PATH : ${perlPackages.ImageExifTool}/bin
+    done
+  '';
+
+  meta = {
+    homepage = "https://hugin.sourceforge.io/";
+    description = "Toolkit for stitching photographs and assembling panoramas, together with an easy to use graphical front end";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a2f0994dbad..5d751f8a13b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10948,7 +10948,7 @@ with pkgs;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
-  hugin = callPackage ../applications/graphics/hugin {
+  hugin = callPackage ../by-name/hu/hugin/package.nix {
     wxGTK = wxGTK32;
   };
 
