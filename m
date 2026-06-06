From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {geany,geany-with-vte}: move to by-name
Date: Sat, 06 Jun 2026 18:56:17 +0000
Message-ID: <528900.patch.752bd5015a8a@nixpkgs.nixlore.dev>
In-Reply-To: <528900@nixpkgs.nixlore.dev>
References: <528900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528900/commits/752bd5015a8afa3c47a881abe0ad263eb52a7381
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2c976c67894b2ad4c01679c60e0ae309e75de8e4)
---
 pkgs/applications/editors/geany/default.nix   | 87 -------------------
 .../editors/geany/disable-test-sidebar.patch  | 12 ---
 pkgs/applications/editors/geany/with-vte.nix  | 40 ---------
 pkgs/by-name/ge/geany-with-vte/package.nix    | 40 +++++++++
 .../ge/geany/disable-test-sidebar.patch       | 12 +++
 pkgs/by-name/ge/geany/package.nix             | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 -
 7 files changed, 139 insertions(+), 142 deletions(-)
 delete mode 100644 pkgs/applications/editors/geany/default.nix
 delete mode 100644 pkgs/applications/editors/geany/disable-test-sidebar.patch
 delete mode 100644 pkgs/applications/editors/geany/with-vte.nix
 create mode 100644 pkgs/by-name/ge/geany-with-vte/package.nix
 create mode 100644 pkgs/by-name/ge/geany/disable-test-sidebar.patch
 create mode 100644 pkgs/by-name/ge/geany/package.nix

