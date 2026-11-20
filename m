From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gscan2pdf: drop
Date: Fri, 20 Nov 2026 19:32:33 +0000
Message-ID: <590976.patch.3e24af4f3aa4@nixpkgs.nixlore.dev>
In-Reply-To: <590976@nixpkgs.nixlore.dev>
References: <590976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590976/commits/3e24af4f3aa409bd3de3d8ca46386fc39a74a650
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gscan2pdf has been superseded upstream by scantpaper,
a Python rewrite by the same author.

scantpaper reads gscan2pdf 2.x configuration files,
so migration is straightforward.

(On Debian, the gscan2pdf package is now a transitional package that
starts scantpaper.)
---
 .../by-name/gs/gscan2pdf/image-utf8-fix.patch |  32 ----
 pkgs/by-name/gs/gscan2pdf/package.nix         | 157 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 3 files changed, 1 insertion(+), 189 deletions(-)
 delete mode 100644 pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch
 delete mode 100644 pkgs/by-name/gs/gscan2pdf/package.nix

diff --git a/pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch b/pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch
deleted file mode 100644
index fa1d03e0309a..000000000000
--- a/pkgs/by-name/gs/gscan2pdf/image-utf8-fix.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/bin/gscan2pdf b/bin/gscan2pdf
-index e075b0f2..ff124522 100755
---- a/bin/gscan2pdf
-+++ b/bin/gscan2pdf
-@@ -3434,9 +3434,11 @@ sub save_image {
-         if ( @{$list_of_pages} > 1 ) {
-             my $w = length scalar @{$list_of_pages};
-             for ( 1 .. @{$list_of_pages} ) {
-+                _utf8_on($filename);
-                 my $current_filename =
-                   sprintf "${filename}_%0${w}d.$SETTING{'image type'}",
-                   $_;
-+                _utf8_off($filename);
-                 if ( -f $current_filename ) {
-                     my $text = sprintf __('This operation would overwrite %s'),
-                       $current_filename;
-@@ -3450,11 +3452,15 @@ sub save_image {
-                     return;
-                 }
-             }
-+            _utf8_on($filename);
-             $filename = "${filename}_%0${w}d.$SETTING{'image type'}";
-+            _utf8_off($filename);
-         }
-         else {
-             if ( $filename !~ /[.]$SETTING{'image type'}$/ixsm ) {
-+                _utf8_on($filename);
-                 $filename = "$filename.$SETTING{'image type'}";
-+                _utf8_off($filename);
-                 return if ( file_exists( $file_chooser, $filename ) );
-             }
-             return if ( file_writable( $file_chooser, $filename ) );
diff --git a/pkgs/by-name/gs/gscan2pdf/package.nix b/pkgs/by-name/gs/gscan2pdf/package.nix
deleted file mode 100644
index ec4be0cdf9f1..000000000000
--- a/pkgs/by-name/gs/gscan2pdf/package.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{
-  lib,
-  fetchurl,
-  fetchpatch,
-  perlPackages,
-  wrapGAppsHook3,
-  # libs
-  librsvg,
-  sane-backends,
-  sane-frontends,
-  # runtime dependencies
-  imagemagick,
-  libtiff,
-  djvulibre,
-  poppler-utils,
-  ghostscript,
-  unpaper,
-  pdftk,
-  # test dependencies
-  xvfb-run,
-  file,
-  tesseract,
-}:
-
-perlPackages.buildPerlPackage rec {
-  pname = "gscan2pdf";
-  version = "2.13.5";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gscan2pdf/gscan2pdf-${version}.tar.xz";
-    hash = "sha256-DUME9nI9B2+Gj+sBPj176SXfuxDc3CMXfby/Zga31fo=";
-  };
-
-  patches = [
-    # fixes an error with utf8 file names. See https://sourceforge.net/p/gscan2pdf/bugs/400
-    ./image-utf8-fix.patch
-  ];
-
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  buildInputs = [
-    librsvg
-    sane-backends
-    sane-frontends
-  ]
-  ++ (with perlPackages; [
-    Gtk3
-    Gtk3ImageView
-    Gtk3SimpleList
-    Cairo
-    CairoGObject
-    Glib
-    GlibObjectIntrospection
-    GooCanvas2
-    GraphicsTIFF
-    IPCSystemSimple
-    LocaleCodes
-    LocaleGettext
-    PDFBuilder
-    ImagePNGLibpng
-    ImageSane
-    SetIntSpan
-    ImageMagick
-    ConfigGeneral
-    ListMoreUtils
-    HTMLParser
-    ProcProcessTable
-    LogLog4perl
-    TryTiny
-    DataUUID
-    DateCalc
-    IOString
-    FilesysDf
-    SubOverride
-  ]);
-
-  strictDeps = true;
-
-  # Required for the program to properly load its SVG assets
-  postPatch = ''
-    substituteInPlace bin/gscan2pdf \
-      --replace-fail "/usr/share" "$out/share"
-  '';
-
-  postInstall = ''
-    # Remove impurity
-    find $out -type f -name "*.pod" -delete
-
-    # Add runtime dependencies
-    wrapProgram "$out/bin/gscan2pdf" \
-      --prefix PATH : "${sane-backends}/bin" \
-      --prefix PATH : "${imagemagick}/bin" \
-      --prefix PATH : "${libtiff}/bin" \
-      --prefix PATH : "${djvulibre}/bin" \
-      --prefix PATH : "${poppler-utils}/bin" \
-      --prefix PATH : "${ghostscript}/bin" \
-      --prefix PATH : "${unpaper}/bin" \
-      --prefix PATH : "${pdftk}/bin"
-  '';
-
-  enableParallelBuilding = true;
-
-  installTargets = [ "install" ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  checkInputs = with perlPackages; [
-    GooCanvas2
-  ];
-
-  nativeCheckInputs = [
-    imagemagick
-    libtiff
-    djvulibre
-    poppler-utils
-    ghostscript
-    unpaper
-    pdftk
-
-    sane-backends
-    xvfb-run
-    file
-    tesseract
-  ]
-  ++ (with perlPackages; [
-    Gtk3
-    TestPod
-  ]);
-
-  checkPhase = ''
-    # Skip a failing test, due to a change in ImageMagick:
-    # https://sourceforge.net/p/gscan2pdf/bugs/439/
-    rm t/04_Page.t
-
-    # Skip a failing test, due to a breaking change in ImageMagick:
-    # https://sourceforge.net/p/gscan2pdf/bugs/442/
-    # https://github.com/ImageMagick/ImageMagick/issues/8714
-    rm t/113_save_pdf_with_downsample.t
-
-    export XDG_CACHE_HOME="$(mktemp -d)"
-    xvfb-run -s '-screen 0 800x600x24' \
-      make test
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "GUI to produce PDFs or DjVus from scanned documents";
-    homepage = "https://gscan2pdf.sourceforge.net/";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ euxane ];
-    mainProgram = "gscan2pdf";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index caa5d8f08f8c..3f7eb5f7856c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1194,6 +1194,7 @@ mapAliases {
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   gruvbox-material-gtk-theme = throw "'gruvbox-material-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
+  gscan2pdf = throw "'gscan2pdf' has been removed, as it was superseded upstream by its rewrite 'scantpaper'"; # Added 2026-11-20
   gscrabble = throw "'gscrabble' has been removed, as it is unmaintained upstream, and broken in nixpkgs"; # Added 2026-01-03
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gshogi = throw "'gshogi' has been removed as it is no longer developed upstream."; # Added 2026-09-04
