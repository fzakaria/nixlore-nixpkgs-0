From: "Patrick" <patrick@failmail.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k2pdfopt: drop
Date: Wed, 24 Sep 2025 15:55:50 +0000
Message-ID: <445826.patch.e9ddb8ca47c1@nixpkgs.nixlore.dev>
In-Reply-To: <445826@nixpkgs.nixlore.dev>
References: <445826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445826/commits/e9ddb8ca47c1f01011579f4d609001d7657de701
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |   2 +
 .../k2/k2pdfopt/0001-Fix-CMakeLists.patch     |  37 ---
 pkgs/by-name/k2/k2pdfopt/package.nix          | 288 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 4 files changed, 3 insertions(+), 325 deletions(-)
 delete mode 100644 pkgs/by-name/k2/k2pdfopt/0001-Fix-CMakeLists.patch
 delete mode 100644 pkgs/by-name/k2/k2pdfopt/package.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 2ae1b246f392..fa9abf062aa1 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -57,6 +57,8 @@
 
 - Derivations setting both `separateDebugInfo` and one of `allowedReferences`, `allowedRequisites`, `disallowedReferences` or `disallowedRequisites` must now set `__structuredAttrs` to `true`. The effect of reference whitelisting or blacklisting will be disabled on the `debug` output created by `separateDebugInfo`.
 
+- `k2pdfopt` has been removed, as it's broken.
+
 - `victoriametrics` no longer contains VictoriaLogs components. These have been separated into the new package `victorialogs`.
 
 - `mx-puppet-discord` was removed from Nixpkgs along with its NixOS module as it was unmaintained and was the only user of sha1 hashes in tree.
