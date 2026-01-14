From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/37] luminanceHDR: drop
Date: Wed, 14 Jan 2026 23:21:45 +0000
Message-ID: <480196.patch.a73cea5776df@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/a73cea5776df92f536a56ad206d99939d1584b54
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/luminance-hdr/default.nix        | 90 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 1 insertion(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/graphics/luminance-hdr/default.nix

diff --git a/pkgs/applications/graphics/luminance-hdr/default.nix b/pkgs/applications/graphics/luminance-hdr/default.nix
deleted file mode 100644
index 26c974ed4ad5..000000000000
--- a/pkgs/applications/graphics/luminance-hdr/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  fetchpatch,
-  pkg-config,
-  boost,
-  exiv2,
-  fftwFloat,
-  gsl,
-  ilmbase,
-  lcms2,
-  libraw,
-  libtiff,
-  openexr,
-  libsForQt5,
-  eigen,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "luminance-hdr";
-  version = "2.6.1.1";
-
-  src = fetchFromGitHub {
-    owner = "LuminanceHDR";
-    repo = "LuminanceHDR";
-    rev = "v.${finalAttrs.version}";
-    sha256 = "sha256-PWqtYGx8drfMVp7D7MzN1sIUTQ+Xz5yyeHN87p2r6PY=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "exiv2-0.28.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/luminancehdr/-/raw/2e4a7321c7d20a52da104f4aa4dc76ac7224d94b/exiv2-0.28.patch";
-      hash = "sha256-Hj+lqAd5VuTjmip8Po7YiGOWWDxnu4IMXOiEFBukXpk=";
-    })
-    (fetchpatch {
-      name = "luminance-hdr-Fix-building-with-Boost-1.85.0.patch";
-      url = "https://github.com/LuminanceHDR/LuminanceHDR/commit/33b364f76b0edca4352cf701c1557d0c0e796c4f.patch";
-      hash = "sha256-jzyfKFmmzo6WUOUn33gr1g4MbSVpRfKLUIi49PSF5cg=";
-    })
-    # Fix lots of errors of form:
-    #     include/boost/math/tools/type_traits.hpp:208:12: error: 'is_final' has not been declared in 'std'
-    (fetchpatch {
-      name = "luminancehdr-fix-boost-1.87.0-compilation.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/luminancehdr/-/raw/d5fdbad3c11b6d414d842a7751e858f51292f544/luminancehdr-fix-boost-1.87.0-compilation.patch";
-      hash = "sha256-bKJhENnOWNwKUUSrSUF9fS1Por1A7exYAeiuCa2fRJY=";
-    })
-    # Fix error:
-    #     /build/source/src/Libpfs/manip/gamma_levels.cpp:136:25: error: call of overloaded 'clamp(float, float, float)' is ambiguous
-    (fetchpatch {
-      name = "luminancehdr-clamp.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/luminancehdr/-/raw/d5fdbad3c11b6d414d842a7751e858f51292f544/clamp.patch";
-      hash = "sha256-iAcZV1lFREPzjA9J3feSdhyTougvQA11I0IQRRYOmxY=";
-    })
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${ilmbase.dev}/include/OpenEXR";
-
-  buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtdeclarative
-    libsForQt5.qttools
-    libsForQt5.qtwebengine
-    eigen
-    boost
-    exiv2
-    fftwFloat
-    gsl
-    ilmbase
-    lcms2
-    libraw
-    libtiff
-    openexr
-  ];
-
-  nativeBuildInputs = [
-    libsForQt5.wrapQtAppsHook
-    cmake
-    pkg-config
-  ];
-
-  meta = {
-    homepage = "https://qtpfsgui.sourceforge.net/";
-    description = "Complete open source solution for HDR photography";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a3920ad4effa..556712e68f2e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1288,6 +1288,7 @@ mapAliases {
   lowPrio = warnAlias "'lowPrio' has been removed from pkgs, use `lib.lowPrio` instead" lib.lowPrio; # Added 2025-10-30
   LPCNet = throw "'LPCNet' has been renamed to/replaced by 'lpcnet'"; # Converted to throw 2025-10-27
   luci-go = throw "luci-go has been removed since it was unused and failing to build for 5 months"; # Added 2025-08-27
+  luminanceHDR = throw "'luminanceHDR' has been removed as it depended on EOL qt5 webengine and was unmaintained"; # Added 2026-04-17
   lunarvim = throw "'lunarvim' has been removed since it was abandoned upstream and relied on an older version of 'neovim' to work properly"; # Added 2026-02-05
   lxd = throw "
     LXD has been removed from NixOS due to lack of Nixpkgs maintenance.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9b4e0066152..48c8e136c830 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9834,10 +9834,6 @@ with pkgs;
     withFonts = true;
   };
 
-  luminanceHDR = callPackage ../applications/graphics/luminance-hdr {
-    openexr = openexr_2;
-  };
-
   luddite = with python3Packages; toPythonApplication luddite;
 
   lyx = libsForQt5.callPackage ../applications/misc/lyx { };
