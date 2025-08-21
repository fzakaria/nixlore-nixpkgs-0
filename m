From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/40] cups-filters: move to by-name
Date: Thu, 21 Aug 2025 16:51:22 +0000
Message-ID: <435614.patch.d8cf97574277@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/d8cf97574277a3791804181580e0e91b8ef1b879
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-filters/package.nix | 130 +++++++++++++++++++++++
 pkgs/misc/cups/filters.nix               | 130 -----------------------
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 130 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/by-name/cu/cups-filters/package.nix
 delete mode 100644 pkgs/misc/cups/filters.nix

diff --git a/pkgs/by-name/cu/cups-filters/package.nix b/pkgs/by-name/cu/cups-filters/package.nix
new file mode 100644
index 000000000000..a5468f00fecc
--- /dev/null
+++ b/pkgs/by-name/cu/cups-filters/package.nix
@@ -0,0 +1,130 @@
+{
+  lib,
+  bc,
+  coreutils,
+  cups,
+  dbus,
+  dejavu_fonts,
+  fetchFromGitHub,
+  fontconfig,
+  gawk,
+  ghostscript,
+  gnugrep,
+  gnused,
+  ijs,
+  libcupsfilters,
+  libppd,
+  libexif,
+  libjpeg,
+  liblouis,
+  libpng,
+  makeWrapper,
+  autoreconfHook,
+  mupdf,
+  perl,
+  pkg-config,
+  poppler,
+  poppler-utils,
+  qpdf,
+  stdenv,
+  which,
+  withAvahi ? true,
+  glib,
+}:
+
+(
+  if !withAvahi then
+    lib.warn "the 'withAvahi' parameter to 'cups-filters' is deprecated, as the cups-browsed component (which does not make sense without avahi) has been split out of the cups-filters package (which no longer needs avahi)"
+  else
+    lib.id
+)
+
+  (
+    let
+      binPath = lib.makeBinPath [
+        bc
+        coreutils
+        gawk
+        gnused
+        gnugrep
+        which
+      ];
+
+    in
+    stdenv.mkDerivation rec {
+      pname = "cups-filters";
+      version = "2.0.1";
+
+      src = fetchFromGitHub {
+        owner = "OpenPrinting";
+        repo = "cups-filters";
+        rev = version;
+        hash = "sha256-bLOl64bdeZ10JLcQ7GbU+VffJu3Lzo0ves7O7GQIOWY=";
+      };
+
+      strictDeps = true;
+
+      nativeBuildInputs = [
+        autoreconfHook
+        cups
+        glib
+        makeWrapper
+        pkg-config
+      ];
+
+      buildInputs = [
+        cups
+        ghostscript
+        libcupsfilters
+        libppd
+        mupdf
+      ];
+
+      configureFlags = [
+        "--with-mutool-path=${mupdf}/bin/mutool"
+        "--with-gs-path=${ghostscript}/bin/gs"
+        "--with-ippfind-path=${cups}/bin/ippfind"
+        "--with-shell=${stdenv.shell}"
+        "--localstatedir=/var"
+        "--sysconfdir=/etc"
+      ];
+
+      makeFlags = [
+        "CUPS_SERVERBIN=$(out)/lib/cups"
+        "CUPS_DATADIR=$(out)/share/cups"
+        "CUPS_SERVERROOT=$(out)/etc/cups"
+      ];
+
+      # https://github.com/OpenPrinting/cups-filters/issues/512
+      env.NIX_CFLAGS_COMPILE = "-std=c++17";
+
+      postConfigure = ''
+        # Ensure that bannertopdf can find the PDF templates in
+        # $out. (By default, it assumes that cups and cups-filters are
+        # installed in the same prefix.)
+        substituteInPlace config.h --replace ${cups.out}/share/cups/data $out/share/cups/data
+
+        # Ensure that gstoraster can find gs in $PATH.
+        substituteInPlace filter/gstoraster.c --replace execve execvpe
+
+        # Patch shebangs of generated build scripts
+        patchShebangs filter
+      '';
+
+      postInstall = ''
+        for i in $out/lib/cups/filter/*; do
+          wrapProgram "$i" --prefix PATH ':' ${binPath}
+        done
+      '';
+
+      enableParallelBuilding = true;
+      doCheck = true;
+
+      meta = {
+        homepage = "http://www.linuxfoundation.org/collaborate/workgroups/openprinting/cups-filters";
+        description = "Backends, filters, and other software that was once part of the core CUPS distribution but is no longer maintained by Apple Inc";
+        license = lib.licenses.gpl2Plus;
+        platforms = lib.platforms.linux;
+      };
+    }
+  )
diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
deleted file mode 100644
index a5468f00fecc..000000000000
--- a/pkgs/misc/cups/filters.nix
+++ /dev/null
@@ -1,130 +0,0 @@
-{
-  lib,
-  bc,
-  coreutils,
-  cups,
-  dbus,
-  dejavu_fonts,
-  fetchFromGitHub,
-  fontconfig,
-  gawk,
-  ghostscript,
-  gnugrep,
-  gnused,
-  ijs,
-  libcupsfilters,
-  libppd,
-  libexif,
-  libjpeg,
-  liblouis,
-  libpng,
-  makeWrapper,
-  autoreconfHook,
-  mupdf,
-  perl,
-  pkg-config,
-  poppler,
-  poppler-utils,
-  qpdf,
-  stdenv,
-  which,
-  withAvahi ? true,
-  glib,
-}:
-
-(
-  if !withAvahi then
-    lib.warn "the 'withAvahi' parameter to 'cups-filters' is deprecated, as the cups-browsed component (which does not make sense without avahi) has been split out of the cups-filters package (which no longer needs avahi)"
-  else
-    lib.id
-)
-
-  (
-    let
-      binPath = lib.makeBinPath [
-        bc
-        coreutils
-        gawk
-        gnused
-        gnugrep
-        which
-      ];
-
-    in
-    stdenv.mkDerivation rec {
-      pname = "cups-filters";
-      version = "2.0.1";
-
-      src = fetchFromGitHub {
-        owner = "OpenPrinting";
-        repo = "cups-filters";
-        rev = version;
-        hash = "sha256-bLOl64bdeZ10JLcQ7GbU+VffJu3Lzo0ves7O7GQIOWY=";
-      };
-
-      strictDeps = true;
-
-      nativeBuildInputs = [
-        autoreconfHook
-        cups
-        glib
-        makeWrapper
-        pkg-config
-      ];
-
-      buildInputs = [
-        cups
-        ghostscript
-        libcupsfilters
-        libppd
-        mupdf
-      ];
-
-      configureFlags = [
-        "--with-mutool-path=${mupdf}/bin/mutool"
-        "--with-gs-path=${ghostscript}/bin/gs"
-        "--with-ippfind-path=${cups}/bin/ippfind"
-        "--with-shell=${stdenv.shell}"
-        "--localstatedir=/var"
-        "--sysconfdir=/etc"
-      ];
-
-      makeFlags = [
-        "CUPS_SERVERBIN=$(out)/lib/cups"
-        "CUPS_DATADIR=$(out)/share/cups"
-        "CUPS_SERVERROOT=$(out)/etc/cups"
-      ];
-
-      # https://github.com/OpenPrinting/cups-filters/issues/512
-      env.NIX_CFLAGS_COMPILE = "-std=c++17";
-
-      postConfigure = ''
-        # Ensure that bannertopdf can find the PDF templates in
-        # $out. (By default, it assumes that cups and cups-filters are
-        # installed in the same prefix.)
-        substituteInPlace config.h --replace ${cups.out}/share/cups/data $out/share/cups/data
-
-        # Ensure that gstoraster can find gs in $PATH.
-        substituteInPlace filter/gstoraster.c --replace execve execvpe
-
-        # Patch shebangs of generated build scripts
-        patchShebangs filter
-      '';
-
-      postInstall = ''
-        for i in $out/lib/cups/filter/*; do
-          wrapProgram "$i" --prefix PATH ':' ${binPath}
-        done
-      '';
-
-      enableParallelBuilding = true;
-      doCheck = true;
-
-      meta = {
-        homepage = "http://www.linuxfoundation.org/collaborate/workgroups/openprinting/cups-filters";
-        description = "Backends, filters, and other software that was once part of the core CUPS distribution but is no longer maintained by Apple Inc";
-        license = lib.licenses.gpl2Plus;
-        platforms = lib.platforms.linux;
-      };
-    }
-  )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d91bd0710c74..01f167d8db79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15312,8 +15312,6 @@ with pkgs;
 
   cups = callPackage ../misc/cups { };
 
-  cups-filters = callPackage ../misc/cups/filters.nix { };
-
   foomatic-db-ppds-withNonfreeDb = callPackage ../by-name/fo/foomatic-db-ppds/package.nix {
     withNonfreeDb = true;
   };