diff --git a/pkgs/applications/editors/geany/default.nix b/pkgs/applications/editors/geany/default.nix
deleted file mode 100644
index 25f3eed1e4c1..000000000000
--- a/pkgs/applications/editors/geany/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gtk3,
-  which,
-  pkg-config,
-  intltool,
-  file,
-  libintl,
-  hicolor-icon-theme,
-  python3,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "geany";
-  version = "2.1";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://download.geany.org/geany-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-a5aohERjMAwQuWkqCl7a2CNu7J6ENC9XX4PU/IkzEig=";
-  };
-
-  patches = [
-    # The test runs into UB in headless environments and crashes at least on headless Darwin.
-    # Remove if https://github.com/geany/geany/pull/3676 is merged (or the issue fixed otherwise).
-    ./disable-test-sidebar.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-    libintl
-    which
-    file
-    hicolor-icon-theme
-    python3
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [ gtk3 ];
-
-  preCheck = ''
-    patchShebangs --build tests/ctags/runner.sh
-    patchShebangs --build scripts
-  '';
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Small and lightweight IDE";
-    longDescription = ''
-      Geany is a small and lightweight Integrated Development Environment.
-      It was developed to provide a small and fast IDE, which has only a few dependencies from other packages.
-      Another goal was to be as independent as possible from a special Desktop Environment like KDE or GNOME.
-      Geany only requires the GTK runtime libraries.
-      Some basic features of Geany:
-      - Syntax highlighting
-      - Code folding
-      - Symbol name auto-completion
-      - Construct completion/snippets
-      - Auto-closing of XML and HTML tags
-      - Call tips
-      - Many supported filetypes including C, Java, PHP, HTML, Python, Perl, Pascal (full list)
-      - Symbol lists
-      - Code navigation
-      - Build system to compile and execute your code
-      - Simple project management
-      - Plugin interface
-    '';
-    homepage = "https://www.geany.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ frlan ];
-    platforms = lib.platforms.all;
-    mainProgram = "geany";
-  };
-})
diff --git a/pkgs/applications/editors/geany/disable-test-sidebar.patch b/pkgs/applications/editors/geany/disable-test-sidebar.patch
deleted file mode 100644
index 2ca8f045af9f..000000000000
--- a/pkgs/applications/editors/geany/disable-test-sidebar.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/tests/Makefile.in	2023-10-19 18:10:06.000000000 +0200
-+++ b/tests/Makefile.in	2025-07-06 18:09:09.816498568 +0100
-@@ -86,8 +86,7 @@
- POST_UNINSTALL = :
- build_triplet = @build@
- host_triplet = @host@
--check_PROGRAMS = test_utils$(EXEEXT) test_sidebar$(EXEEXT) \
--	test_encodings$(EXEEXT)
-+check_PROGRAMS = test_utils$(EXEEXT)
- subdir = tests
- ACLOCAL_M4 = $(top_srcdir)/aclocal.m4
- am__aclocal_m4_deps = $(top_srcdir)/m4/ax_cxx_compile_stdcxx.m4 \
diff --git a/pkgs/applications/editors/geany/with-vte.nix b/pkgs/applications/editors/geany/with-vte.nix
deleted file mode 100644
index c2c9cf8b39af..000000000000
--- a/pkgs/applications/editors/geany/with-vte.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  symlinkJoin,
-  makeWrapper,
-  geany,
-  vte,
-}:
-
-symlinkJoin {
-  name = "geany-with-vte-${geany.version}";
-
-  # TODO: add geany-plugins
-  paths = with geany; [
-    out
-    doc
-    man
-  ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    # need to replace the directory since it is a symlink
-    rm -r $out/bin; mkdir $out/bin
-    makeWrapper ${geany}/bin/geany $out/bin/geany \
-      --prefix LD_LIBRARY_PATH : ${vte}/lib
-  '';
-
-  meta = {
-    # can't just "inherit (geany) meta;" because:
-    # error: derivation '/nix/store/...-geany-with-vte-2.0.drv' does not have wanted outputs 'man'
-    inherit (geany.meta)
-      description
-      longDescription
-      homepage
-      license
-      maintainers
-      platforms
-      mainProgram
-      ;
-  };
-}
diff --git a/pkgs/by-name/ge/geany-with-vte/package.nix b/pkgs/by-name/ge/geany-with-vte/package.nix
new file mode 100644
index 000000000000..c2c9cf8b39af
--- /dev/null
+++ b/pkgs/by-name/ge/geany-with-vte/package.nix
@@ -0,0 +1,40 @@
+{
+  symlinkJoin,
+  makeWrapper,
+  geany,
+  vte,
+}:
+
+symlinkJoin {
+  name = "geany-with-vte-${geany.version}";
+
+  # TODO: add geany-plugins
+  paths = with geany; [
+    out
+    doc
+    man
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    # need to replace the directory since it is a symlink
+    rm -r $out/bin; mkdir $out/bin
+    makeWrapper ${geany}/bin/geany $out/bin/geany \
+      --prefix LD_LIBRARY_PATH : ${vte}/lib
+  '';
+
+  meta = {
+    # can't just "inherit (geany) meta;" because:
+    # error: derivation '/nix/store/...-geany-with-vte-2.0.drv' does not have wanted outputs 'man'
+    inherit (geany.meta)
+      description
+      longDescription
+      homepage
+      license
+      maintainers
+      platforms
+      mainProgram
+      ;
+  };
+}
diff --git a/pkgs/by-name/ge/geany/disable-test-sidebar.patch b/pkgs/by-name/ge/geany/disable-test-sidebar.patch
new file mode 100644
index 000000000000..2ca8f045af9f
--- /dev/null
+++ b/pkgs/by-name/ge/geany/disable-test-sidebar.patch
@@ -0,0 +1,12 @@
+--- a/tests/Makefile.in	2023-10-19 18:10:06.000000000 +0200
++++ b/tests/Makefile.in	2025-07-06 18:09:09.816498568 +0100
+@@ -86,8 +86,7 @@
+ POST_UNINSTALL = :
+ build_triplet = @build@
+ host_triplet = @host@
+-check_PROGRAMS = test_utils$(EXEEXT) test_sidebar$(EXEEXT) \
+-	test_encodings$(EXEEXT)
++check_PROGRAMS = test_utils$(EXEEXT)
+ subdir = tests
+ ACLOCAL_M4 = $(top_srcdir)/aclocal.m4
+ am__aclocal_m4_deps = $(top_srcdir)/m4/ax_cxx_compile_stdcxx.m4 \
diff --git a/pkgs/by-name/ge/geany/package.nix b/pkgs/by-name/ge/geany/package.nix
new file mode 100644
index 000000000000..25f3eed1e4c1
--- /dev/null
+++ b/pkgs/by-name/ge/geany/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk3,
+  which,
+  pkg-config,
+  intltool,
+  file,
+  libintl,
+  hicolor-icon-theme,
+  python3,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geany";
+  version = "2.1";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://download.geany.org/geany-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-a5aohERjMAwQuWkqCl7a2CNu7J6ENC9XX4PU/IkzEig=";
+  };
+
+  patches = [
+    # The test runs into UB in headless environments and crashes at least on headless Darwin.
+    # Remove if https://github.com/geany/geany/pull/3676 is merged (or the issue fixed otherwise).
+    ./disable-test-sidebar.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    libintl
+    which
+    file
+    hicolor-icon-theme
+    python3
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [ gtk3 ];
+
+  preCheck = ''
+    patchShebangs --build tests/ctags/runner.sh
+    patchShebangs --build scripts
+  '';
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Small and lightweight IDE";
+    longDescription = ''
+      Geany is a small and lightweight Integrated Development Environment.
+      It was developed to provide a small and fast IDE, which has only a few dependencies from other packages.
+      Another goal was to be as independent as possible from a special Desktop Environment like KDE or GNOME.
+      Geany only requires the GTK runtime libraries.
+      Some basic features of Geany:
+      - Syntax highlighting
+      - Code folding
+      - Symbol name auto-completion
+      - Construct completion/snippets
+      - Auto-closing of XML and HTML tags
+      - Call tips
+      - Many supported filetypes including C, Java, PHP, HTML, Python, Perl, Pascal (full list)
+      - Symbol lists
+      - Code navigation
+      - Build system to compile and execute your code
+      - Simple project management
+      - Plugin interface
+    '';
+    homepage = "https://www.geany.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ frlan ];
+    platforms = lib.platforms.all;
+    mainProgram = "geany";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46c45b52ff7f..ed0a7a3ce77a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9067,9 +9067,6 @@ with pkgs;
 
   gauche = callPackage ../development/interpreters/gauche { };
 
-  geany = callPackage ../applications/editors/geany { };
-  geany-with-vte = callPackage ../applications/editors/geany/with-vte.nix { };
-
   gimagereader-qt = qt6Packages.callPackage ../by-name/gi/gimagereader/package.nix {
     withQt6 = true;
   };
