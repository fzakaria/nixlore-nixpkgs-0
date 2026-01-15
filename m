From: "Matthieu Moy" <git@matthieu-moy.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] auto-multiple-choice: sync PERL5LIB and buildInputs
Date: Thu, 15 Jan 2026 15:34:25 +0000
Message-ID: <480399.patch.e8fec031cec8@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/e8fec031cec8f6614345a97cca82e609e291041a
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list of perl packages appeared twice in the package definition, but wasn't
kept properly synchronized: NetCUPS was added only to the PERL5LIB path in the
wrapper, and without this auto-multiple-choice wasn't finding it (trying to
print displayed the same error message as without NetCUPS at all).

This also adds OpenOfficeOODoc and HashMerge which were apparently forgotten in
buildInputs.

While we're there, use the more standard perl.withPackages to get a perl
interpreter with the right modules available instead of handcrafting our
$PERL5LIB path.

(cherry picked from commit d9b104fdd74e67419a14df8aac292d2272bf7df5)
---
 .../au/auto-multiple-choice/package.nix       | 68 ++++++++-----------
 1 file changed, 27 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 615148dfcabc..edfdc0c2b083 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -24,6 +24,29 @@
   pkg-config,
   poppler,
 }:
+let
+  perlWithPackages = perl.withPackages (
+    p: with p; [
+      ArchiveZip
+      Cairo
+      CairoGObject
+      DBDSQLite
+      DBI
+      Glib
+      GlibObjectIntrospection
+      Gtk3
+      HashMerge
+      LocaleGettext
+      NetCUPS
+      OpenOfficeOODoc
+      PerlMagick
+      TextCSV
+      XMLParser
+      XMLSimple
+      XMLWriter
+    ]
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "auto-multiple-choice";
   version = "1.7.0";
@@ -37,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
 
   makeFlags = [
-    "PERLPATH=${perl}/bin/perl"
+    "PERLPATH=${perlWithPackages}/bin/perl"
     # We *need* to set DESTDIR as empty and use absolute paths below,
     # because the Makefile ignores PREFIX and MODSDIR is required to
     # be an absolute path to not trigger "portable distribution" check
@@ -73,28 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
   postFixup = ''
     wrapProgram $out/bin/auto-multiple-choice \
     ''${makeWrapperArgs[@]} \
-    --prefix PERL5LIB : "${
-      with perlPackages;
-      makeFullPerlPath [
-        ArchiveZip
-        DBDSQLite
-        Cairo
-        CairoGObject
-        DBI
-        Glib
-        GlibObjectIntrospection
-        Gtk3
-        HashMerge
-        LocaleGettext
-        NetCUPS
-        OpenOfficeOODoc
-        PerlMagick
-        TextCSV
-        XMLParser
-        XMLSimple
-        XMLWriter
-      ]
-    }:"$out/share/perl5 \
+    --prefix PERL5LIB : $out/share/perl5 \
     --prefix XDG_DATA_DIRS : "$out/share:$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH" \
     --prefix PATH : "$out/bin:${ghostscript}/bin:${netpbm}/bin" \
     --set TEXINPUTS ":.:$out/tex/latex"
@@ -123,24 +125,8 @@ stdenv.mkDerivation (finalAttrs: {
     opencv
     pango
     poppler
-  ]
-  ++ (with perlPackages; [
-    perl
-    ArchiveZip
-    Cairo
-    CairoGObject
-    DBDSQLite
-    DBI
-    Glib
-    GlibObjectIntrospection
-    Gtk3
-    LocaleGettext
-    PerlMagick
-    TextCSV
-    XMLParser
-    XMLSimple
-    XMLWriter
-  ]);
+    perlWithPackages
+  ];
 
   passthru = {
     tlType = "run";
