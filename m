From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] imagemagick: move to pkgs/by-name
Date: Thu, 29 Jan 2026 21:29:06 +0000
Message-ID: <485143.patch.1ecb887191df@nixpkgs.nixlore.dev>
In-Reply-To: <485143@nixpkgs.nixlore.dev>
References: <485143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485143/commits/1ecb887191df010cdca7e89a1d6ed79cae2dfd88
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/ImageMagick/default.nix          | 220 ------------------
 pkgs/by-name/im/imagemagick/package.nix       | 220 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 3 files changed, 220 insertions(+), 225 deletions(-)
 delete mode 100644 pkgs/applications/graphics/ImageMagick/default.nix
 create mode 100644 pkgs/by-name/im/imagemagick/package.nix

diff --git a/pkgs/applications/graphics/ImageMagick/default.nix b/pkgs/applications/graphics/ImageMagick/default.nix
deleted file mode 100644
index 0f4fef3d4a76..000000000000
--- a/pkgs/applications/graphics/ImageMagick/default.nix
+++ /dev/null
@@ -1,220 +0,0 @@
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
-  versionCheckHook,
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
-  version = "7.1.2-13";
-
-  src = fetchFromGitHub {
-    owner = "ImageMagick";
-    repo = "ImageMagick";
-    tag = finalAttrs.version;
-    hash = "sha256-meADRjoV1c48laD35TuWAwuE95L90agROuuKBd++Kn8=";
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
-  doInstallCheck = true;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  passthru.tests = {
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
index 000000000000..0f4fef3d4a76
--- /dev/null
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -0,0 +1,220 @@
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
+  versionCheckHook,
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
+  version = "7.1.2-13";
+
+  src = fetchFromGitHub {
+    owner = "ImageMagick";
+    repo = "ImageMagick";
+    tag = finalAttrs.version;
+    hash = "sha256-meADRjoV1c48laD35TuWAwuE95L90agROuuKBd++Kn8=";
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
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.tests = {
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
index f4d0a2ac1d11..08f97e22c9bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10601,11 +10601,6 @@ with pkgs;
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