diff --git a/pkgs/by-name/k2/k2pdfopt/0001-Fix-CMakeLists.patch b/pkgs/by-name/k2/k2pdfopt/0001-Fix-CMakeLists.patch
deleted file mode 100644
index e1ccea1458a3..000000000000
--- a/pkgs/by-name/k2/k2pdfopt/0001-Fix-CMakeLists.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 365b835..4341de9 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -57,6 +57,7 @@ endif(JPEG_FOUND)
- include(FindJasper)
- if(JASPER_FOUND)
-   set(HAVE_JASPER_LIB 1)
-+  set(K2PDFOPT_LIB ${K2PDFOPT_LIB} ${JASPER_LIBRARY})
- endif(JASPER_FOUND)
- 
- # paths from willuslib/wgs.c
-@@ -71,9 +72,12 @@ else()
-   message(STATUS "Could NOT find ghostscript executable")
- endif(GHOSTSCRIPT_EXECUTABLE)
- 
--# willus.h
--# HAVE_GSL_LIB
--
-+pkg_check_modules(GSL gsl)
-+if(GSL_FOUND)
-+  set(HAVE_GSL_LIB 1)
-+  include_directories(SYSTEM ${GSL_INCLUDEDIR})
-+  set(K2PDFOPT_LIB ${K2PDFOPT_LIB} ${GSL_LDFLAGS})
-+endif(GSL_FOUND)
- 
- # libfreetype6 (>= 2.3.9), libjbig2dec0, libjpeg8 (>= 8c), libx11-6, libxext6, zlib1g (>= 1:1.2.0)
- # MUPDF_STATIC_LDFLAGS misses mupdf-js-none, and doubles libs ...
-@@ -85,7 +89,7 @@ if(MUPDF_FOUND)
-   include_directories(SYSTEM ${MUPDF_INCLUDEDIR})
-   message(STATUS "mupdf libraries: ${MUPDF_LDFLAGS}")
-   set(K2PDFOPT_LIB ${K2PDFOPT_LIB} ${MUPDF_LDFLAGS} 
--    -lmupdf-js-none -lopenjpeg -ljbig2dec -ljpeg -lfreetype -llcms -lgumbo
-+
-   )
- endif(MUPDF_FOUND)
- 
diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
deleted file mode 100644
index 110cc469c0a9..000000000000
--- a/pkgs/by-name/k2/k2pdfopt/package.nix
+++ /dev/null
@@ -1,288 +0,0 @@
-{
-  lib,
-  stdenv,
-  runCommand,
-  fetchzip,
-  fetchurl,
-  fetchpatch,
-  fetchFromGitHub,
-  cmake,
-  jbig2dec,
-  libjpeg_turbo,
-  libpng,
-  makeWrapper,
-  pkg-config,
-  zlib,
-  enableGSL ? true,
-  gsl,
-  enableGhostScript ? true,
-  ghostscript,
-  enableMuPDF ? true,
-  mupdf,
-  enableDJVU ? true,
-  djvulibre,
-  enableGOCR ? false, # Disabled by default due to crashes
-  gocr,
-  # Tesseract support is currently broken
-  # See: https://github.com/NixOS/nixpkgs/issues/368349
-  enableTesseract ? false,
-  tesseract5,
-  enableLeptonica ? true,
-  leptonica,
-  opencl-headers,
-  fetchDebianPatch,
-}:
-
-# k2pdfopt is a pain to package. It requires modified versions of mupdf,
-# leptonica, and tesseract.  Instead of shipping patches for these upstream
-# packages, k2pdfopt includes just the modified source files for these
-# packages.  The individual files from the {mupdf,leptonica,tesseract}_mod/
-# directories are intended to replace the corresponding source files in the
-# upstream packages, for a particular version of that upstream package.
-#
-# There are a few ways we could approach packaging these modified versions of
-# mupdf, leptonica, and mupdf:
-# 1) Override the upstream source with a new derivation that involves copying
-# the modified source files from k2pdfopt and replacing the corresponding
-# source files in the upstream packages. Since the files are intended for a
-# particular version of the upstream package, this would not allow us to easily
-# use updates to those packages in nixpkgs.
-# 2) Manually produce patches which can be applied against the upstream
-# project, and have the same effect as replacing those files.  This is what I
-# believe k2pdfopt should do this for us anyway.  The benefit of creating and
-# applying patches in this way is that minor updates (esp. security fixes) to
-# upstream packages might still allow these patches to apply successfully.
-# 3) Automatically produce these patches inside a nix derivation. This is the
-# approach taken here, using the "mkPatch" provided below.  This has the
-# benefit of easier review and should hopefully be simpler to update in the
-# future.
-
-let
-  # Create a patch against src based on changes applied in patchCommands
-  mkPatch =
-    {
-      name,
-      src,
-      patchCommands,
-    }:
-    runCommand "${name}-k2pdfopt.patch" { inherit src; } ''
-      unpackPhase
-
-      orig=$sourceRoot
-      new=$sourceRoot-modded
-      cp -r $orig/. $new/
-
-      pushd $new >/dev/null
-      ${patchCommands}
-      popd >/dev/null
-
-      diff -Naur $orig $new > $out || true
-    '';
-
-  pname = "k2pdfopt";
-  version = "2.55";
-  k2pdfopt_src = fetchzip {
-    url = "http://www.willus.com/${pname}/src/${pname}_v${version}_src.zip";
-    hash = "sha256-orQNDXQkkcCtlA8wndss6SiJk4+ImiFCG8XRLEg963k=";
-  };
-in
-stdenv.mkDerivation rec {
-  inherit pname version;
-  src = k2pdfopt_src;
-
-  patches = [
-    ./0001-Fix-CMakeLists.patch
-    (fetchDebianPatch {
-      inherit pname;
-      version = "${version}+ds";
-      debianRevision = "3.1";
-      patch = "0007-k2pdfoptlib-k2ocr.c-conditionally-enable-tesseract-r.patch";
-      hash = "sha256-uJ9Gpyq64n/HKqo0hkQ2dnkSLCKNN4DedItPGzHfqR8=";
-    })
-    (fetchDebianPatch {
-      inherit pname;
-      version = "${version}+ds";
-      debianRevision = "3.1";
-      patch = "0009-willuslib-CMakeLists.txt-conditionally-add-source-fi.patch";
-      hash = "sha256-cBSlcuhsw4YgAJtBJkKLW6u8tK5gFwWw7pZEJzVMJDE=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace willuslib/bmpdjvu.c \
-      --replace "<djvu.h>" "<libdjvu/ddjvuapi.h>"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs =
-    let
-      # We use specific versions of these sources below to match the versions
-      # used in the k2pdfopt source. Note that this does _not_ need to match the
-      # version used elsewhere in nixpkgs, since it is only used to create the
-      # patch that can then be applied to the version in nixpkgs.
-      mupdf_patch = mkPatch {
-        name = "mupdf";
-        src = fetchurl {
-          url = "https://mupdf.com/downloads/archive/mupdf-1.23.7-source.tar.gz";
-          hash = "sha256-NaVJM/QA6JZnoImkJfHGXNadRiOU/tnAZ558Uu+6pWg=";
-        };
-        patchCommands = ''
-          cp ${k2pdfopt_src}/mupdf_mod/{filter-basic,font,stext-device,string}.c ./source/fitz/
-          cp ${k2pdfopt_src}/mupdf_mod/pdf-* ./source/pdf/
-        '';
-      };
-      # mupdf_patch no longer applies cleanly against mupdf 1.25.0 or later, due to a conflicting
-      # hunk (mupdf_conflict) introduced in commit bd8d337939f36f55b96cb6984f5c7bbf2f488ce0 of mupdf.
-      # This merge conflict can be resolved as desired by reverting mupdf_conflict, applying mupdf_patch,
-      # and finally reapplying mupdf_conflict, with an increased fuzz factor (see mupdf_modded below).
-      # TODO: remove workaround with conflicting hunk when mupdf in k2pdfopt is updated to 1.25.0 or later
-      mupdf_conflict =
-        hash: revert:
-        fetchpatch {
-          name = "mupdf-conflicting-hunk" + (lib.optionalString revert "-reverted") + ".patch";
-          url = "https://github.com/ArtifexSoftware/mupdf/commit/bd8d337939f36f55b96cb6984f5c7bbf2f488ce0.patch";
-          inherit hash revert;
-          includes = [ "source/fitz/stext-device.c" ];
-          postFetch = ''
-            filterdiff -#6 "$out" > "$tmpfile"
-            mv "$tmpfile" "$out"
-          '';
-        };
-      mupdf_modded = mupdf.overrideAttrs (
-        {
-          patches ? [ ],
-          ...
-        }:
-        {
-          # The fuzz factor is increased to automatically resolve the merge conflict.
-          patchFlags = [
-            "-p1"
-            "-F3"
-          ];
-          # Reverting and reapplying the conflicting hunk is necessary, otherwise the result will be faulty.
-          patches = patches ++ [
-            # revert conflicting hunk
-            (mupdf_conflict "sha256-24tl9YBuZBYhb12yY3T0lKsA7NswfK0QcMYhb2IpepA=" true)
-            # apply modifications
-            mupdf_patch
-            # reapply conflicting hunk
-            (mupdf_conflict "sha256-bnBV7LyX1w/BXxBFF1bkA8x+/0I9Am33o8GiAeEKHYQ=" false)
-          ];
-          # This function is missing in font.c, see font-win32.c
-          postPatch = ''
-            echo "void pdf_install_load_system_font_funcs(fz_context *ctx) {}" >> source/fitz/font.c
-          '';
-        }
-      );
-
-      leptonica_patch = mkPatch {
-        name = "leptonica";
-        src = fetchurl {
-          url = "http://www.leptonica.org/source/leptonica-1.83.0.tar.gz";
-          hash = "sha256-IGWR3VjPhO84CDba0TO1jJ0a+SSR9amCXDRqFiBEvP4=";
-        };
-        patchCommands = "cp -r ${k2pdfopt_src}/leptonica_mod/. ./src/";
-      };
-      leptonica_modded = leptonica.overrideAttrs (
-        {
-          patches ? [ ],
-          ...
-        }:
-        {
-          patches = patches ++ [ leptonica_patch ];
-        }
-      );
-
-      tesseract_patch = mkPatch {
-        name = "tesseract";
-        src = fetchFromGitHub {
-          owner = "tesseract-ocr";
-          repo = "tesseract";
-          rev = "5.3.3";
-          hash = "sha256-/aGzwm2+0y8fheOnRi/OJXZy3o0xjY1cCq+B3GTzfos=";
-        };
-        patchCommands = ''
-          cp ${k2pdfopt_src}/tesseract_mod/tesseract.* include/tesseract/
-          cp ${k2pdfopt_src}/tesseract_mod/tesseract/baseapi.h include/tesseract/
-          cp ${k2pdfopt_src}/tesseract_mod/{baseapi,config_auto,tesscapi,tesseract}.* src/api/
-          cp ${k2pdfopt_src}/tesseract_mod/tesseract/baseapi.h src/api/
-          cp ${k2pdfopt_src}/tesseract_mod/{tesscapi,tessedit,tesseract}.* src/ccmain/
-          cp ${k2pdfopt_src}/tesseract_mod/tesseract/baseapi.h src/ccmain/
-          cp ${k2pdfopt_src}/tesseract_mod/dotproduct{avx,fma,sse}.* src/arch/
-          cp ${k2pdfopt_src}/tesseract_mod/{intsimdmatrixsse,simddetect}.* src/arch/
-          cp ${k2pdfopt_src}/tesseract_mod/{errcode,genericvector,mainblk,params,serialis,tessdatamanager,tess_version,tprintf,unicharset}.* src/ccutil/
-          cp ${k2pdfopt_src}/tesseract_mod/{input,lstmrecognizer}.* src/lstm/
-          cp ${k2pdfopt_src}/tesseract_mod/openclwrapper.* src/opencl/
-        '';
-      };
-      tesseract_modded = tesseract5.override {
-        tesseractBase = tesseract5.tesseractBase.overrideAttrs (
-          {
-            patches ? [ ],
-            buildInputs ? [ ],
-            ...
-          }:
-          {
-            pname = "tesseract-k2pdfopt";
-            version = tesseract_patch.src.rev;
-            src = tesseract_patch.src;
-            # opencl-headers were removed from tesseract in Version 5.4
-            buildInputs = buildInputs ++ [ opencl-headers ];
-            patches = patches ++ [ tesseract_patch ];
-            # Additional compilation fixes
-            postPatch = ''
-              echo libtesseract_la_SOURCES += src/api/tesscapi.cpp >> Makefile.am
-              substituteInPlace src/api/tesseract.h \
-                --replace "#include <leptonica.h>" "//#include <leptonica.h>"
-              substituteInPlace include/tesseract/tesseract.h \
-                --replace "#include <leptonica.h>" "//#include <leptonica.h>"
-            '';
-          }
-        );
-      };
-    in
-    [
-      jbig2dec
-      libjpeg_turbo
-      libpng
-      zlib
-    ]
-    ++ lib.optional enableGSL gsl
-    ++ lib.optional enableGhostScript ghostscript
-    ++ lib.optional enableMuPDF mupdf_modded
-    ++ lib.optional enableDJVU djvulibre
-    ++ lib.optional enableGOCR gocr
-    ++ lib.optional enableTesseract tesseract_modded
-    ++ lib.optional (enableLeptonica || enableTesseract) leptonica_modded;
-
-  dontUseCmakeBuildDir = true;
-
-  cmakeFlags = [ "-DCMAKE_C_FLAGS=-I${src}/include_mod" ];
-
-  NIX_LDFLAGS = "-lpthread";
-
-  installPhase = ''
-    install -D -m 755 k2pdfopt $out/bin/k2pdfopt
-  '';
-
-  preFixup = lib.optionalString enableTesseract ''
-    wrapProgram $out/bin/k2pdfopt --set-default TESSDATA_PREFIX ${tesseract5}/share/tessdata
-  '';
-
-  meta = with lib; {
-    description = "Optimizes PDF/DJVU files for mobile e-readers (e.g. the Kindle) and smartphones";
-    homepage = "http://www.willus.com/k2pdfopt";
-    changelog = "https://www.willus.com/k2pdfopt/k2pdfopt_version.txt";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      bosu
-      danielfullmer
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b991514bb974..8e4eb420d0ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1226,6 +1226,7 @@ mapAliases {
 
   ### K ###
 
+  k2pdfopt = throw "'k2pdfopt' has been removed from nixpkgs as it was broken"; # Added 2025-09-27
   k3s_1_26 = throw "'k3s_1_26' has been removed from nixpkgs as it has reached end of life"; # Added 2024-05-20
   k3s_1_27 = throw "'k3s_1_27' has been removed from nixpkgs as it has reached end of life on 2024-06-28"; # Added 2024-06-01
   k3s_1_28 = throw "'k3s_1_28' has been removed from nixpkgs as it has reached end of life"; # Added 2024-12-15
