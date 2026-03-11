From: "Yuki Sireneva" <yuki.utk8g@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] anthy: Replace with anthy-unicode
Date: Wed, 11 Mar 2026 13:58:39 +0000
Message-ID: <498882.patch.d3aa15d826b6@nixpkgs.nixlore.dev>
In-Reply-To: <498882@nixpkgs.nixlore.dev>
References: <498882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498882/commits/d3aa15d826b6e3f1c081eea2374a7215c3e0d8c6
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original anthy is long unmaintained upstream. This commit switches anthy
to fork with active development, led by ibus maintainer.

See also: https://github.com/fujiwarat/anthy-unicode

Fixes #117562
---
 pkgs/by-name/an/anthy/package.nix             | 56 -------------------
 pkgs/by-name/fc/fcitx5-anthy/package.nix      |  4 +-
 pkgs/by-name/hi/hime/package.nix              |  4 +-
 pkgs/by-name/ma/maliit-keyboard/package.nix   |  4 +-
 pkgs/by-name/ui/uim/package.nix               |  4 +-
 .../ibus-engines/ibus-anthy/default.nix       |  6 +-
 pkgs/top-level/aliases.nix                    |  1 +
 7 files changed, 12 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/an/anthy/package.nix

diff --git a/pkgs/by-name/an/anthy/package.nix b/pkgs/by-name/an/anthy/package.nix
deleted file mode 100644
index a3c3153c1c40..000000000000
--- a/pkgs/by-name/an/anthy/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  buildPackages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "anthy";
-  version = "9100h";
-
-  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # for cross builds, copy build tools from the native package
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkdepgraph,.libs} depgraph/
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkworddic,.libs} mkworddic/
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{calctrans,.libs} calctrans/
-    cp -r "${buildPackages.anthy.dev}"/lib/internals/{mkfiledic,.libs} mkanthydic/
-    substituteInPlace mkworddic/Makefile.in \
-      --replace-fail 'anthy.wdic : mkworddic' 'anthy.wdic : ' \
-      --replace-fail 'all: ' 'all: anthy.wdic #'
-    substituteInPlace calctrans/Makefile.in \
-      --replace-fail '$(dict_source_files): $(srcdir)/corpus_info $(srcdir)/weak_words calctrans' \
-                     '$(dict_source_files): $(srcdir)/corpus_info $(srcdir)/weak_words' \
-      --replace-fail 'all-am: Makefile $(PROGRAMS) $(DATA)' 'all-am: $(DATA)'
-    substituteInPlace depgraph/Makefile.in \
-      --replace-fail 'anthy.dep : mkdepgraph' 'anthy.dep : ' \
-      --replace-fail 'all-am: Makefile $(PROGRAMS) $(DATA)' 'all-am: $(DATA)'
-    substituteInPlace mkanthydic/Makefile.in \
-      --replace-fail 'anthy.dic : mkfiledic' 'anthy.dic : ' \
-      --replace-fail 'all-am: Makefile $(PROGRAMS) $(SCRIPTS) $(DATA)' 'all-am: $(DATA)'
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  meta = {
-    description = "Hiragana text to Kana Kanji mixed text Japanese input method";
-    homepage = "https://web.archive.org/web/20250404073626/https://osdn.net/projects/anthy/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-
-  postFixup = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    # not relevant for installed package
-    mkdir "$dev/lib/internals"
-    cp -r depgraph/{mkdepgraph,.libs} mkworddic/{mkworddic,.libs} calctrans/{calctrans,.libs} mkanthydic/{mkfiledic,.libs} "$dev/lib/internals"
-  '';
-
-  src = fetchurl {
-    url = "mirror://osdn/anthy/37536/anthy-${finalAttrs.version}.tar.gz";
-    sha256 = "0ism4zibcsa5nl77wwi12vdsfjys3waxcphn1p5s7d0qy1sz0mnj";
-  };
-})
diff --git a/pkgs/by-name/fc/fcitx5-anthy/package.nix b/pkgs/by-name/fc/fcitx5-anthy/package.nix
index afb6c4af67d4..8c7afcbbe785 100644
--- a/pkgs/by-name/fc/fcitx5-anthy/package.nix
+++ b/pkgs/by-name/fc/fcitx5-anthy/package.nix
@@ -6,7 +6,7 @@
   kdePackages,
   pkg-config,
   fcitx5,
