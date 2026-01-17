From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] gtkspell{2,3}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:18 +0000
Message-ID: <480855.patch.3a9a26bbecbd@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/3a9a26bbecbde097cfae193a100a57227e8a46bd
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/gt/gtkspell2/gettext-0.25.patch  | 15 +++++
 pkgs/by-name/gt/gtkspell2/package.nix         | 57 +++++++++++++++++++
 pkgs/by-name/gt/gtkspell3/package.nix         | 55 ++++++++++++++++++
 pkgs/development/libraries/gtkspell/3.nix     | 55 ------------------
 .../libraries/gtkspell/default.nix            | 57 -------------------
 .../libraries/gtkspell/gettext-0.25.patch     | 15 -----
 pkgs/top-level/all-packages.nix               |  4 --
 7 files changed, 127 insertions(+), 131 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtkspell2/gettext-0.25.patch
 create mode 100644 pkgs/by-name/gt/gtkspell2/package.nix
 create mode 100644 pkgs/by-name/gt/gtkspell3/package.nix
 delete mode 100644 pkgs/development/libraries/gtkspell/3.nix
 delete mode 100644 pkgs/development/libraries/gtkspell/default.nix
 delete mode 100644 pkgs/development/libraries/gtkspell/gettext-0.25.patch

diff --git a/pkgs/by-name/gt/gtkspell2/gettext-0.25.patch b/pkgs/by-name/gt/gtkspell2/gettext-0.25.patch
new file mode 100644
index 000000000000..abe8c5446508
--- /dev/null
+++ b/pkgs/by-name/gt/gtkspell2/gettext-0.25.patch
@@ -0,0 +1,15 @@
+diff --git a/configure.ac b/configure.ac
+index e926833..667a8e6 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -12,6 +12,10 @@ AC_CONFIG_SRCDIR(gtkspell/gtkspell.c)
+ AM_INIT_AUTOMAKE(AC_PACKAGE_NAME, AC_PACKAGE_VERSION)
+ AC_CONFIG_HEADERS([config.h])
+ 
++AC_CONFIG_MACRO_DIRS([m4])
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
++
+ SPELLER_LIB=-lenchant
+       
+ AC_SUBST(SPELLER_LIB)
diff --git a/pkgs/by-name/gt/gtkspell2/package.nix b/pkgs/by-name/gt/gtkspell2/package.nix
new file mode 100644
index 000000000000..3992e67f64c7
--- /dev/null
+++ b/pkgs/by-name/gt/gtkspell2/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  autoreconfHook,
+  docbook_xsl,
+  gtk-doc,
+  intltool,
+  pkg-config,
+  aspell,
+  enchant,
+  gtk2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtkspell";
+  version = "2.0.16";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/gtkspell/${pname}-${version}.tar.gz";
+    sha256 = "00hdv28bp72kg1mq2jdz1sdw2b8mb9iclsp7jdqwpck705bdriwg";
+  };
+
+  patches = [
+    # Fix build with gettext 0.25
+    ./gettext-0.25.patch
+    # Build with enchant 2
+    # https://github.com/archlinux/svntogit-packages/tree/packages/gtkspell/trunk
+    (fetchpatch {
+      url = "https://github.com/archlinux/svntogit-packages/raw/17fb30b5196db378c18e7c115f28e97b962b95ff/trunk/enchant-2.diff";
+      sha256 = "0d9409bnapwzwhnfpz3dvl6qalskqa4lzmhrmciazsypbw3ry5rf";
+    })
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook_xsl
+    gtk2 # GLIB_GNU_GETTEXT
+    gtk-doc
+    intltool
+    pkg-config
+  ];
+
+  buildInputs = [
+    aspell
+    enchant
+    gtk2
+  ];
+
+  meta = {
+    description = "Word-processor-style highlighting and replacement of misspelled words";
+    homepage = "https://gtkspell.sourceforge.net";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/by-name/gt/gtkspell3/package.nix b/pkgs/by-name/gt/gtkspell3/package.nix
new file mode 100644
index 000000000000..0d379530af3a
--- /dev/null
+++ b/pkgs/by-name/gt/gtkspell3/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk3,
+  aspell,
+  pkg-config,
+  enchant,
+  isocodes,
+  intltool,
+  gobject-introspection,
+  vala,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtkspell";
+  version = "3.0.10";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://sourceforge/gtkspell/gtkspell3-${version}.tar.xz";
+    sha256 = "0cjp6xdcnzh6kka42w9g0w2ihqjlq8yl8hjm9wsfnixk6qwgch5h";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    gobject-introspection
+    vala
+  ];
+  buildInputs = [
+    aspell
+    gtk3
+    enchant
+    isocodes
+  ];
+  propagatedBuildInputs = [ enchant ];
+
+  configureFlags = [
+    "--enable-introspection"
+    "--enable-vala"
+  ];
+
+  meta = {
+    homepage = "https://gtkspell.sourceforge.net/";
+    description = "Word-processor-style highlighting GtkTextView widget";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/libraries/gtkspell/3.nix b/pkgs/development/libraries/gtkspell/3.nix
deleted file mode 100644
index 0d379530af3a..000000000000
--- a/pkgs/development/libraries/gtkspell/3.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gtk3,
-  aspell,
-  pkg-config,
-  enchant,
-  isocodes,
-  intltool,
-  gobject-introspection,
-  vala,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkspell";
-  version = "3.0.10";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gtkspell/gtkspell3-${version}.tar.xz";
-    sha256 = "0cjp6xdcnzh6kka42w9g0w2ihqjlq8yl8hjm9wsfnixk6qwgch5h";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    gobject-introspection
-    vala
-  ];
-  buildInputs = [
-    aspell
-    gtk3
-    enchant
-    isocodes
-  ];
-  propagatedBuildInputs = [ enchant ];
-
-  configureFlags = [
-    "--enable-introspection"
-    "--enable-vala"
-  ];
-
-  meta = {
-    homepage = "https://gtkspell.sourceforge.net/";
-    description = "Word-processor-style highlighting GtkTextView widget";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/libraries/gtkspell/default.nix b/pkgs/development/libraries/gtkspell/default.nix
deleted file mode 100644
index 3992e67f64c7..000000000000
--- a/pkgs/development/libraries/gtkspell/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  autoreconfHook,
-  docbook_xsl,
-  gtk-doc,
-  intltool,
-  pkg-config,
-  aspell,
-  enchant,
-  gtk2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gtkspell";
-  version = "2.0.16";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/gtkspell/${pname}-${version}.tar.gz";
-    sha256 = "00hdv28bp72kg1mq2jdz1sdw2b8mb9iclsp7jdqwpck705bdriwg";
-  };
-
-  patches = [
-    # Fix build with gettext 0.25
-    ./gettext-0.25.patch
-    # Build with enchant 2
-    # https://github.com/archlinux/svntogit-packages/tree/packages/gtkspell/trunk
-    (fetchpatch {
-      url = "https://github.com/archlinux/svntogit-packages/raw/17fb30b5196db378c18e7c115f28e97b962b95ff/trunk/enchant-2.diff";
-      sha256 = "0d9409bnapwzwhnfpz3dvl6qalskqa4lzmhrmciazsypbw3ry5rf";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    docbook_xsl
-    gtk2 # GLIB_GNU_GETTEXT
-    gtk-doc
-    intltool
-    pkg-config
-  ];
-
-  buildInputs = [
-    aspell
-    enchant
-    gtk2
-  ];
-
-  meta = {
-    description = "Word-processor-style highlighting and replacement of misspelled words";
-    homepage = "https://gtkspell.sourceforge.net";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2;
-  };
-}
diff --git a/pkgs/development/libraries/gtkspell/gettext-0.25.patch b/pkgs/development/libraries/gtkspell/gettext-0.25.patch
deleted file mode 100644
index abe8c5446508..000000000000
--- a/pkgs/development/libraries/gtkspell/gettext-0.25.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index e926833..667a8e6 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -12,6 +12,10 @@ AC_CONFIG_SRCDIR(gtkspell/gtkspell.c)
- AM_INIT_AUTOMAKE(AC_PACKAGE_NAME, AC_PACKAGE_VERSION)
- AC_CONFIG_HEADERS([config.h])
- 
-+AC_CONFIG_MACRO_DIRS([m4])
-+AM_GNU_GETTEXT_VERSION([0.25])
-+AM_GNU_GETTEXT([external])
-+
- SPELLER_LIB=-lenchant
-       
- AC_SUBST(SPELLER_LIB)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbd8c72f28da..9d383e500132 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7016,10 +7016,6 @@ with pkgs;
 
   gtksourceview5 = callPackage ../development/libraries/gtksourceview/5.x.nix { };
 
-  gtkspell2 = callPackage ../development/libraries/gtkspell { };
-
-  gtkspell3 = callPackage ../development/libraries/gtkspell/3.nix { };
-
   gwenhywfar = callPackage ../development/libraries/aqbanking/gwenhywfar.nix { };
 
   hamlib = hamlib_3;
