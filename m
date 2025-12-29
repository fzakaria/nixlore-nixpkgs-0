From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] imagemagick: move to pkgs/by-name
Date: Mon, 29 Dec 2025 18:34:03 +0000
Message-ID: <475117.patch.43e8c17fe96d@nixpkgs.nixlore.dev>
In-Reply-To: <475117@nixpkgs.nixlore.dev>
References: <475117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475117/commits/43e8c17fe96dfcdadd0c036222038ae56774d1f4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/ImageMagick/default.nix          | 214 ------------------
 pkgs/by-name/im/imagemagick/package.nix       | 214 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 214 insertions(+), 219 deletions(-)
 delete mode 100644 pkgs/applications/graphics/ImageMagick/default.nix
 create mode 100644 pkgs/by-name/im/imagemagick/package.nix

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
deleted file mode 100644
index 8a33b6e6099c..000000000000
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ /dev/null
@@ -1,214 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  libtool,
-  bzip2Support ? true,
-  bzip2,
-  zlibSupport ? true,
-  zlib,
-  libX11Support ? !stdenv.hostPlatform.isMinGW,
-  libX11,
-  libXtSupport ? !stdenv.hostPlatform.isMinGW,
-  libXt,
-  fontconfigSupport ? true,
-  fontconfig,
-  freetypeSupport ? true,
-  freetype,
-  ghostscriptSupport ? false,
-  ghostscript,
-  libjpegSupport ? true,
-  libjpeg,
-  djvulibreSupport ? true,
-  djvulibre,
-  lcms2Support ? true,
-  lcms2,
-  openexrSupport ? !stdenv.hostPlatform.isMinGW,
-  openexr,
-  libjxlSupport ? true,
-  libjxl,
-  libpngSupport ? true,
-  libpng,
-  liblqr1Support ? true,
-  liblqr1,
-  libraqmSupport ? true,
-  libraqm,
-  librawSupport ? true,
-  libraw,
-  librsvgSupport ? !stdenv.hostPlatform.isMinGW,
-  librsvg,
-  pango,
-  libtiffSupport ? true,
-  libtiff,
-  libxml2Support ? true,
-  libxml2,
-  openjpegSupport ? !stdenv.hostPlatform.isMinGW,
-  openjpeg,
-  libwebpSupport ? !stdenv.hostPlatform.isMinGW,
-  libwebp,
-  libheifSupport ? true,
-  libheif,
-  fftwSupport ? true,
-  fftw,
-  potrace,
-  coreutils,
-  curl,
-  testers,
-  nixos-icons,
-  perlPackages,
-  python3,
-}:
-
-assert libXtSupport -> libX11Support;
-assert libraqmSupport -> freetypeSupport;
-
-let
-  arch =
-    if stdenv.hostPlatform.system == "i686-linux" then
-      "i686"
-    else if
-      stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "x86_64-darwin"
-    then
-      "x86-64"
-    else if stdenv.hostPlatform.system == "armv7l-linux" then
-      "armv7l"
-    else if
-      stdenv.hostPlatform.system == "aarch64-linux" || stdenv.hostPlatform.system == "aarch64-darwin"
-    then
-      "aarch64"
-    else if stdenv.hostPlatform.system == "powerpc64le-linux" then
-      "ppc64le"
-    else
-      null;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "imagemagick";
-  version = "7.1.2-8";
-
-  src = fetchFromGitHub {
-    owner = "ImageMagick";
-    repo = "ImageMagick";
-    tag = finalAttrs.version;
-    hash = "sha256-2jSQ59Wi6/1dbS/AgM1DfW6WlwoYuJlnTLoM8Mc6Ji8=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ]; # bin/ isn't really big
-  outputMan = "out"; # it's tiny
-
-  enableParallelBuilding = true;
-
-  configureFlags = [
-    # specify delegates explicitly otherwise `convert` will invoke the build
-    # coreutils for filetypes it doesn't natively support.
-    "MVDelegate=${lib.getExe' coreutils "mv"}"
-    "RMDelegate=${lib.getExe' coreutils "rm"}"
-    "--with-frozenpaths"
-    (lib.withFeatureAs (arch != null) "gcc-arch" arch)
-    (lib.withFeature librsvgSupport "rsvg")
-    (lib.withFeature librsvgSupport "pango")
-    (lib.withFeature liblqr1Support "lqr")
-    (lib.withFeature libjxlSupport "jxl")
-    (lib.withFeatureAs ghostscriptSupport "gs-font-dir" "${ghostscript.fonts}/share/fonts")
-    (lib.withFeature ghostscriptSupport "gslib")
-    (lib.withFeature fftwSupport "fftw")
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isMinGW [
-    # due to libxml2 being without DLLs ATM
-    "--enable-static"
-    "--disable-shared"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    libtool
-  ];
-
-  buildInputs = [
-    potrace
-  ]
-  ++ lib.optional zlibSupport zlib
-  ++ lib.optional fontconfigSupport fontconfig
-  ++ lib.optional ghostscriptSupport ghostscript
-  ++ lib.optional liblqr1Support liblqr1
-  ++ lib.optional libpngSupport libpng
-  ++ lib.optional libraqmSupport libraqm
-  ++ lib.optional librawSupport libraw
-  ++ lib.optional libtiffSupport libtiff
-  ++ lib.optional libxml2Support libxml2
-  ++ lib.optional libheifSupport libheif
-  ++ lib.optional djvulibreSupport djvulibre
-  ++ lib.optional libjxlSupport libjxl
-  ++ lib.optional openexrSupport openexr
-  ++ lib.optionals librsvgSupport [
-    librsvg
-    pango
-  ]
-  ++ lib.optional openjpegSupport openjpeg;
-
-  propagatedBuildInputs = [
-    curl
-  ]
-  ++ lib.optional bzip2Support bzip2
-  ++ lib.optional freetypeSupport freetype
-  ++ lib.optional libjpegSupport libjpeg
-  ++ lib.optional lcms2Support lcms2
-  ++ lib.optional libX11Support libX11
-  ++ lib.optional libXtSupport libXt
-  ++ lib.optional libwebpSupport libwebp
-  ++ lib.optional fftwSupport fftw;
-
-  postInstall = ''
-    (cd "$dev/include" && ln -s ImageMagick* ImageMagick)
-    # Q16HDRI = 16 bit quantum depth with HDRI support, and is the default ImageMagick configuration
-    # If the default is changed, or the derivation is modified to use a different configuration
-    # this will need to be changed below.
-    moveToOutput "bin/*-config" "$dev"
-    moveToOutput "lib/ImageMagick-*/config-Q16HDRI" "$dev" # includes configure params
-    configDestination=($out/share/ImageMagick-*)
-    grep -v '/nix/store' $dev/lib/ImageMagick-*/config-Q16HDRI/configure.xml > $configDestination/configure.xml
-    for file in "$dev"/bin/*-config; do
-      substituteInPlace "$file" --replace pkg-config \
-        "PKG_CONFIG_PATH='$dev/lib/pkgconfig' '$(command -v $PKG_CONFIG)'"
-    done
-  ''
-  + lib.optionalString ghostscriptSupport ''
-    for la in $out/lib/*.la; do
-      sed 's|-lgs|-L${lib.getLib ghostscript}/lib -lgs|' -i $la
-    done
-  '';
-
-  passthru.tests = {
-    version = testers.testVersion { package = finalAttrs.finalPackage; };
-    inherit nixos-icons;
-    inherit (perlPackages) ImageMagick;
-    inherit (python3.pkgs) img2pdf willow;
-    pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-      version = lib.head (lib.splitString "-" finalAttrs.version);
-    };
-  };
-
-  meta = {
-    homepage = "http://www.imagemagick.org/";
-    changelog = "https://github.com/ImageMagick/Website/blob/main/ChangeLog.md";
-    description = "Software suite to create, edit, compose, or convert bitmap images";
-    pkgConfigModules = [
-      "ImageMagick"
-      "MagickWand"
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      dotlambda
-      rhendric
-      faukah
-    ];
-    license = lib.licenses.asl20;
-    mainProgram = "magick";
-  };
-})
diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
new file mode 100644
index 000000000000..8a33b6e6099c
--- /dev/null
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -0,0 +1,214 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  libtool,
+  bzip2Support ? true,
+  bzip2,
+  zlibSupport ? true,
+  zlib,
+  libX11Support ? !stdenv.hostPlatform.isMinGW,
+  libX11,
+  libXtSupport ? !stdenv.hostPlatform.isMinGW,
+  libXt,
+  fontconfigSupport ? true,
+  fontconfig,
+  freetypeSupport ? true,
+  freetype,
+  ghostscriptSupport ? false,
+  ghostscript,
+  libjpegSupport ? true,
+  libjpeg,
+  djvulibreSupport ? true,
+  djvulibre,
+  lcms2Support ? true,
+  lcms2,
+  openexrSupport ? !stdenv.hostPlatform.isMinGW,
+  openexr,
+  libjxlSupport ? true,
+  libjxl,
+  libpngSupport ? true,
+  libpng,
+  liblqr1Support ? true,
+  liblqr1,
+  libraqmSupport ? true,
+  libraqm,
+  librawSupport ? true,
+  libraw,
+  librsvgSupport ? !stdenv.hostPlatform.isMinGW,
+  librsvg,
+  pango,
+  libtiffSupport ? true,
+  libtiff,
+  libxml2Support ? true,
+  libxml2,
+  openjpegSupport ? !stdenv.hostPlatform.isMinGW,
+  openjpeg,
+  libwebpSupport ? !stdenv.hostPlatform.isMinGW,
+  libwebp,
+  libheifSupport ? true,
+  libheif,
+  fftwSupport ? true,
+  fftw,
+  potrace,
+  coreutils,
+  curl,
+  testers,
+  nixos-icons,
+  perlPackages,
+  python3,
+}:
+
+assert libXtSupport -> libX11Support;
+assert libraqmSupport -> freetypeSupport;
+
+let
+  arch =
+    if stdenv.hostPlatform.system == "i686-linux" then
+      "i686"
+    else if
+      stdenv.hostPlatform.system == "x86_64-linux" || stdenv.hostPlatform.system == "x86_64-darwin"
+    then
+      "x86-64"
+    else if stdenv.hostPlatform.system == "armv7l-linux" then
+      "armv7l"
+    else if
+      stdenv.hostPlatform.system == "aarch64-linux" || stdenv.hostPlatform.system == "aarch64-darwin"
+    then
+      "aarch64"
+    else if stdenv.hostPlatform.system == "powerpc64le-linux" then
+      "ppc64le"
+    else
+      null;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "imagemagick";
+  version = "7.1.2-8";
+
+  src = fetchFromGitHub {
+    owner = "ImageMagick";
+    repo = "ImageMagick";
+    tag = finalAttrs.version;
+    hash = "sha256-2jSQ59Wi6/1dbS/AgM1DfW6WlwoYuJlnTLoM8Mc6Ji8=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ]; # bin/ isn't really big
+  outputMan = "out"; # it's tiny
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    # specify delegates explicitly otherwise `convert` will invoke the build
+    # coreutils for filetypes it doesn't natively support.
+    "MVDelegate=${lib.getExe' coreutils "mv"}"
+    "RMDelegate=${lib.getExe' coreutils "rm"}"
+    "--with-frozenpaths"
+    (lib.withFeatureAs (arch != null) "gcc-arch" arch)
+    (lib.withFeature librsvgSupport "rsvg")
+    (lib.withFeature librsvgSupport "pango")
+    (lib.withFeature liblqr1Support "lqr")
+    (lib.withFeature libjxlSupport "jxl")
+    (lib.withFeatureAs ghostscriptSupport "gs-font-dir" "${ghostscript.fonts}/share/fonts")
+    (lib.withFeature ghostscriptSupport "gslib")
+    (lib.withFeature fftwSupport "fftw")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # due to libxml2 being without DLLs ATM
+    "--enable-static"
+    "--disable-shared"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    libtool
+  ];
+
+  buildInputs = [
+    potrace
+  ]
+  ++ lib.optional zlibSupport zlib
+  ++ lib.optional fontconfigSupport fontconfig
+  ++ lib.optional ghostscriptSupport ghostscript
+  ++ lib.optional liblqr1Support liblqr1
+  ++ lib.optional libpngSupport libpng
+  ++ lib.optional libraqmSupport libraqm
+  ++ lib.optional librawSupport libraw
+  ++ lib.optional libtiffSupport libtiff
+  ++ lib.optional libxml2Support libxml2
+  ++ lib.optional libheifSupport libheif
+  ++ lib.optional djvulibreSupport djvulibre
+  ++ lib.optional libjxlSupport libjxl
+  ++ lib.optional openexrSupport openexr
+  ++ lib.optionals librsvgSupport [
+    librsvg
+    pango
+  ]
+  ++ lib.optional openjpegSupport openjpeg;
+
+  propagatedBuildInputs = [
+    curl
+  ]
+  ++ lib.optional bzip2Support bzip2
+  ++ lib.optional freetypeSupport freetype
+  ++ lib.optional libjpegSupport libjpeg
+  ++ lib.optional lcms2Support lcms2
+  ++ lib.optional libX11Support libX11
+  ++ lib.optional libXtSupport libXt
+  ++ lib.optional libwebpSupport libwebp
+  ++ lib.optional fftwSupport fftw;
+
+  postInstall = ''
+    (cd "$dev/include" && ln -s ImageMagick* ImageMagick)
+    # Q16HDRI = 16 bit quantum depth with HDRI support, and is the default ImageMagick configuration
+    # If the default is changed, or the derivation is modified to use a different configuration
+    # this will need to be changed below.
+    moveToOutput "bin/*-config" "$dev"
+    moveToOutput "lib/ImageMagick-*/config-Q16HDRI" "$dev" # includes configure params
+    configDestination=($out/share/ImageMagick-*)
+    grep -v '/nix/store' $dev/lib/ImageMagick-*/config-Q16HDRI/configure.xml > $configDestination/configure.xml
+    for file in "$dev"/bin/*-config; do
+      substituteInPlace "$file" --replace pkg-config \
+        "PKG_CONFIG_PATH='$dev/lib/pkgconfig' '$(command -v $PKG_CONFIG)'"
+    done
+  ''
+  + lib.optionalString ghostscriptSupport ''
+    for la in $out/lib/*.la; do
+      sed 's|-lgs|-L${lib.getLib ghostscript}/lib -lgs|' -i $la
+    done
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion { package = finalAttrs.finalPackage; };
+    inherit nixos-icons;
+    inherit (perlPackages) ImageMagick;
+    inherit (python3.pkgs) img2pdf willow;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      version = lib.head (lib.splitString "-" finalAttrs.version);
+    };
+  };
+
+  meta = {
+    homepage = "http://www.imagemagick.org/";
+    changelog = "https://github.com/ImageMagick/Website/blob/main/ChangeLog.md";
+    description = "Software suite to create, edit, compose, or convert bitmap images";
+    pkgConfigModules = [
+      "ImageMagick"
+      "MagickWand"
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      dotlambda
+      rhendric
+      faukah
+    ];
+    license = lib.licenses.asl20;
+    mainProgram = "magick";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd22bb11aa8d..2160f54e4387 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11087,11 +11087,6 @@ with pkgs;
     }
   );
 
-  imagemagick = lowPrio (
-    callPackage ../applications/graphics/ImageMagick {
-    }
-  );
-
   imagemagickBig = lowPrio (
     imagemagick.override {
       ghostscriptSupport = true;