-  anthy,
+  anthy-unicode,
   gettext,
   zstd,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     fcitx5
-    anthy
+    anthy-unicode
   ];
 
   meta = {
diff --git a/pkgs/by-name/hi/hime/package.nix b/pkgs/by-name/hi/hime/package.nix
index adc4e2d01a51..af21b0b948a3 100644
--- a/pkgs/by-name/hi/hime/package.nix
+++ b/pkgs/by-name/hi/hime/package.nix
@@ -10,7 +10,7 @@
   lib,
   libchewing,
   unixtools,
-  anthy,
+  anthy-unicode,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     qt5.qtbase
     libchewing
-    anthy
+    anthy-unicode
   ];
 
   preConfigure = "patchShebangs configure";
diff --git a/pkgs/by-name/ma/maliit-keyboard/package.nix b/pkgs/by-name/ma/maliit-keyboard/package.nix
index 9b8e637cc77d..583e2cceb1f8 100644
--- a/pkgs/by-name/ma/maliit-keyboard/package.nix
+++ b/pkgs/by-name/ma/maliit-keyboard/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
 
-  anthy,
+  anthy-unicode,
   hunspell,
   libchewing,
   libpinyin,
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   '';
 
   buildInputs = [
-    anthy
+    anthy-unicode
     hunspell
     libchewing
     libpinyin
diff --git a/pkgs/by-name/ui/uim/package.nix b/pkgs/by-name/ui/uim/package.nix
index 897ae44d915e..4e9ad031fd7c 100644
--- a/pkgs/by-name/ui/uim/package.nix
+++ b/pkgs/by-name/ui/uim/package.nix
@@ -16,7 +16,7 @@
   m17n_db,
   expat,
   withAnthy ? true,
-  anthy,
+  anthy-unicode,
   withGtk ? true,
   withGtk2 ? withGtk,
   gtk2,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     m17n_db
     expat
   ]
-  ++ lib.optional withAnthy anthy
+  ++ lib.optional withAnthy anthy-unicode
   ++ lib.optional withGtk2 gtk2
   ++ lib.optional withGtk3 gtk3
   ++ lib.optionals withQt5 [
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
index e0778bc562b8..d3f977d0306c 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
@@ -5,7 +5,7 @@
   gettext,
   pkg-config,
   wrapGAppsHook3,
-  anthy,
+  anthy-unicode,
   ibus,
   glib,
   gobject-introspection,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    anthy
+    anthy-unicode
     glib
     gtk3
     ibus
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
-    "--with-anthy-zipcode=${anthy}/share/anthy/zipcode.t"
+    "--with-anthy-zipcode=${anthy-unicode}/share/anthy/zipcode.t"
   ];
 
   postFixup = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f63cb9db18ca..c4f41d1e4239 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -303,6 +303,7 @@ mapAliases {
   ansible_2_17 = throw "ansible_2_17 has been removed, as it is EOL"; # Added 2025-11-10
   ansible_2_18 = throw "ansible_2_18 has been removed; use overridePythonAttrs if you need a specific version"; # Added 2025-11-10
   ansible_2_19 = throw "ansible_2_19 has been removed; use overridePythonAttrs if you need a specific version"; # Added 2025-11-10
+  anthy = warnAlias "'anthy' is unmaintained upsteam for a long time and is replaced by 'anthy-unicode'"; # Added 2026-03-11
   antibody = throw "antibody has been removed because it was deprecated and archived upstream. Consider using antidote instead"; # Added 2026-01-16
   antlr4_8 = throw "antlr4_8 has been removed. Consider using a more recent version of antlr4"; # Added 2025-10-20
   ao = throw "'ao' has been renamed to/replaced by 'libfive'"; # Converted to throw 2025-10-27
