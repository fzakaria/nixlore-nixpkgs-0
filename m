From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] various: migrate to pkgs/by-name (part 3)
Date: Sun, 18 Oct 2026 19:06:16 +0000
Message-ID: <575712.patch.ba6391671bc5@nixpkgs.nixlore.dev>
In-Reply-To: <575712@nixpkgs.nixlore.dev>
References: <575712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575712/commits/ba6391671bc51c71c3fb4a6e63ceb23f42f54094
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/gnvim/default.nix          |  55 ----
 .../networking/cluster/cni/default.nix        |  42 ---
 pkgs/by-name/al/allegro4/encoding.patch       |  10 +
 .../allegro4/nix-unstable-sandbox-fix.patch   |  13 +
 pkgs/by-name/al/allegro4/package.nix          |  78 ++++++
 pkgs/by-name/au/autoconf/package.nix          |  80 ++++++
 pkgs/by-name/cn/cni/package.nix               |  42 +++
 pkgs/by-name/ct/ctags/package.nix             |  49 ++++
 pkgs/by-name/ct/ctags/unused-collision.patch  | 246 ++++++++++++++++++
 pkgs/by-name/fl/flex/package.nix              |  82 ++++++
 pkgs/by-name/ga/gauche/package.nix            |  77 ++++++
 pkgs/by-name/gn/gnvim-unwrapped/package.nix   |  55 ++++
 pkgs/by-name/ja/janet/package.nix             |  78 ++++++
 pkgs/by-name/ko/kotlin/package.nix            |  53 ++++
 pkgs/by-name/ku/kustomize/package.nix         |  72 +++++
 pkgs/by-name/li/libwpe/package.nix            |  41 +++
 pkgs/by-name/li/libxmlxx/package.nix          |  57 ++++
 pkgs/by-name/ms/mspds/bsl430.patch            |  51 ++++
 pkgs/by-name/ms/mspds/package.nix             |  78 ++++++
 pkgs/by-name/ms/mssql_jdbc/package.nix        |  32 +++
 pkgs/by-name/ng/ngtcp2/package.nix            |  71 +++++
 pkgs/by-name/op/opam/opam-shebangs.patch      | 130 +++++++++
 pkgs/by-name/op/opam/package.nix              |  75 ++++++
 pkgs/by-name/ra/rakudo/package.nix            |  53 ++++
 .../ra/rakudo/rakudo-plain-wrapper.patch      |  13 +
 pkgs/by-name/wa/wayland/package.nix           | 124 +++++++++
 pkgs/development/compilers/kotlin/default.nix |  53 ----
 .../interpreters/gauche/default.nix           |  77 ------
 .../interpreters/janet/default.nix            |  78 ------
 .../interpreters/rakudo/default.nix           |  53 ----
 .../rakudo/rakudo-plain-wrapper.patch         |  13 -
 .../development/libraries/allegro/default.nix |  78 ------
 .../libraries/allegro/encoding.patch          |  10 -
 .../allegro/nix-unstable-sandbox-fix.patch    |  13 -
 pkgs/development/libraries/libwpe/default.nix |  41 ---
 .../libraries/libxmlxx/default.nix            |  57 ----
 pkgs/development/libraries/ngtcp2/default.nix |  71 -----
 .../development/libraries/wayland/default.nix | 124 ---------
 .../misc/msp430/mspds/bsl430.patch            |  51 ----
 .../development/misc/msp430/mspds/default.nix |  78 ------
 pkgs/development/tools/kustomize/default.nix  |  72 -----
 .../tools/misc/autoconf/default.nix           |  80 ------
 pkgs/development/tools/misc/ctags/default.nix |  49 ----
 .../tools/misc/ctags/unused-collision.patch   | 246 ------------------
 pkgs/development/tools/ocaml/opam/default.nix |  75 ------
 .../tools/ocaml/opam/opam-shebangs.patch      | 130 ---------
 .../tools/parsing/flex/default.nix            |  82 ------
 pkgs/servers/sql/mssql/jdbc/default.nix       |  32 ---
 pkgs/top-level/all-packages.nix               |  26 --
 49 files changed, 1660 insertions(+), 1686 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/gnvim/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/cni/default.nix
 create mode 100644 pkgs/by-name/al/allegro4/encoding.patch
 create mode 100644 pkgs/by-name/al/allegro4/nix-unstable-sandbox-fix.patch
 create mode 100644 pkgs/by-name/al/allegro4/package.nix
 create mode 100644 pkgs/by-name/au/autoconf/package.nix
 create mode 100644 pkgs/by-name/cn/cni/package.nix
 create mode 100644 pkgs/by-name/ct/ctags/package.nix
 create mode 100644 pkgs/by-name/ct/ctags/unused-collision.patch
 create mode 100644 pkgs/by-name/fl/flex/package.nix
 create mode 100644 pkgs/by-name/ga/gauche/package.nix
 create mode 100644 pkgs/by-name/gn/gnvim-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ja/janet/package.nix
 create mode 100644 pkgs/by-name/ko/kotlin/package.nix
 create mode 100644 pkgs/by-name/ku/kustomize/package.nix
 create mode 100644 pkgs/by-name/li/libwpe/package.nix
 create mode 100644 pkgs/by-name/li/libxmlxx/package.nix
 create mode 100644 pkgs/by-name/ms/mspds/bsl430.patch
 create mode 100644 pkgs/by-name/ms/mspds/package.nix
 create mode 100644 pkgs/by-name/ms/mssql_jdbc/package.nix
 create mode 100644 pkgs/by-name/ng/ngtcp2/package.nix
 create mode 100644 pkgs/by-name/op/opam/opam-shebangs.patch
 create mode 100644 pkgs/by-name/op/opam/package.nix
 create mode 100644 pkgs/by-name/ra/rakudo/package.nix
 create mode 100644 pkgs/by-name/ra/rakudo/rakudo-plain-wrapper.patch
 create mode 100644 pkgs/by-name/wa/wayland/package.nix
 delete mode 100644 pkgs/development/compilers/kotlin/default.nix
 delete mode 100644 pkgs/development/interpreters/gauche/default.nix
 delete mode 100644 pkgs/development/interpreters/janet/default.nix
 delete mode 100644 pkgs/development/interpreters/rakudo/default.nix
 delete mode 100644 pkgs/development/interpreters/rakudo/rakudo-plain-wrapper.patch
 delete mode 100644 pkgs/development/libraries/allegro/default.nix
 delete mode 100644 pkgs/development/libraries/allegro/encoding.patch
 delete mode 100644 pkgs/development/libraries/allegro/nix-unstable-sandbox-fix.patch
 delete mode 100644 pkgs/development/libraries/libwpe/default.nix
 delete mode 100644 pkgs/development/libraries/libxmlxx/default.nix
 delete mode 100644 pkgs/development/libraries/ngtcp2/default.nix
 delete mode 100644 pkgs/development/libraries/wayland/default.nix
 delete mode 100644 pkgs/development/misc/msp430/mspds/bsl430.patch
 delete mode 100644 pkgs/development/misc/msp430/mspds/default.nix
 delete mode 100644 pkgs/development/tools/kustomize/default.nix
 delete mode 100644 pkgs/development/tools/misc/autoconf/default.nix
 delete mode 100644 pkgs/development/tools/misc/ctags/default.nix
 delete mode 100644 pkgs/development/tools/misc/ctags/unused-collision.patch
 delete mode 100644 pkgs/development/tools/ocaml/opam/default.nix
 delete mode 100644 pkgs/development/tools/ocaml/opam/opam-shebangs.patch
 delete mode 100644 pkgs/development/tools/parsing/flex/default.nix
 delete mode 100644 pkgs/servers/sql/mssql/jdbc/default.nix

diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
deleted file mode 100644
index 17228c698566..000000000000
--- a/pkgs/applications/editors/neovim/gnvim/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  glib,
-  gtk4,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "gnvim-unwrapped";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "vhakulinen";
-    repo = "gnvim";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-VyyHlyMW/9zYECobQwngFARQYqcoXmopyCHUwHolXfo=";
-  };
-
-  cargoHash = "sha256-+i4fFiuNmc2+aFyOW2FxRZXINN1XF0nDJVsFYnIHI24=";
-
-  nativeBuildInputs = [
-    pkg-config
-    # for the `glib-compile-resources` command
-    glib
-  ];
-  buildInputs = [
-    glib
-    gtk4
-  ];
-
-  # The default build script tries to get the version through Git, so we
-  # replace it
-  postPatch = ''
-    # Install the binary ourselves, since the Makefile doesn't have the path
-    # containing the target architecture
-    sed -e "/target\/release/d" -i Makefile
-  '';
-
-  postInstall = ''
-    make install PREFIX="${placeholder "out"}"
-  '';
-
-  # GTK fails to initialize
-  doCheck = false;
-
-  meta = {
-    description = "GUI for neovim, without any web bloat";
-    mainProgram = "gnvim";
-    homepage = "https://github.com/vhakulinen/gnvim";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/applications/networking/cluster/cni/default.nix b/pkgs/applications/networking/cluster/cni/default.nix
deleted file mode 100644
index 72b18eea7a05..000000000000
--- a/pkgs/applications/networking/cluster/cni/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-}:
-
-buildGoModule rec {
-  pname = "cni";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "containernetworking";
-    repo = "cni";
-    rev = "v${version}";
-    hash = "sha256-FOUoW15aRzdwOnEfNf73tlpssJOoR+/DLOuzCTDGgpY=";
-  };
-
-  vendorHash = "sha256-nJafpp2U7Mld6d2mRUF2I/Ns9rZ+FWONj7BGfAqmEv8=";
-
-  subPackages = [
-    "./cnitool"
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Container Network Interface - networking for Linux containers";
-    mainProgram = "cnitool";
-    license = lib.licenses.asl20;
-    homepage = "https://github.com/containernetworking/cni";
-    maintainers = with lib.maintainers; [
-      vdemeester
-    ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-}
diff --git a/pkgs/by-name/al/allegro4/encoding.patch b/pkgs/by-name/al/allegro4/encoding.patch
new file mode 100644
index 000000000000..1dca94752801
--- /dev/null
+++ b/pkgs/by-name/al/allegro4/encoding.patch
@@ -0,0 +1,10 @@
+--- allegro-4.4.3/docs/src/allegro._tx.orig     2019-02-02 20:28:46.000000000 +0100
++++ allegro-4.4.3/docs/src/allegro._tx  2019-11-04 11:12:39.352699777 +0100
+@@ -23,6 +23,7 @@
+ @man_shortdesc_force1=allegro
+ @man_shortdesc_force2=Allegro game programming library.
+ @$\input texinfo
++@$@documentencoding ISO-8859-1
+ @$@setfilename allegro.inf
+ @$@settitle Allegro Manual
+ @$@setchapternewpage odd
\ No newline at end of file
diff --git a/pkgs/by-name/al/allegro4/nix-unstable-sandbox-fix.patch b/pkgs/by-name/al/allegro4/nix-unstable-sandbox-fix.patch
new file mode 100644
index 000000000000..a227cea1ce7b
--- /dev/null
+++ b/pkgs/by-name/al/allegro4/nix-unstable-sandbox-fix.patch
@@ -0,0 +1,13 @@
+diff --git a/docs/CMakeLists.txt b/docs/CMakeLists.txt
+index 32ed053..73ba87f 100644
+--- a/docs/CMakeLists.txt
++++ b/docs/CMakeLists.txt
+@@ -72,7 +72,7 @@ foreach(page ${DOC_SRCS})
+     string(REPLACE "._tx" "" basename ${basename})
+ 
+     set(page ${CMAKE_CURRENT_SOURCE_DIR}/${page})
+-    if(${page} MATCHES "/build/")
++    if(${page} MATCHES ".+/build/")
+         set(txt_out ${CMAKE_CURRENT_BINARY_DIR}/build/${basename}.txt)
+         set(html_out ${CMAKE_CURRENT_BINARY_DIR}/build/${basename}.html)
+     else()
diff --git a/pkgs/by-name/al/allegro4/package.nix b/pkgs/by-name/al/allegro4/package.nix
new file mode 100644
index 000000000000..021299064f12
--- /dev/null
+++ b/pkgs/by-name/al/allegro4/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  texinfo,
+  libxext,
+  xorgproto,
+  libx11,
+  libxpm,
+  libxt,
+  libxcursor,
+  alsa-lib,
+  cmake,
+  pkg-config,
+  zlib,
+  libpng,
+  libvorbis,
+  libxxf86dga,
+  libxxf86misc,
+  libxxf86vm,
+  openal,
+  libGLU,
+  libGL,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "allegro";
+  version = "4.4.3.1";
+
+  src = fetchurl {
+    url = "https://github.com/liballeg/allegro5/releases/download/${version}/allegro-${version}.tar.gz";
+    hash = "sha256-7BnbyaAhJEWCtIGbNYPuWUtQFB+fz2lEpO2Aacv41NQ=";
+  };
+
+  patches = [
+    ./nix-unstable-sandbox-fix.patch
+    ./encoding.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    texinfo
+    libxext
+    xorgproto
+    libx11
+    libxpm
+    libxt
+    libxcursor
+    alsa-lib
+    zlib
+    libpng
+    libvorbis
+    libxxf86dga
+    libxxf86misc
+    libxxf86vm
+    openal
+    libGLU
+    libGL
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  cmakeFlags = [
+    "-DCMAKE_SKIP_RPATH=ON"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+  ];
+
+  meta = {
+    description = "Game programming library";
+    homepage = "https://liballeg.org/";
+    license = lib.licenses.giftware;
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/au/autoconf/package.nix b/pkgs/by-name/au/autoconf/package.nix
new file mode 100644
index 000000000000..c311d32ac713
--- /dev/null
+++ b/pkgs/by-name/au/autoconf/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  m4,
+  perl,
+  texinfo,
+}:
+
+# Note: this package is used for bootstrapping fetchurl, and thus
+# cannot use fetchpatch! All mutable patches (generated by GitHub or
+# cgit) that are needed here should be included directly in Nixpkgs as
+# files.
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "autoconf";
+  version = "2.73";
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnu/autoconf/autoconf-${finalAttrs.version}.tar.xz";
+    hash = "sha256-n9ZyschCX6wvpn+gR3uZCYcmi5D/NtXwFtrle+DWtS4=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    m4
+    perl
+    texinfo
+  ];
+  buildInputs = [ m4 ];
+  postBuild = "
+    make html
+  ";
+
+  postInstall = "
+    make install-html
+  ";
+
+  # Work around a known issue in Cygwin.  See
+  # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
+  # details.
+  # There are many test failures on `i386-pc-solaris2.11'.
+  doCheck = ((!stdenv.hostPlatform.isCygwin) && (!stdenv.hostPlatform.isSunOS));
+
+  # Don't fixup "#! /bin/sh" in Autoconf, otherwise it will use the
+  # "fixed" path in generated files!
+  dontPatchShebangs = true;
+
+  enableParallelBuilding = true;
+
+  # Make the Autotest test suite run in parallel.
+  preCheck = ''
+    export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://www.gnu.org/software/autoconf/";
+    description = "Part of the GNU Build System";
+
+    longDescription = ''
+      GNU Autoconf is an extensible package of M4 macros that produce
+      shell scripts to automatically configure software source code
+      packages.  These scripts can adapt the packages to many kinds of
+      UNIX-like systems without manual user intervention.  Autoconf
+      creates a configuration script for a package from a template
+      file that lists the operating system features that the package
+      can use, in the form of M4 macro calls.
+    '';
+
+    license = lib.licenses.gpl3Plus;
+
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/cn/cni/package.nix b/pkgs/by-name/cn/cni/package.nix
new file mode 100644
index 000000000000..72b18eea7a05
--- /dev/null
+++ b/pkgs/by-name/cn/cni/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "cni";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "containernetworking";
+    repo = "cni";
+    rev = "v${version}";
+    hash = "sha256-FOUoW15aRzdwOnEfNf73tlpssJOoR+/DLOuzCTDGgpY=";
+  };
+
+  vendorHash = "sha256-nJafpp2U7Mld6d2mRUF2I/Ns9rZ+FWONj7BGfAqmEv8=";
+
+  subPackages = [
+    "./cnitool"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Container Network Interface - networking for Linux containers";
+    mainProgram = "cnitool";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/containernetworking/cni";
+    maintainers = with lib.maintainers; [
+      vdemeester
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+}
diff --git a/pkgs/by-name/ct/ctags/package.nix b/pkgs/by-name/ct/ctags/package.nix
new file mode 100644
index 000000000000..445cb77b1931
--- /dev/null
+++ b/pkgs/by-name/ct/ctags/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchsvn,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ctags";
+  version = "816";
+
+  src = fetchsvn {
+    url = "https://svn.code.sf.net/p/ctags/code/trunk";
+    rev = version;
+    sha256 = "0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  # don't use $T(E)MP which is set to the build directory
+  configureFlags = [ "--enable-tmpdir=/tmp" ];
+
+  patches = [
+    # Library defines an `__unused__` which is a reserved name, and may
+    # conflict with the standard library definition. One such conflict is with
+    # macOS headers.
+    ./unused-collision.patch
+  ];
+
+  meta = {
+    description = "Tool for fast source code browsing (exuberant ctags)";
+    mainProgram = "ctags";
+    longDescription = ''
+      Ctags generates an index (or tag) file of language objects found
+      in source files that allows these items to be quickly and easily
+      located by a text editor or other utility.  A tag signifies a
+      language object for which an index entry is available (or,
+      alternatively, the index entry created for that object).  Many
+      programming languages are supported.
+    '';
+    homepage = "https://ctags.sourceforge.net/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+
+    # So that Exuberant ctags is preferred over emacs's ctags
+    priority = 1;
+  };
+
+}
diff --git a/pkgs/by-name/ct/ctags/unused-collision.patch b/pkgs/by-name/ct/ctags/unused-collision.patch
new file mode 100644
index 000000000000..595f67a01b5a
--- /dev/null
+++ b/pkgs/by-name/ct/ctags/unused-collision.patch
@@ -0,0 +1,246 @@
+--- a/c.c	(revision 816)
++++ b/c.c	(working copy)
+@@ -619,7 +619,7 @@
+ 	return name;
+ }
+ 
+-static void __unused__ pt (tokenInfo *const token)
++static void UNUSED pt (tokenInfo *const token)
+ {
+ 	if (isType (token, TOKEN_NAME))
+ 		printf ("type: %-12s: %-13s   line: %lu\n",
+@@ -634,7 +634,7 @@
+ 			tokenString (token->type), token->lineNumber);
+ }
+ 
+-static void __unused__ ps (statementInfo *const st)
++static void UNUSED ps (statementInfo *const st)
+ {
+ 	unsigned int i;
+ 	printf ("scope: %s   decl: %s   gotName: %s   gotParenName: %s\n",
+--- a/eiffel.c	(revision 816)
++++ b/eiffel.c	(working copy)
+@@ -807,7 +807,7 @@
+ 
+ static boolean parseType (tokenInfo *const token);
+ 
+-static void parseGeneric (tokenInfo *const token, boolean declaration __unused__)
++static void parseGeneric (tokenInfo *const token, boolean declaration UNUSED)
+ {
+ 	unsigned int depth = 0;
+ #ifdef TYPE_REFERENCE_TOOL
+--- a/general.h	(revision 816)
++++ b/general.h	(working copy)
+@@ -57,10 +57,10 @@
+  *  to prevent warnings about unused variables.
+  */
+ #if (__GNUC__ > 2  ||  (__GNUC__ == 2  &&  __GNUC_MINOR__ >= 7)) && !defined (__GNUG__)
+-# define __unused__  __attribute__((unused))
++# define UNUSED  __attribute__((unused))
+ # define __printf__(s,f)  __attribute__((format (printf, s, f)))
+ #else
+-# define __unused__
++# define UNUSED
+ # define __printf__(s,f)
+ #endif
+ 
+--- a/lregex.c	(revision 816)
++++ b/lregex.c	(working copy)
+@@ -538,11 +538,11 @@
+ #endif  /* HAVE_REGEX */
+ 
+ extern void addTagRegex (
+-		const langType language __unused__,
+-		const char* const regex __unused__,
+-		const char* const name __unused__,
+-		const char* const kinds __unused__,
+-		const char* const flags __unused__)
++		const langType language UNUSED,
++		const char* const regex UNUSED,
++		const char* const name UNUSED,
++		const char* const kinds UNUSED,
++		const char* const flags UNUSED)
+ {
+ #ifdef HAVE_REGEX
+ 	Assert (regex != NULL);
+@@ -564,10 +564,10 @@
+ }
+ 
+ extern void addCallbackRegex (
+-		const langType language __unused__,
+-		const char* const regex __unused__,
+-		const char* const flags __unused__,
+-		const regexCallback callback __unused__)
++		const langType language UNUSED,
++		const char* const regex UNUSED,
++		const char* const flags UNUSED,
++		const regexCallback callback UNUSED)
+ {
+ #ifdef HAVE_REGEX
+ 	Assert (regex != NULL);
+@@ -581,7 +581,7 @@
+ }
+ 
+ extern void addLanguageRegex (
+-		const langType language __unused__, const char* const regex __unused__)
++		const langType language UNUSED, const char* const regex UNUSED)
+ {
+ #ifdef HAVE_REGEX
+ 	if (! regexBroken)
+@@ -602,7 +602,7 @@
+ */
+ 
+ extern boolean processRegexOption (const char *const option,
+-								   const char *const parameter __unused__)
++								   const char *const parameter UNUSED)
+ {
+ 	boolean handled = FALSE;
+ 	const char* const dash = strchr (option, '-');
+@@ -624,7 +624,7 @@
+ 	return handled;
+ }
+ 
+-extern void disableRegexKinds (const langType language __unused__)
++extern void disableRegexKinds (const langType language UNUSED)
+ {
+ #ifdef HAVE_REGEX
+ 	if (language <= SetUpper  &&  Sets [language].count > 0)
+@@ -639,8 +639,8 @@
+ }
+ 
+ extern boolean enableRegexKind (
+-		const langType language __unused__,
+-		const int kind __unused__, const boolean mode __unused__)
++		const langType language UNUSED,
++		const int kind UNUSED, const boolean mode UNUSED)
+ {
+ 	boolean result = FALSE;
+ #ifdef HAVE_REGEX
+@@ -660,7 +660,7 @@
+ 	return result;
+ }
+ 
+-extern void printRegexKinds (const langType language __unused__, boolean indent __unused__)
++extern void printRegexKinds (const langType language UNUSED, boolean indent UNUSED)
+ {
+ #ifdef HAVE_REGEX
+ 	if (language <= SetUpper  &&  Sets [language].count > 0)
+--- a/lua.c	(revision 816)
++++ b/lua.c	(working copy)
+@@ -37,7 +37,7 @@
+ */
+ 
+ /* for debugging purposes */
+-static void __unused__ print_string (char *p, char *q)
++static void UNUSED print_string (char *p, char *q)
+ {
+ 	for ( ; p != q; p++)
+ 		fprintf (errout, "%c", *p);
+--- a/main.c	(revision 816)
++++ b/main.c	(working copy)
+@@ -522,7 +522,7 @@
+  *		Start up code
+  */
+ 
+-extern int main (int __unused__ argc, char **argv)
++extern int main (int UNUSED argc, char **argv)
+ {
+ 	cookedArgs *args;
+ #ifdef VMS
+--- a/options.c	(revision 816)
++++ b/options.c	(working copy)
+@@ -730,7 +730,7 @@
+ }
+ 
+ static void processExcludeOption (
+-		const char *const option __unused__, const char *const parameter)
++		const char *const option UNUSED, const char *const parameter)
+ {
+ 	const char *const fileName = parameter + 1;
+ 	if (parameter [0] == '\0')
+@@ -867,7 +867,7 @@
+ }
+ 
+ static void processFilterTerminatorOption (
+-		const char *const option __unused__, const char *const parameter)
++		const char *const option UNUSED, const char *const parameter)
+ {
+ 	freeString (&Option.filterTerminator);
+ 	Option.filterTerminator = stringCopy (parameter);
+@@ -930,8 +930,8 @@
+ }
+ 
+ static void processHelpOption (
+-		const char *const option __unused__,
+-		const char *const parameter __unused__)
++		const char *const option UNUSED,
++		const char *const parameter UNUSED)
+ {
+ 	printProgramIdentification ();
+ 	putchar ('\n');
+@@ -1139,8 +1139,8 @@
+ }
+ 
+ static void processLicenseOption (
+-		const char *const option __unused__,
+-		const char *const parameter __unused__)
++		const char *const option UNUSED,
++		const char *const parameter UNUSED)
+ {
+ 	printProgramIdentification ();
+ 	puts ("");
+@@ -1166,8 +1166,8 @@
+ }
+ 
+ static void processListMapsOption (
+-		const char *const __unused__ option,
+-		const char *const __unused__ parameter)
++		const char *const UNUSED option,
++		const char *const UNUSED parameter)
+ {
+ 	if (parameter [0] == '\0' || strcasecmp (parameter, "all") == 0)
+ 	    printLanguageMaps (LANG_AUTO);
+@@ -1183,8 +1183,8 @@
+ }
+ 
+ static void processListLanguagesOption (
+-		const char *const option __unused__,
+-		const char *const parameter __unused__)
++		const char *const option UNUSED,
++		const char *const parameter UNUSED)
+ {
+ 	printLanguageList ();
+ 	exit (0);
+@@ -1358,8 +1358,8 @@
+ }
+ 
+ static void processVersionOption (
+-		const char *const option __unused__,
+-		const char *const parameter __unused__)
++		const char *const option UNUSED,
++		const char *const parameter UNUSED)
+ {
+ 	printProgramIdentification ();
+ 	exit (0);
+--- a/parse.c	(revision 816)
++++ b/parse.c	(working copy)
+@@ -376,7 +376,7 @@
+ */
+ 
+ extern void processLanguageDefineOption (
+-		const char *const option, const char *const parameter __unused__)
++		const char *const option, const char *const parameter UNUSED)
+ {
+ #ifdef HAVE_REGEX
+ 	if (parameter [0] == '\0')
+--- a/routines.c	(revision 816)
++++ b/routines.c	(working copy)
+@@ -526,7 +526,7 @@
+ 
+ #if ! defined (HAVE_STAT_ST_INO)
+ 
+-static void canonicalizePath (char *const path __unused__)
++static void canonicalizePath (char *const path UNUSED)
+ {
+ #if defined (MSDOS_STYLE_PATH)
+ 	char *p;
diff --git a/pkgs/by-name/fl/flex/package.nix b/pkgs/by-name/fl/flex/package.nix
new file mode 100644
index 000000000000..420322fa2e3e
--- /dev/null
+++ b/pkgs/by-name/fl/flex/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchurl,
+  bison,
+  m4,
+  autoreconfHook,
+  help2man,
+}:
+
+# Avoid 'fetchpatch' to allow 'flex' to be used as a possible 'gcc'
+# dependency during bootstrap. Useful when gcc is built from snapshot
+# or from a git tree (flex lexers are not pre-generated there).
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flex";
+  version = "2.6.4";
+
+  src = fetchurl {
+    url = "https://github.com/westes/flex/releases/download/v${finalAttrs.version}/flex-${finalAttrs.version}.tar.gz";
+    hash = "sha256-6HquAyvwfCb4WsDtMlCZjDdiHZX4vXSLMfFbM8Re6ZU=";
+  };
+
+  patches = [
+    (fetchurl {
+      # Also upstream, will be part of 2.6.5
+      # https://github.com/westes/flex/commit/24fd0551333e
+      name = "glibc-2.26.patch";
+      url = "https://raw.githubusercontent.com/lede-project/source/0fb14a2b1ab2f82ce63f4437b062229d73d90516/tools/flex/patches/200-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch";
+      hash = "sha256-eSDA0hIIfQbXx0DP1dTQU2uIqBxIXjbB6O+E134g91Y=";
+    })
+    (fetchurl {
+      name = "gcc-15.patch";
+      url = "https://github.com/westes/flex/commit/bf254c75b1e0d2641ebbd7fc85fb183f36a62ea7.patch";
+      hash = "sha256-Bnv23M2K1Qf7pEaEz0ueSNzTCdjMTDiMm+H7JaxUISs=";
+    })
+  ];
+
+  postPatch = ''
+    patchShebangs tests
+  ''
+  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+    substituteInPlace Makefile.in --replace-fail "tests" " "
+
+    substituteInPlace doc/Makefile.am --replace-fail 'flex.1: $(top_srcdir)/configure.ac' 'flex.1: '
+  '';
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    autoreconfHook
+    help2man
+  ];
+  buildInputs = [ bison ];
+  propagatedBuildInputs = [ m4 ];
+
+  strictDeps = true;
+
+  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    export ac_cv_func_malloc_0_nonnull=yes
+    export ac_cv_func_realloc_0_nonnull=yes
+  '';
+
+  postConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isCygwin) ''
+    sed -i Makefile -e 's/-no-undefined//;'
+  '';
+
+  dontDisableStatic = stdenv.buildPlatform != stdenv.hostPlatform;
+
+  postInstall = ''
+    ln -s $out/bin/flex $out/bin/lex
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/westes/flex";
+    description = "Fast lexical analyser generator";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ga/gauche/package.nix b/pkgs/by-name/ga/gauche/package.nix
new file mode 100644
index 000000000000..67009cff1076
--- /dev/null
+++ b/pkgs/by-name/ga/gauche/package.nix
@@ -0,0 +1,77 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  gaucheBootstrap,
+  pkg-config,
+  texinfo,
+  libiconv,
+  gdbm,
+  openssl,
+  zlib,
+  mbedtls,
+  cacert,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gauche";
+  version = "0.9.15";
+
+  src = fetchFromGitHub {
+    owner = "shirok";
+    repo = "gauche";
+    rev = "release${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-M2vZqTMkob+WxUnCo4NDxS4pCVNleVBqkiiRp9nG/KA=";
+  };
+
+  nativeBuildInputs = [
+    gaucheBootstrap
+    pkg-config
+    texinfo
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libiconv
+    gdbm
+    openssl
+    zlib
+    mbedtls
+    cacert
+  ];
+
+  autoreconfPhase = ''
+    ./DIST gen
+  '';
+
+  postPatch = ''
+    substituteInPlace ext/package-templates/configure \
+      --replace "#!/usr/bin/env gosh" "#!$out/bin/gosh"
+    patchShebangs .
+  '';
+
+  configureFlags = [
+    "--with-iconv=${libiconv}"
+    "--with-dbm=gdbm"
+    "--with-zlib=${zlib}"
+    "--with-ca-bundle=${cacert}/etc/ssl/certs/ca-bundle.crt"
+    # TODO: Enable slib
+    #       Current slib in nixpkgs is specialized to Guile
+    # "--with-slib=${slibGuile}/lib/slib"
+  ];
+
+  enableParallelBuilding = true;
+
+  # TODO: Fix tests that fail in sandbox build
+  doCheck = false;
+
+  meta = {
+    description = "R7RS Scheme scripting engine";
+    homepage = "https://practical-scheme.net/gauche/";
+    mainProgram = "gosh";
+    maintainers = with lib.maintainers; [ mnacamura ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/gn/gnvim-unwrapped/package.nix b/pkgs/by-name/gn/gnvim-unwrapped/package.nix
new file mode 100644
index 000000000000..17228c698566
--- /dev/null
+++ b/pkgs/by-name/gn/gnvim-unwrapped/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  glib,
+  gtk4,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gnvim-unwrapped";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "vhakulinen";
+    repo = "gnvim";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VyyHlyMW/9zYECobQwngFARQYqcoXmopyCHUwHolXfo=";
+  };
+
+  cargoHash = "sha256-+i4fFiuNmc2+aFyOW2FxRZXINN1XF0nDJVsFYnIHI24=";
+
+  nativeBuildInputs = [
+    pkg-config
+    # for the `glib-compile-resources` command
+    glib
+  ];
+  buildInputs = [
+    glib
+    gtk4
+  ];
+
+  # The default build script tries to get the version through Git, so we
+  # replace it
+  postPatch = ''
+    # Install the binary ourselves, since the Makefile doesn't have the path
+    # containing the target architecture
+    sed -e "/target\/release/d" -i Makefile
+  '';
+
+  postInstall = ''
+    make install PREFIX="${placeholder "out"}"
+  '';
+
+  # GTK fails to initialize
+  doCheck = false;
+
+  meta = {
+    description = "GUI for neovim, without any web bloat";
+    mainProgram = "gnvim";
+    homepage = "https://github.com/vhakulinen/gnvim";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/ja/janet/package.nix b/pkgs/by-name/ja/janet/package.nix
new file mode 100644
index 000000000000..7426b92f3151
--- /dev/null
+++ b/pkgs/by-name/ja/janet/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  nix-update-script,
+  pkgsBuildBuild,
+  runCommand,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "janet";
+  version = "1.41.2";
+
+  src = fetchFromGitHub {
+    owner = "janet-lang";
+    repo = "janet";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-sNRhcGG8JysmPHHXeRkYCt7qA75U6flptUEWWun+rDs=";
+  };
+
+  postPatch = ''
+    substituteInPlace janet.1 \
+      --replace /usr/local/ $out/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # error: Socket is not connected
+    substituteInPlace meson.build \
+      --replace "'test/suite-ev.janet'," ""
+  '';
+
+  depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  mesonBuildType = "release";
+  mesonFlags = [ "-Dgit_hash=release" ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/janet -e '(+ 1 2 3)'
+  '';
+
+  passthru = {
+    tests.run =
+      runCommand "janet-test-run"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          echo "(+ 1 2 3)" | janet | tail -n 1 > arithmeticTest.txt;
+          diff -U3 --color=auto <(cat arithmeticTest.txt) <(echo "6");
+
+          echo "(print \"Hello, World!\")" | janet | tail -n 2 > ioTest.txt;
+          diff -U3 --color=auto <(cat ioTest.txt) <(echo -e "Hello, World!\nnil");
+
+          touch $out;
+        '';
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Janet programming language";
+    mainProgram = "janet";
+    homepage = "https://janet-lang.org/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ko/kotlin/package.nix b/pkgs/by-name/ko/kotlin/package.nix
new file mode 100644
index 000000000000..c2fcba3b7b16
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jre,
+  unzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kotlin";
+  version = "2.4.20";
+
+  src = fetchurl {
+    url = "https://github.com/JetBrains/kotlin/releases/download/v${finalAttrs.version}/kotlin-compiler-${finalAttrs.version}.zip";
+    sha256 = "sha256-WenKdMeQTvLBIrEhFJN2c8zOaN6CCmY/DtZsz4eZ4Lc=";
+  };
+
+  propagatedBuildInputs = [ jre ];
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+  ];
+
+  installPhase = ''
+    mkdir -p $out
+    rm "bin/"*.bat
+    mv * $out
+
+    for p in $(ls $out/bin/) ; do
+      wrapProgram $out/bin/$p --prefix PATH ":" ${jre}/bin ;
+    done
+
+    if [ -f $out/LICENSE ]; then
+      install -D $out/LICENSE $out/share/kotlin/LICENSE
+      rm $out/LICENSE
+    fi
+  '';
+
+  meta = {
+    description = "General purpose programming language";
+    longDescription = ''
+      Kotlin is a statically typed language that targets the JVM and JavaScript.
+      It is a general-purpose language intended for industry use.
+      It is developed by a team at JetBrains although it is an OSS language
+      and has external contributors.
+    '';
+    homepage = "https://kotlinlang.org/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SubhrajyotiSen ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ku/kustomize/package.nix b/pkgs/by-name/ku/kustomize/package.nix
new file mode 100644
index 000000000000..a5a7b77c482a
--- /dev/null
+++ b/pkgs/by-name/ku/kustomize/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  kustomize,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "kustomize";
+  version = "5.8.2";
+
+  ldflags =
+    let
+      t = "sigs.k8s.io/kustomize/api/provenance";
+    in
+    [
+      "-s"
+      "-X ${t}.version=v${finalAttrs.version}" # add 'v' prefix to match official releases
+      "-X ${t}.gitCommit=${finalAttrs.src.rev}"
+    ];
+
+  src = fetchFromGitHub {
+    owner = "kubernetes-sigs";
+    repo = "kustomize";
+    rev = "kustomize/v${finalAttrs.version}";
+    hash = "sha256-5+vLnlzGLsiyw221qltrGL562AKeCO8iA9Z7aNyzkCs=";
+  };
+
+  # avoid finding test and development commands
+  modRoot = "kustomize";
+  proxyVendor = true;
+  vendorHash = "sha256-EFNdc2f47Yga9/BSkSE/AraB05mTRgjtwPQ0iP2Nzzs=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd kustomize \
+      --bash <($out/bin/kustomize completion bash) \
+      --fish <($out/bin/kustomize completion fish) \
+      --zsh <($out/bin/kustomize completion zsh)
+  '';
+
+  passthru.tests = {
+    versionCheck = testers.testVersion {
+      command = "${finalAttrs.meta.mainProgram} version";
+      version = "v${finalAttrs.version}";
+      package = kustomize;
+    };
+  };
+
+  meta = {
+    description = "Customization of kubernetes YAML configurations";
+    mainProgram = "kustomize";
+    longDescription = ''
+      kustomize lets you customize raw, template-free YAML files for
+      multiple purposes, leaving the original YAML untouched and usable
+      as is.
+    '';
+    homepage = "https://github.com/kubernetes-sigs/kustomize";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      carlosdagos
+      vdemeester
+      zaninime
+      Chili-Man
+      saschagrunert
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/libwpe/package.nix b/pkgs/by-name/li/libwpe/package.nix
new file mode 100644
index 000000000000..1fedbd2d6ea9
--- /dev/null
+++ b/pkgs/by-name/li/libwpe/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  pkg-config,
+  libxkbcommon,
+  libGL,
+  ninja,
+  libx11,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libwpe";
+  version = "1.16.3";
+
+  src = fetchurl {
+    url = "https://wpewebkit.org/releases/libwpe-${version}.tar.xz";
+    hash = "sha256-yID6jWB7Kqbq3efW1jArE5brw4No/iMy+iDhk8fuFCA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    libGL
+    libx11
+  ];
+
+  meta = {
+    description = "General-purpose library for WPE WebKit";
+    license = lib.licenses.bsd2;
+    homepage = "https://wpewebkit.org";
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/li/libxmlxx/package.nix b/pkgs/by-name/li/libxmlxx/package.nix
new file mode 100644
index 000000000000..ce990ebe0dc2
--- /dev/null
+++ b/pkgs/by-name/li/libxmlxx/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libxml2,
+  glibmm_2_4,
+  perl,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libxml++";
+  version = "2.40.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/libxml++/${lib.versions.majorMinor version}/libxml++-${version}.tar.xz";
+    hash = "sha256-StSr3TJYh09hwuKkHQjpkwZ3l20wNlPNFnDT6fNUY+k=";
+  };
+
+  configureFlags = [
+    # remove if library is updated
+    "CXXFLAGS=-std=c++11"
+  ];
+
+  outputs = [
+    "out"
+    "devdoc"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+
+  propagatedBuildInputs = [
+    libxml2
+    glibmm_2_4
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "libxmlxx";
+      packageName = "libxml++";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    homepage = "https://libxmlplusplus.sourceforge.net/";
+    description = "C++ wrapper for the libxml2 XML parser library";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/ms/mspds/bsl430.patch b/pkgs/by-name/ms/mspds/bsl430.patch
new file mode 100644
index 000000000000..6c57fb040e26
--- /dev/null
+++ b/pkgs/by-name/ms/mspds/bsl430.patch
@@ -0,0 +1,51 @@
+diff -ruN a/Makefile b/Makefile
+--- a/Makefile	2020-06-03 16:10:18.000000000 -0700
++++ b/Makefile	2020-07-21 18:03:12.464121056 -0700
+@@ -42,7 +42,7 @@
+ 
+ PLATFORM := $(shell uname -s)
+ ifeq ($(PLATFORM),Linux)
+-	CXX:= g++
++	CXX?= g++
+ 	
+ 	STATICOUTPUT := linux64
+ 
+@@ -68,7 +68,7 @@
+ 
+ 	HIDOBJ := $(LIBTHIRD)/hid-libusb.o
+ else
+-	CXX:= clang++
++	CXX?= clang++
+ 
+ 	OUTPUT := libmsp430.dylib
+ 	STATICOUTPUT := mac64
+@@ -134,7 +134,7 @@
+ 	$(CXX) -c -o $@ $< $(USE_PCH) $(CXXFLAGS) $(INCLUDES) $(DEFINES)
+ 
+ $(BSLLIB):
+-	$(MAKE) -C ./ThirdParty/BSL430_DLL
++	$(MAKE) -C ./ThirdParty/BSL430_DLL OUTPUT=../../$(BSLLIB)
+ 
+ install:
+ 	cp $(OUTPUT) /usr/local/lib/
+diff -ruN a/ThirdParty/BSL430_DLL/Makefile b/ThirdParty/BSL430_DLL/Makefile
+--- a/ThirdParty/BSL430_DLL/Makefile	2019-11-18 13:16:00.000000000 -0800
++++ b/ThirdParty/BSL430_DLL/Makefile	2020-07-21 18:02:55.987782494 -0700
+@@ -36,7 +36,7 @@
+ 
+ PLATFORM := $(shell uname -s)
+ ifeq ($(PLATFORM),Linux)
+-	CXX:= g++
++	CXX?= g++
+ 
+ 	ifdef BIT32
+ 	CXXFLAGS += -m32
+@@ -47,7 +47,7 @@
+ 	INCLUDES += -I$(BOOST_DIR)
+ 	endif
+ else
+-	CXX:= clang++
++	CXX?= clang++
+ 
+ 	ifdef BOOST_DIR
+ 	INCLUDES += -I$(BOOST_DIR)/include
diff --git a/pkgs/by-name/ms/mspds/package.nix b/pkgs/by-name/ms/mspds/package.nix
new file mode 100644
index 000000000000..3d87128b1cbb
--- /dev/null
+++ b/pkgs/by-name/ms/mspds/package.nix
@@ -0,0 +1,78 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
+  boost,
+  pugixml,
+  hidapi,
+  libusb1 ? null,
+}:
+
+assert stdenv.hostPlatform.isLinux -> libusb1 != null;
+
+let
+  hidapiDriver = lib.optionalString stdenv.hostPlatform.isLinux "-libusb";
+
+in
+stdenv.mkDerivation {
+  pname = "msp-debug-stack";
+  version = "3.15.1.1";
+
+  src = fetchurl {
+    url = "https://software-dl.ti.com/msp430/msp430_public_sw/mcu/msp430/MSPDS/3_15_1_001/export/MSPDebugStack_OS_Package_3_15_1_1.zip";
+    sha256 = "1j5sljqwc20zrb50mrji4mnmw5i680qc7n0lb0pakrrxqjc9m9g3";
+  };
+  sourceRoot = ".";
+
+  enableParallelBuilding = true;
+  libName = "libmsp430${stdenv.hostPlatform.extensions.sharedLibrary}";
+  makeFlags = [
+    "OUTPUT=$(libName)"
+    "HIDOBJ="
+  ];
+
+  env = {
+    NIX_LDFLAGS = toString [
+      "-lpugixml"
+      "-lhidapi${hidapiDriver}"
+    ];
+    NIX_CFLAGS_COMPILE = toString [
+      "-I${hidapi}/include/hidapi"
+    ];
+  };
+
+  patches = [ ./bsl430.patch ];
+
+  preBuild = ''
+    rm ThirdParty/src/pugixml.cpp
+    rm ThirdParty/include/pugi{config,xml}.hpp
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeFlagsArray+=(OUTNAME="-install_name ")
+  '';
+
+  installPhase = ''
+    install -Dm0755 -t $out/lib $libName
+    install -Dm0644 -t $out/include DLL430_v3/include/*.h
+  '';
+
+  nativeBuildInputs = [ unzip ];
+  buildInputs = [
+    boost
+    hidapi
+    pugixml
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux libusb1;
+
+  meta = {
+    # last successful hydra build on darwin and aarch64-linux were in 2024
+    broken =
+      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    description = "TI MSP430 FET debug driver";
+    homepage = "https://www.ti.com/tool/MSPDS";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ aerialx ];
+  };
+}
diff --git a/pkgs/by-name/ms/mssql_jdbc/package.nix b/pkgs/by-name/ms/mssql_jdbc/package.nix
new file mode 100644
index 000000000000..014077667538
--- /dev/null
+++ b/pkgs/by-name/ms/mssql_jdbc/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mssql-jdbc";
+  version = "13.4.0";
+
+  src = fetchurl {
+    url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/mssql-jdbc-${version}.jre8.jar";
+    sha256 = "sha256-gba5hgxxO1PCN70x9tZQJRUXgYqD2T5emf3/JQol+NM=";
+  };
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/java
+    cp $src $out/share/java/mssql-jdbc.jar
+
+    runHook postInstall
+  '';
+
+  meta = {
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/ng/ngtcp2/package.nix b/pkgs/by-name/ng/ngtcp2/package.nix
new file mode 100644
index 000000000000..20dac13831d2
--- /dev/null
+++ b/pkgs/by-name/ng/ngtcp2/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  brotli,
+  libev,
+  nghttp3,
+  openssl,
+  withJemalloc ? false,
+  jemalloc,
+  curl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ngtcp2";
+  version = "1.23.0";
+
+  src = fetchurl {
+    url = "https://github.com/ngtcp2/ngtcp2/releases/download/v${finalAttrs.version}/ngtcp2-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-3kuZ/8kNm5V0TESg2rYcnyqYSLiBuP3rl0rrXqEIAso=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    brotli
+    libev
+    nghttp3
+    openssl
+  ]
+  ++ lib.optional withJemalloc jemalloc;
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    # The examples try to link against `ngtcp2_crypto_ossl` and `ngtcp2` libraries.
+    # This works in the dynamic case where the targets have the same name, but not here where they're suffixed with `_static`.
+    # Also, the examples depend on Linux-specific APIs, so we avoid them on FreeBSD/Cygwin too.
+    (lib.cmakeBool "ENABLE_LIB_ONLY" (
+      stdenv.hostPlatform.isStatic
+      || stdenv.hostPlatform.isFreeBSD
+      || stdenv.hostPlatform.isCygwin
+      || stdenv.hostPlatform.isWindows
+    ))
+    (lib.cmakeBool "ENABLE_SHARED_LIB" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "ENABLE_STATIC_LIB" stdenv.hostPlatform.isStatic)
+  ];
+
+  doCheck = true;
+
+  passthru.tests = {
+    inherit curl;
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/ngtcp2/ngtcp2";
+    changelog = "https://github.com/ngtcp2/ngtcp2/releases/tag/v${finalAttrs.version}";
+    description = "Implementation of the QUIC protocol (RFC9000)";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    maintainers = with lib.maintainers; [ izorkin ];
+  };
+})
diff --git a/pkgs/by-name/op/opam/opam-shebangs.patch b/pkgs/by-name/op/opam/opam-shebangs.patch
new file mode 100644
index 000000000000..cc050bbe2fc0
--- /dev/null
+++ b/pkgs/by-name/op/opam/opam-shebangs.patch
@@ -0,0 +1,130 @@
+diff --git a/src/client/opamInitDefaults.ml b/src/client/opamInitDefaults.ml
+index eca13a7c..1fd66f43 100644
+--- a/src/client/opamInitDefaults.ml
++++ b/src/client/opamInitDefaults.ml
+@@ -38,6 +38,9 @@ let eval_variables =
+ let os_filter os =
+   FOp (FIdent ([], OpamVariable.of_string "os", None), `Eq, FString os)
+ 
++let os_distribution_filter distro =
++  FOp (FIdent ([], OpamVariable.of_string "os-distribution", None), `Eq, FString distro)
++
+ let linux_filter = os_filter "linux"
+ let macos_filter = os_filter "macos"
+ let openbsd_filter = os_filter "openbsd"
+@@ -51,6 +54,7 @@ let win32_filter = os_filter "win32"
+ let not_win32_filter =
+   FOp (FIdent ([], OpamVariable.of_string "os", None), `Neq, FString "win32")
+ let sandbox_filter = FOr (linux_filter, macos_filter)
++let nixos_filter = os_distribution_filter "nixos"
+ 
+ let gtar_filter = openbsd_filter
+ let tar_filter = FNot gtar_filter
+@@ -69,6 +73,11 @@ let sandbox_wrappers =
+ 
+ let wrappers ~sandboxing () =
+   let w = OpamFile.Wrappers.empty in
++  let w = { w with
++          OpamFile.Wrappers.
++          pre_build = [[CString "%{hooks}%/shebangs.sh", None], Some nixos_filter];
++        }
++  in
+   if sandboxing then
+     List.fold_left OpamFile.Wrappers.(fun w -> function
+         | `build wrap_build -> { w with wrap_build }
+@@ -147,6 +156,7 @@ let required_packages_for_cygwin =
+ let init_scripts () = [
+   ("sandbox.sh", OpamScript.bwrap), Some bwrap_filter;
+   ("sandbox.sh", OpamScript.sandbox_exec), Some macos_filter;
++  ("shebangs.sh", OpamScript.patch_shebangs), Some nixos_filter;
+ ]
+ 
+ module I = OpamFile.InitConfig
+diff --git a/src/state/opamScript.mli b/src/state/opamScript.mli
+index 03449970..83de0b53 100644
+--- a/src/state/opamScript.mli
++++ b/src/state/opamScript.mli
+@@ -20,3 +20,4 @@ val env_hook : string
+ val env_hook_zsh : string
+ val env_hook_csh : string
+ val env_hook_fish : string
++val patch_shebangs : string
+diff --git a/src/state/shellscripts/patch_shebangs.sh b/src/state/shellscripts/patch_shebangs.sh
+new file mode 100755
+index 00000000..3ea84e2d
+--- /dev/null
++++ b/src/state/shellscripts/patch_shebangs.sh
+@@ -0,0 +1,73 @@
++#!/usr/bin/env bash
++# This setup hook causes the fixup phase to rewrite all script
++# interpreter file names (`#!  /path') to paths found in $PATH.  E.g.,
++# /bin/sh will be rewritten to /nix/store/<hash>-some-bash/bin/sh.
++# /usr/bin/env gets special treatment so that ".../bin/env python" is
++# rewritten to /nix/store/<hash>/bin/python.  Interpreters that are
++# already in the store are left untouched.
++
++header() { echo "$1"; }
++stopNest() { true; }
++
++fixupOutputHooks+=('if [ -z "${dontPatchShebangs-}" -a -e "$prefix" ]; then patchShebangs "$prefix"; fi')
++
++patchShebangs() {
++    local dir="$1"
++    header "patching script interpreter paths in $dir"
++    local f
++    local oldPath
++    local newPath
++    local arg0
++    local args
++    local oldInterpreterLine
++    local newInterpreterLine
++
++    find "$dir" -type f -perm -0100 | while read f; do
++        if [ "$(head -1 "$f" | head -c+2)" != '#!' ]; then
++            # missing shebang => not a script
++            continue
++        fi
++
++        oldInterpreterLine=$(head -1 "$f" | tail -c+3)
++        read -r oldPath arg0 args <<< "$oldInterpreterLine"
++
++        if $(echo "$oldPath" | grep -q "/bin/env$"); then
++            # Check for unsupported 'env' functionality:
++            # - options: something starting with a '-'
++            # - environment variables: foo=bar
++            if $(echo "$arg0" | grep -q -- "^-.*\|.*=.*"); then
++                echo "unsupported interpreter directive \"$oldInterpreterLine\" (set dontPatchShebangs=1 and handle shebang patching yourself)"
++                exit 1
++            fi
++            newPath="$(command -v "$arg0" || true)"
++        else
++            if [ "$oldPath" = "" ]; then
++                # If no interpreter is specified linux will use /bin/sh. Set
++                # oldpath="/bin/sh" so that we get /nix/store/.../sh.
++                oldPath="/bin/sh"
++            fi
++            newPath="$(command -v "$(basename "$oldPath")" || true)"
++            args="$arg0 $args"
++        fi
++
++        # Strip trailing whitespace introduced when no arguments are present
++        newInterpreterLine="$(echo "$newPath $args" | sed 's/[[:space:]]*$//')"
++
++        if [ -n "$oldPath" -a "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ]; then
++            if [ -n "$newPath" -a "$newPath" != "$oldPath" ]; then
++                echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
++                # escape the escape chars so that sed doesn't interpret them
++                escapedInterpreterLine=$(echo "$newInterpreterLine" | sed 's|\\|\\\\|g')
++                # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
++                touch -r "$f" "$f.timestamp"
++                sed -i -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
++                touch -r "$f.timestamp" "$f"
++                rm "$f.timestamp"
++            fi
++        fi
++    done
++
++    stopNest
++}
++
++patchShebangs .
diff --git a/pkgs/by-name/op/opam/package.nix b/pkgs/by-name/op/opam/package.nix
new file mode 100644
index 000000000000..7d7c2ec1170a
--- /dev/null
+++ b/pkgs/by-name/op/opam/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  makeWrapper,
+  getconf,
+  ocaml,
+  unzip,
+  ncurses,
+  curl,
+  bubblewrap,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opam";
+  version = "2.6.1";
+
+  src = fetchurl {
+    url = "https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz";
+    hash = "sha256-67r/pBkuadYS0sGl/FoVsycwMi1+NLxEVq1AdruYcAc=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+    ocaml
+    curl
+  ];
+  buildInputs = [
+    ncurses
+    getconf
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ];
+
+  patches = [ ./opam-shebangs.patch ];
+
+  configureFlags = [
+    "--with-vendored-deps"
+    "--with-mccs"
+  ];
+
+  outputs = [
+    "out"
+    "installer"
+  ];
+  setOutputFlags = false;
+
+  postInstall = ''
+    wrapProgram $out/bin/opam \
+      --suffix PATH : ${
+        lib.makeBinPath (
+          [
+            curl
+            getconf
+            unzip
+          ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
+        )
+      }
+    $out/bin/opam-installer --prefix=$installer opam-installer.install
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Package manager for OCaml";
+    homepage = "https://opam.ocaml.org/";
+    changelog = "https://github.com/ocaml/opam/raw/${finalAttrs.version}/CHANGES";
+    maintainers = [ ];
+    license = lib.licenses.lgpl21Only;
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ra/rakudo/package.nix b/pkgs/by-name/ra/rakudo/package.nix
new file mode 100644
index 000000000000..cf97d034e872
--- /dev/null
+++ b/pkgs/by-name/ra/rakudo/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  lib,
+  nqp,
+  perl,
+  stdenv,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "rakudo";
+  version = "2026.07";
+
+  # nixpkgs-update: no auto update
+  src = fetchFromGitHub {
+    owner = "rakudo";
+    repo = "rakudo";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-kdMxxUvQOmIjoJzaPVcipzIQAHsdL3J6k623FzcLJgY=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/core.c/CompUnit/Repository/Installation.rakumod \
+      --subst-var out
+  '';
+
+  patches = [
+    ./rakudo-plain-wrapper.patch
+  ];
+
+  configureScript = "${lib.getExe perl} ./Configure.pl";
+  configureFlags = [
+    "--backends=moar"
+    "--with-nqp=${lib.getExe nqp}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Raku implementation on top of Moar virtual machine";
+    homepage = "https://rakudo.org";
+    license = lib.licenses.artistic2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      sgo
+      prince213
+    ];
+    mainProgram = "rakudo";
+  };
+})
diff --git a/pkgs/by-name/ra/rakudo/rakudo-plain-wrapper.patch b/pkgs/by-name/ra/rakudo/rakudo-plain-wrapper.patch
new file mode 100644
index 000000000000..aaab84cd129a
--- /dev/null
+++ b/pkgs/by-name/ra/rakudo/rakudo-plain-wrapper.patch
@@ -0,0 +1,13 @@
+--- a/src/core.c/CompUnit/Repository/Installation.rakumod
++++ b/src/core.c/CompUnit/Repository/Installation.rakumod
+@@ -848,6 +848,10 @@
+                 my $val = $1.Str;
+                 given $op {
+                     when "plain" | "plat-sep" {
++                        # use rakudo from our store path and avoid PATH lookups
++                        if $val ~~ / ^ "rakudo" / {
++                            return '"@out@/bin/' ~ sh-escape($val) ~ '"';
++                        }
+                         return '"' ~ sh-escape($val) ~ '"';
+                     }
+                     when "cmd-args" {
diff --git a/pkgs/by-name/wa/wayland/package.nix b/pkgs/by-name/wa/wayland/package.nix
new file mode 100644
index 000000000000..46a705218881
--- /dev/null
+++ b/pkgs/by-name/wa/wayland/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  mdbook,
+  pkg-config,
+  ninja,
+  wayland-scanner,
+  withTests ? stdenv.hostPlatform.isLinux,
+  libffi,
+  epoll-shim,
+  withDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  graphviz-nox,
+  doxygen,
+  libxslt,
+  xmlto,
+  python3,
+  docbook_xsl,
+  docbook_xml_dtd_45,
+  docbook_xml_dtd_42,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wayland";
+  version = "1.26.0";
+
+  src = fetchurl {
+    url =
+      with finalAttrs;
+      "https://gitlab.freedesktop.org/wayland/wayland/-/releases/${version}/downloads/${pname}-${version}.tar.xz";
+    hash = "sha256-ZBduqkbklpkD4ob45e+DMa/8F/3wOsm1g4HSsjFit6M=";
+  };
+
+  postPatch = lib.optionalString withDocumentation ''
+    patchShebangs doc/doxygen/gen-doxygen.py
+  '';
+
+  outputs = [
+    "out"
+    "dev"
+  ]
+  ++ lib.optionals withDocumentation [
+    "doc"
+    "man"
+  ];
+  separateDebugInfo = true;
+
+  mesonFlags = [
+    (lib.mesonBool "documentation" withDocumentation)
+    (lib.mesonBool "tests" withTests)
+    (lib.mesonBool "scanner" false) # wayland-scanner is a separate derivation
+  ];
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    wayland-scanner
+  ]
+  ++ lib.optionals withDocumentation [
+    (graphviz-nox.override { pango = null; }) # To avoid an infinite recursion
+    doxygen
+    libxslt
+    xmlto
+    python3
+    mdbook
+    docbook_xml_dtd_45
+    docbook_xsl
+  ];
+
+  buildInputs = [
+    libffi
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+    epoll-shim
+  ]
+  ++ lib.optionals withDocumentation [
+    docbook_xsl
+    docbook_xml_dtd_45
+    docbook_xml_dtd_42
+  ];
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Core Wayland window system code and protocol";
+    longDescription = ''
+      Wayland is a project to define a protocol for a compositor to talk to its
+      clients as well as a library implementation of the protocol.
+      The wayland protocol is essentially only about input handling and buffer
+      management, but also handles drag and drop, selections, window management
+      and other interactions that must go through the compositor (but not
+      rendering).
+    '';
+    homepage = "https://wayland.freedesktop.org/";
+    license = lib.licenses.mit; # Expat version
+    platforms = lib.platforms.unix;
+    # Builds with a large downstream patch, but breaks at least the
+    # `qt6Packages.qtbase` build. Please audit Wayland availability
+    # checks throughout the tree before enabling (and work with
+    # upstream if you want sustainable Wayland support on macOS).
+    badPlatforms = lib.platforms.darwin;
+    maintainers = with lib.maintainers; [
+      qyliss
+    ];
+    pkgConfigModules = [
+      "wayland-client"
+      "wayland-cursor"
+      "wayland-egl"
+      "wayland-egl-backend"
+      "wayland-server"
+    ];
+  };
+})
diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
deleted file mode 100644
index c2fcba3b7b16..000000000000
--- a/pkgs/development/compilers/kotlin/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  jre,
-  unzip,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kotlin";
-  version = "2.4.20";
-
-  src = fetchurl {
-    url = "https://github.com/JetBrains/kotlin/releases/download/v${finalAttrs.version}/kotlin-compiler-${finalAttrs.version}.zip";
-    sha256 = "sha256-WenKdMeQTvLBIrEhFJN2c8zOaN6CCmY/DtZsz4eZ4Lc=";
-  };
-
-  propagatedBuildInputs = [ jre ];
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-  ];
-
-  installPhase = ''
-    mkdir -p $out
-    rm "bin/"*.bat
-    mv * $out
-
-    for p in $(ls $out/bin/) ; do
-      wrapProgram $out/bin/$p --prefix PATH ":" ${jre}/bin ;
-    done
-
-    if [ -f $out/LICENSE ]; then
-      install -D $out/LICENSE $out/share/kotlin/LICENSE
-      rm $out/LICENSE
-    fi
-  '';
-
-  meta = {
-    description = "General purpose programming language";
-    longDescription = ''
-      Kotlin is a statically typed language that targets the JVM and JavaScript.
-      It is a general-purpose language intended for industry use.
-      It is developed by a team at JetBrains although it is an OSS language
-      and has external contributors.
-    '';
-    homepage = "https://kotlinlang.org/";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ SubhrajyotiSen ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/interpreters/gauche/default.nix b/pkgs/development/interpreters/gauche/default.nix
deleted file mode 100644
index 67009cff1076..000000000000
--- a/pkgs/development/interpreters/gauche/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  gaucheBootstrap,
-  pkg-config,
-  texinfo,
-  libiconv,
-  gdbm,
-  openssl,
-  zlib,
-  mbedtls,
-  cacert,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gauche";
-  version = "0.9.15";
-
-  src = fetchFromGitHub {
-    owner = "shirok";
-    repo = "gauche";
-    rev = "release${lib.replaceStrings [ "." ] [ "_" ] version}";
-    hash = "sha256-M2vZqTMkob+WxUnCo4NDxS4pCVNleVBqkiiRp9nG/KA=";
-  };
-
-  nativeBuildInputs = [
-    gaucheBootstrap
-    pkg-config
-    texinfo
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    libiconv
-    gdbm
-    openssl
-    zlib
-    mbedtls
-    cacert
-  ];
-
-  autoreconfPhase = ''
-    ./DIST gen
-  '';
-
-  postPatch = ''
-    substituteInPlace ext/package-templates/configure \
-      --replace "#!/usr/bin/env gosh" "#!$out/bin/gosh"
-    patchShebangs .
-  '';
-
-  configureFlags = [
-    "--with-iconv=${libiconv}"
-    "--with-dbm=gdbm"
-    "--with-zlib=${zlib}"
-    "--with-ca-bundle=${cacert}/etc/ssl/certs/ca-bundle.crt"
-    # TODO: Enable slib
-    #       Current slib in nixpkgs is specialized to Guile
-    # "--with-slib=${slibGuile}/lib/slib"
-  ];
-
-  enableParallelBuilding = true;
-
-  # TODO: Fix tests that fail in sandbox build
-  doCheck = false;
-
-  meta = {
-    description = "R7RS Scheme scripting engine";
-    homepage = "https://practical-scheme.net/gauche/";
-    mainProgram = "gosh";
-    maintainers = with lib.maintainers; [ mnacamura ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
deleted file mode 100644
index 7426b92f3151..000000000000
--- a/pkgs/development/interpreters/janet/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  nix-update-script,
-  pkgsBuildBuild,
-  runCommand,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "janet";
-  version = "1.41.2";
-
-  src = fetchFromGitHub {
-    owner = "janet-lang";
-    repo = "janet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-sNRhcGG8JysmPHHXeRkYCt7qA75U6flptUEWWun+rDs=";
-  };
-
-  postPatch = ''
-    substituteInPlace janet.1 \
-      --replace /usr/local/ $out/
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # error: Socket is not connected
-    substituteInPlace meson.build \
-      --replace "'test/suite-ev.janet'," ""
-  '';
-
-  depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
-
-  mesonBuildType = "release";
-  mesonFlags = [ "-Dgit_hash=release" ];
-
-  doCheck = true;
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    $out/bin/janet -e '(+ 1 2 3)'
-  '';
-
-  passthru = {
-    tests.run =
-      runCommand "janet-test-run"
-        {
-          nativeBuildInputs = [ finalAttrs.finalPackage ];
-        }
-        ''
-          echo "(+ 1 2 3)" | janet | tail -n 1 > arithmeticTest.txt;
-          diff -U3 --color=auto <(cat arithmeticTest.txt) <(echo "6");
-
-          echo "(print \"Hello, World!\")" | janet | tail -n 2 > ioTest.txt;
-          diff -U3 --color=auto <(cat ioTest.txt) <(echo -e "Hello, World!\nnil");
-
-          touch $out;
-        '';
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Janet programming language";
-    mainProgram = "janet";
-    homepage = "https://janet-lang.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      peterhoeg
-    ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/interpreters/rakudo/default.nix b/pkgs/development/interpreters/rakudo/default.nix
deleted file mode 100644
index cf97d034e872..000000000000
--- a/pkgs/development/interpreters/rakudo/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  nqp,
-  perl,
-  stdenv,
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rakudo";
-  version = "2026.07";
-
-  # nixpkgs-update: no auto update
-  src = fetchFromGitHub {
-    owner = "rakudo";
-    repo = "rakudo";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-kdMxxUvQOmIjoJzaPVcipzIQAHsdL3J6k623FzcLJgY=";
-  };
-
-  postPatch = ''
-    substituteInPlace src/core.c/CompUnit/Repository/Installation.rakumod \
-      --subst-var out
-  '';
-
-  patches = [
-    ./rakudo-plain-wrapper.patch
-  ];
-
-  configureScript = "${lib.getExe perl} ./Configure.pl";
-  configureFlags = [
-    "--backends=moar"
-    "--with-nqp=${lib.getExe nqp}"
-  ];
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  meta = {
-    description = "Raku implementation on top of Moar virtual machine";
-    homepage = "https://rakudo.org";
-    license = lib.licenses.artistic2;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      sgo
-      prince213
-    ];
-    mainProgram = "rakudo";
-  };
-})
diff --git a/pkgs/development/interpreters/rakudo/rakudo-plain-wrapper.patch b/pkgs/development/interpreters/rakudo/rakudo-plain-wrapper.patch
deleted file mode 100644
index aaab84cd129a..000000000000
--- a/pkgs/development/interpreters/rakudo/rakudo-plain-wrapper.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/core.c/CompUnit/Repository/Installation.rakumod
-+++ b/src/core.c/CompUnit/Repository/Installation.rakumod
-@@ -848,6 +848,10 @@
-                 my $val = $1.Str;
-                 given $op {
-                     when "plain" | "plat-sep" {
-+                        # use rakudo from our store path and avoid PATH lookups
-+                        if $val ~~ / ^ "rakudo" / {
-+                            return '"@out@/bin/' ~ sh-escape($val) ~ '"';
-+                        }
-                         return '"' ~ sh-escape($val) ~ '"';
-                     }
-                     when "cmd-args" {
diff --git a/pkgs/development/libraries/allegro/default.nix b/pkgs/development/libraries/allegro/default.nix
deleted file mode 100644
index 021299064f12..000000000000
--- a/pkgs/development/libraries/allegro/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  texinfo,
-  libxext,
-  xorgproto,
-  libx11,
-  libxpm,
-  libxt,
-  libxcursor,
-  alsa-lib,
-  cmake,
-  pkg-config,
-  zlib,
-  libpng,
-  libvorbis,
-  libxxf86dga,
-  libxxf86misc,
-  libxxf86vm,
-  openal,
-  libGLU,
-  libGL,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "allegro";
-  version = "4.4.3.1";
-
-  src = fetchurl {
-    url = "https://github.com/liballeg/allegro5/releases/download/${version}/allegro-${version}.tar.gz";
-    hash = "sha256-7BnbyaAhJEWCtIGbNYPuWUtQFB+fz2lEpO2Aacv41NQ=";
-  };
-
-  patches = [
-    ./nix-unstable-sandbox-fix.patch
-    ./encoding.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    texinfo
-    libxext
-    xorgproto
-    libx11
-    libxpm
-    libxt
-    libxcursor
-    alsa-lib
-    zlib
-    libpng
-    libvorbis
-    libxxf86dga
-    libxxf86misc
-    libxxf86vm
-    openal
-    libGLU
-    libGL
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  cmakeFlags = [
-    "-DCMAKE_SKIP_RPATH=ON"
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-  ];
-
-  meta = {
-    description = "Game programming library";
-    homepage = "https://liballeg.org/";
-    license = lib.licenses.giftware;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/allegro/encoding.patch b/pkgs/development/libraries/allegro/encoding.patch
deleted file mode 100644
index 1dca94752801..000000000000
--- a/pkgs/development/libraries/allegro/encoding.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- allegro-4.4.3/docs/src/allegro._tx.orig     2019-02-02 20:28:46.000000000 +0100
-+++ allegro-4.4.3/docs/src/allegro._tx  2019-11-04 11:12:39.352699777 +0100
-@@ -23,6 +23,7 @@
- @man_shortdesc_force1=allegro
- @man_shortdesc_force2=Allegro game programming library.
- @$\input texinfo
-+@$@documentencoding ISO-8859-1
- @$@setfilename allegro.inf
- @$@settitle Allegro Manual
- @$@setchapternewpage odd
\ No newline at end of file
diff --git a/pkgs/development/libraries/allegro/nix-unstable-sandbox-fix.patch b/pkgs/development/libraries/allegro/nix-unstable-sandbox-fix.patch
deleted file mode 100644
index a227cea1ce7b..000000000000
--- a/pkgs/development/libraries/allegro/nix-unstable-sandbox-fix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/docs/CMakeLists.txt b/docs/CMakeLists.txt
-index 32ed053..73ba87f 100644
---- a/docs/CMakeLists.txt
-+++ b/docs/CMakeLists.txt
-@@ -72,7 +72,7 @@ foreach(page ${DOC_SRCS})
-     string(REPLACE "._tx" "" basename ${basename})
- 
-     set(page ${CMAKE_CURRENT_SOURCE_DIR}/${page})
--    if(${page} MATCHES "/build/")
-+    if(${page} MATCHES ".+/build/")
-         set(txt_out ${CMAKE_CURRENT_BINARY_DIR}/build/${basename}.txt)
-         set(html_out ${CMAKE_CURRENT_BINARY_DIR}/build/${basename}.html)
-     else()
diff --git a/pkgs/development/libraries/libwpe/default.nix b/pkgs/development/libraries/libwpe/default.nix
deleted file mode 100644
index 1fedbd2d6ea9..000000000000
--- a/pkgs/development/libraries/libwpe/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  pkg-config,
-  libxkbcommon,
-  libGL,
-  ninja,
-  libx11,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libwpe";
-  version = "1.16.3";
-
-  src = fetchurl {
-    url = "https://wpewebkit.org/releases/libwpe-${version}.tar.xz";
-    hash = "sha256-yID6jWB7Kqbq3efW1jArE5brw4No/iMy+iDhk8fuFCA=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-
-  buildInputs = [
-    libxkbcommon
-    libGL
-    libx11
-  ];
-
-  meta = {
-    description = "General-purpose library for WPE WebKit";
-    license = lib.licenses.bsd2;
-    homepage = "https://wpewebkit.org";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
deleted file mode 100644
index ce990ebe0dc2..000000000000
--- a/pkgs/development/libraries/libxmlxx/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  libxml2,
-  glibmm_2_4,
-  perl,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libxml++";
-  version = "2.40.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libxml++/${lib.versions.majorMinor version}/libxml++-${version}.tar.xz";
-    hash = "sha256-StSr3TJYh09hwuKkHQjpkwZ3l20wNlPNFnDT6fNUY+k=";
-  };
-
-  configureFlags = [
-    # remove if library is updated
-    "CXXFLAGS=-std=c++11"
-  ];
-
-  outputs = [
-    "out"
-    "devdoc"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    perl
-  ];
-
-  propagatedBuildInputs = [
-    libxml2
-    glibmm_2_4
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "libxmlxx";
-      packageName = "libxml++";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    homepage = "https://libxmlplusplus.sourceforge.net/";
-    description = "C++ wrapper for the libxml2 XML parser library";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
deleted file mode 100644
index 20dac13831d2..000000000000
--- a/pkgs/development/libraries/ngtcp2/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  brotli,
-  libev,
-  nghttp3,
-  openssl,
-  withJemalloc ? false,
-  jemalloc,
-  curl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ngtcp2";
-  version = "1.23.0";
-
-  src = fetchurl {
-    url = "https://github.com/ngtcp2/ngtcp2/releases/download/v${finalAttrs.version}/ngtcp2-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-3kuZ/8kNm5V0TESg2rYcnyqYSLiBuP3rl0rrXqEIAso=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    brotli
-    libev
-    nghttp3
-    openssl
-  ]
-  ++ lib.optional withJemalloc jemalloc;
-
-  strictDeps = true;
-
-  cmakeFlags = [
-    # The examples try to link against `ngtcp2_crypto_ossl` and `ngtcp2` libraries.
-    # This works in the dynamic case where the targets have the same name, but not here where they're suffixed with `_static`.
-    # Also, the examples depend on Linux-specific APIs, so we avoid them on FreeBSD/Cygwin too.
-    (lib.cmakeBool "ENABLE_LIB_ONLY" (
-      stdenv.hostPlatform.isStatic
-      || stdenv.hostPlatform.isFreeBSD
-      || stdenv.hostPlatform.isCygwin
-      || stdenv.hostPlatform.isWindows
-    ))
-    (lib.cmakeBool "ENABLE_SHARED_LIB" (!stdenv.hostPlatform.isStatic))
-    (lib.cmakeBool "ENABLE_STATIC_LIB" stdenv.hostPlatform.isStatic)
-  ];
-
-  doCheck = true;
-
-  passthru.tests = {
-    inherit curl;
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://github.com/ngtcp2/ngtcp2";
-    changelog = "https://github.com/ngtcp2/ngtcp2/releases/tag/v${finalAttrs.version}";
-    description = "Implementation of the QUIC protocol (RFC9000)";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    maintainers = with lib.maintainers; [ izorkin ];
-  };
-})
diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
deleted file mode 100644
index 46a705218881..000000000000
--- a/pkgs/development/libraries/wayland/default.nix
+++ /dev/null
@@ -1,124 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  mdbook,
-  pkg-config,
-  ninja,
-  wayland-scanner,
-  withTests ? stdenv.hostPlatform.isLinux,
-  libffi,
-  epoll-shim,
-  withDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  graphviz-nox,
-  doxygen,
-  libxslt,
-  xmlto,
-  python3,
-  docbook_xsl,
-  docbook_xml_dtd_45,
-  docbook_xml_dtd_42,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wayland";
-  version = "1.26.0";
-
-  src = fetchurl {
-    url =
-      with finalAttrs;
-      "https://gitlab.freedesktop.org/wayland/wayland/-/releases/${version}/downloads/${pname}-${version}.tar.xz";
-    hash = "sha256-ZBduqkbklpkD4ob45e+DMa/8F/3wOsm1g4HSsjFit6M=";
-  };
-
-  postPatch = lib.optionalString withDocumentation ''
-    patchShebangs doc/doxygen/gen-doxygen.py
-  '';
-
-  outputs = [
-    "out"
-    "dev"
-  ]
-  ++ lib.optionals withDocumentation [
-    "doc"
-    "man"
-  ];
-  separateDebugInfo = true;
-
-  mesonFlags = [
-    (lib.mesonBool "documentation" withDocumentation)
-    (lib.mesonBool "tests" withTests)
-    (lib.mesonBool "scanner" false) # wayland-scanner is a separate derivation
-  ];
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    wayland-scanner
-  ]
-  ++ lib.optionals withDocumentation [
-    (graphviz-nox.override { pango = null; }) # To avoid an infinite recursion
-    doxygen
-    libxslt
-    xmlto
-    python3
-    mdbook
-    docbook_xml_dtd_45
-    docbook_xsl
-  ];
-
-  buildInputs = [
-    libffi
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    epoll-shim
-  ]
-  ++ lib.optionals withDocumentation [
-    docbook_xsl
-    docbook_xml_dtd_45
-    docbook_xml_dtd_42
-  ];
-
-  passthru = {
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
-  };
-
-  meta = {
-    description = "Core Wayland window system code and protocol";
-    longDescription = ''
-      Wayland is a project to define a protocol for a compositor to talk to its
-      clients as well as a library implementation of the protocol.
-      The wayland protocol is essentially only about input handling and buffer
-      management, but also handles drag and drop, selections, window management
-      and other interactions that must go through the compositor (but not
-      rendering).
-    '';
-    homepage = "https://wayland.freedesktop.org/";
-    license = lib.licenses.mit; # Expat version
-    platforms = lib.platforms.unix;
-    # Builds with a large downstream patch, but breaks at least the
-    # `qt6Packages.qtbase` build. Please audit Wayland availability
-    # checks throughout the tree before enabling (and work with
-    # upstream if you want sustainable Wayland support on macOS).
-    badPlatforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [
-      qyliss
-    ];
-    pkgConfigModules = [
-      "wayland-client"
-      "wayland-cursor"
-      "wayland-egl"
-      "wayland-egl-backend"
-      "wayland-server"
-    ];
-  };
-})
diff --git a/pkgs/development/misc/msp430/mspds/bsl430.patch b/pkgs/development/misc/msp430/mspds/bsl430.patch
deleted file mode 100644
index 6c57fb040e26..000000000000
--- a/pkgs/development/misc/msp430/mspds/bsl430.patch
+++ /dev/null
@@ -1,51 +0,0 @@
-diff -ruN a/Makefile b/Makefile
---- a/Makefile	2020-06-03 16:10:18.000000000 -0700
-+++ b/Makefile	2020-07-21 18:03:12.464121056 -0700
-@@ -42,7 +42,7 @@
- 
- PLATFORM := $(shell uname -s)
- ifeq ($(PLATFORM),Linux)
--	CXX:= g++
-+	CXX?= g++
- 	
- 	STATICOUTPUT := linux64
- 
-@@ -68,7 +68,7 @@
- 
- 	HIDOBJ := $(LIBTHIRD)/hid-libusb.o
- else
--	CXX:= clang++
-+	CXX?= clang++
- 
- 	OUTPUT := libmsp430.dylib
- 	STATICOUTPUT := mac64
-@@ -134,7 +134,7 @@
- 	$(CXX) -c -o $@ $< $(USE_PCH) $(CXXFLAGS) $(INCLUDES) $(DEFINES)
- 
- $(BSLLIB):
--	$(MAKE) -C ./ThirdParty/BSL430_DLL
-+	$(MAKE) -C ./ThirdParty/BSL430_DLL OUTPUT=../../$(BSLLIB)
- 
- install:
- 	cp $(OUTPUT) /usr/local/lib/
-diff -ruN a/ThirdParty/BSL430_DLL/Makefile b/ThirdParty/BSL430_DLL/Makefile
---- a/ThirdParty/BSL430_DLL/Makefile	2019-11-18 13:16:00.000000000 -0800
-+++ b/ThirdParty/BSL430_DLL/Makefile	2020-07-21 18:02:55.987782494 -0700
-@@ -36,7 +36,7 @@
- 
- PLATFORM := $(shell uname -s)
- ifeq ($(PLATFORM),Linux)
--	CXX:= g++
-+	CXX?= g++
- 
- 	ifdef BIT32
- 	CXXFLAGS += -m32
-@@ -47,7 +47,7 @@
- 	INCLUDES += -I$(BOOST_DIR)
- 	endif
- else
--	CXX:= clang++
-+	CXX?= clang++
- 
- 	ifdef BOOST_DIR
- 	INCLUDES += -I$(BOOST_DIR)/include
diff --git a/pkgs/development/misc/msp430/mspds/default.nix b/pkgs/development/misc/msp430/mspds/default.nix
deleted file mode 100644
index 3d87128b1cbb..000000000000
--- a/pkgs/development/misc/msp430/mspds/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  unzip,
-  boost,
-  pugixml,
-  hidapi,
-  libusb1 ? null,
-}:
-
-assert stdenv.hostPlatform.isLinux -> libusb1 != null;
-
-let
-  hidapiDriver = lib.optionalString stdenv.hostPlatform.isLinux "-libusb";
-
-in
-stdenv.mkDerivation {
-  pname = "msp-debug-stack";
-  version = "3.15.1.1";
-
-  src = fetchurl {
-    url = "https://software-dl.ti.com/msp430/msp430_public_sw/mcu/msp430/MSPDS/3_15_1_001/export/MSPDebugStack_OS_Package_3_15_1_1.zip";
-    sha256 = "1j5sljqwc20zrb50mrji4mnmw5i680qc7n0lb0pakrrxqjc9m9g3";
-  };
-  sourceRoot = ".";
-
-  enableParallelBuilding = true;
-  libName = "libmsp430${stdenv.hostPlatform.extensions.sharedLibrary}";
-  makeFlags = [
-    "OUTPUT=$(libName)"
-    "HIDOBJ="
-  ];
-
-  env = {
-    NIX_LDFLAGS = toString [
-      "-lpugixml"
-      "-lhidapi${hidapiDriver}"
-    ];
-    NIX_CFLAGS_COMPILE = toString [
-      "-I${hidapi}/include/hidapi"
-    ];
-  };
-
-  patches = [ ./bsl430.patch ];
-
-  preBuild = ''
-    rm ThirdParty/src/pugixml.cpp
-    rm ThirdParty/include/pugi{config,xml}.hpp
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    makeFlagsArray+=(OUTNAME="-install_name ")
-  '';
-
-  installPhase = ''
-    install -Dm0755 -t $out/lib $libName
-    install -Dm0644 -t $out/include DLL430_v3/include/*.h
-  '';
-
-  nativeBuildInputs = [ unzip ];
-  buildInputs = [
-    boost
-    hidapi
-    pugixml
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux libusb1;
-
-  meta = {
-    # last successful hydra build on darwin and aarch64-linux were in 2024
-    broken =
-      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
-    description = "TI MSP430 FET debug driver";
-    homepage = "https://www.ti.com/tool/MSPDS";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ aerialx ];
-  };
-}
diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
deleted file mode 100644
index a5a7b77c482a..000000000000
--- a/pkgs/development/tools/kustomize/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  kustomize,
-  testers,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "kustomize";
-  version = "5.8.2";
-
-  ldflags =
-    let
-      t = "sigs.k8s.io/kustomize/api/provenance";
-    in
-    [
-      "-s"
-      "-X ${t}.version=v${finalAttrs.version}" # add 'v' prefix to match official releases
-      "-X ${t}.gitCommit=${finalAttrs.src.rev}"
-    ];
-
-  src = fetchFromGitHub {
-    owner = "kubernetes-sigs";
-    repo = "kustomize";
-    rev = "kustomize/v${finalAttrs.version}";
-    hash = "sha256-5+vLnlzGLsiyw221qltrGL562AKeCO8iA9Z7aNyzkCs=";
-  };
-
-  # avoid finding test and development commands
-  modRoot = "kustomize";
-  proxyVendor = true;
-  vendorHash = "sha256-EFNdc2f47Yga9/BSkSE/AraB05mTRgjtwPQ0iP2Nzzs=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd kustomize \
-      --bash <($out/bin/kustomize completion bash) \
-      --fish <($out/bin/kustomize completion fish) \
-      --zsh <($out/bin/kustomize completion zsh)
-  '';
-
-  passthru.tests = {
-    versionCheck = testers.testVersion {
-      command = "${finalAttrs.meta.mainProgram} version";
-      version = "v${finalAttrs.version}";
-      package = kustomize;
-    };
-  };
-
-  meta = {
-    description = "Customization of kubernetes YAML configurations";
-    mainProgram = "kustomize";
-    longDescription = ''
-      kustomize lets you customize raw, template-free YAML files for
-      multiple purposes, leaving the original YAML untouched and usable
-      as is.
-    '';
-    homepage = "https://github.com/kubernetes-sigs/kustomize";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      carlosdagos
-      vdemeester
-      zaninime
-      Chili-Man
-      saschagrunert
-    ];
-  };
-})
diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
deleted file mode 100644
index c311d32ac713..000000000000
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  m4,
-  perl,
-  texinfo,
-}:
-
-# Note: this package is used for bootstrapping fetchurl, and thus
-# cannot use fetchpatch! All mutable patches (generated by GitHub or
-# cgit) that are needed here should be included directly in Nixpkgs as
-# files.
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "autoconf";
-  version = "2.73";
-  outputs = [
-    "out"
-    "doc"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnu/autoconf/autoconf-${finalAttrs.version}.tar.xz";
-    hash = "sha256-n9ZyschCX6wvpn+gR3uZCYcmi5D/NtXwFtrle+DWtS4=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    m4
-    perl
-    texinfo
-  ];
-  buildInputs = [ m4 ];
-  postBuild = "
-    make html
-  ";
-
-  postInstall = "
-    make install-html
-  ";
-
-  # Work around a known issue in Cygwin.  See
-  # http://thread.gmane.org/gmane.comp.sysutils.autoconf.bugs/6822 for
-  # details.
-  # There are many test failures on `i386-pc-solaris2.11'.
-  doCheck = ((!stdenv.hostPlatform.isCygwin) && (!stdenv.hostPlatform.isSunOS));
-
-  # Don't fixup "#! /bin/sh" in Autoconf, otherwise it will use the
-  # "fixed" path in generated files!
-  dontPatchShebangs = true;
-
-  enableParallelBuilding = true;
-
-  # Make the Autotest test suite run in parallel.
-  preCheck = ''
-    export TESTSUITEFLAGS="-j$NIX_BUILD_CORES"
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://www.gnu.org/software/autoconf/";
-    description = "Part of the GNU Build System";
-
-    longDescription = ''
-      GNU Autoconf is an extensible package of M4 macros that produce
-      shell scripts to automatically configure software source code
-      packages.  These scripts can adapt the packages to many kinds of
-      UNIX-like systems without manual user intervention.  Autoconf
-      creates a configuration script for a package from a template
-      file that lists the operating system features that the package
-      can use, in the form of M4 macro calls.
-    '';
-
-    license = lib.licenses.gpl3Plus;
-
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/tools/misc/ctags/default.nix b/pkgs/development/tools/misc/ctags/default.nix
deleted file mode 100644
index 445cb77b1931..000000000000
--- a/pkgs/development/tools/misc/ctags/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchsvn,
-  autoreconfHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ctags";
-  version = "816";
-
-  src = fetchsvn {
-    url = "https://svn.code.sf.net/p/ctags/code/trunk";
-    rev = version;
-    sha256 = "0jmbkrmscbl64j71qffcc39x005jrmphx8kirs1g2ws44wil39hf";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  # don't use $T(E)MP which is set to the build directory
-  configureFlags = [ "--enable-tmpdir=/tmp" ];
-
-  patches = [
-    # Library defines an `__unused__` which is a reserved name, and may
-    # conflict with the standard library definition. One such conflict is with
-    # macOS headers.
-    ./unused-collision.patch
-  ];
-
-  meta = {
-    description = "Tool for fast source code browsing (exuberant ctags)";
-    mainProgram = "ctags";
-    longDescription = ''
-      Ctags generates an index (or tag) file of language objects found
-      in source files that allows these items to be quickly and easily
-      located by a text editor or other utility.  A tag signifies a
-      language object for which an index entry is available (or,
-      alternatively, the index entry created for that object).  Many
-      programming languages are supported.
-    '';
-    homepage = "https://ctags.sourceforge.net/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-
-    # So that Exuberant ctags is preferred over emacs's ctags
-    priority = 1;
-  };
-
-}
diff --git a/pkgs/development/tools/misc/ctags/unused-collision.patch b/pkgs/development/tools/misc/ctags/unused-collision.patch
deleted file mode 100644
index 595f67a01b5a..000000000000
--- a/pkgs/development/tools/misc/ctags/unused-collision.patch
+++ /dev/null
@@ -1,246 +0,0 @@
---- a/c.c	(revision 816)
-+++ b/c.c	(working copy)
-@@ -619,7 +619,7 @@
- 	return name;
- }
- 
--static void __unused__ pt (tokenInfo *const token)
-+static void UNUSED pt (tokenInfo *const token)
- {
- 	if (isType (token, TOKEN_NAME))
- 		printf ("type: %-12s: %-13s   line: %lu\n",
-@@ -634,7 +634,7 @@
- 			tokenString (token->type), token->lineNumber);
- }
- 
--static void __unused__ ps (statementInfo *const st)
-+static void UNUSED ps (statementInfo *const st)
- {
- 	unsigned int i;
- 	printf ("scope: %s   decl: %s   gotName: %s   gotParenName: %s\n",
---- a/eiffel.c	(revision 816)
-+++ b/eiffel.c	(working copy)
-@@ -807,7 +807,7 @@
- 
- static boolean parseType (tokenInfo *const token);
- 
--static void parseGeneric (tokenInfo *const token, boolean declaration __unused__)
-+static void parseGeneric (tokenInfo *const token, boolean declaration UNUSED)
- {
- 	unsigned int depth = 0;
- #ifdef TYPE_REFERENCE_TOOL
---- a/general.h	(revision 816)
-+++ b/general.h	(working copy)
-@@ -57,10 +57,10 @@
-  *  to prevent warnings about unused variables.
-  */
- #if (__GNUC__ > 2  ||  (__GNUC__ == 2  &&  __GNUC_MINOR__ >= 7)) && !defined (__GNUG__)
--# define __unused__  __attribute__((unused))
-+# define UNUSED  __attribute__((unused))
- # define __printf__(s,f)  __attribute__((format (printf, s, f)))
- #else
--# define __unused__
-+# define UNUSED
- # define __printf__(s,f)
- #endif
- 
---- a/lregex.c	(revision 816)
-+++ b/lregex.c	(working copy)
-@@ -538,11 +538,11 @@
- #endif  /* HAVE_REGEX */
- 
- extern void addTagRegex (
--		const langType language __unused__,
--		const char* const regex __unused__,
--		const char* const name __unused__,
--		const char* const kinds __unused__,
--		const char* const flags __unused__)
-+		const langType language UNUSED,
-+		const char* const regex UNUSED,
-+		const char* const name UNUSED,
-+		const char* const kinds UNUSED,
-+		const char* const flags UNUSED)
- {
- #ifdef HAVE_REGEX
- 	Assert (regex != NULL);
-@@ -564,10 +564,10 @@
- }
- 
- extern void addCallbackRegex (
--		const langType language __unused__,
--		const char* const regex __unused__,
--		const char* const flags __unused__,
--		const regexCallback callback __unused__)
-+		const langType language UNUSED,
-+		const char* const regex UNUSED,
-+		const char* const flags UNUSED,
-+		const regexCallback callback UNUSED)
- {
- #ifdef HAVE_REGEX
- 	Assert (regex != NULL);
-@@ -581,7 +581,7 @@
- }
- 
- extern void addLanguageRegex (
--		const langType language __unused__, const char* const regex __unused__)
-+		const langType language UNUSED, const char* const regex UNUSED)
- {
- #ifdef HAVE_REGEX
- 	if (! regexBroken)
-@@ -602,7 +602,7 @@
- */
- 
- extern boolean processRegexOption (const char *const option,
--								   const char *const parameter __unused__)
-+								   const char *const parameter UNUSED)
- {
- 	boolean handled = FALSE;
- 	const char* const dash = strchr (option, '-');
-@@ -624,7 +624,7 @@
- 	return handled;
- }
- 
--extern void disableRegexKinds (const langType language __unused__)
-+extern void disableRegexKinds (const langType language UNUSED)
- {
- #ifdef HAVE_REGEX
- 	if (language <= SetUpper  &&  Sets [language].count > 0)
-@@ -639,8 +639,8 @@
- }
- 
- extern boolean enableRegexKind (
--		const langType language __unused__,
--		const int kind __unused__, const boolean mode __unused__)
-+		const langType language UNUSED,
-+		const int kind UNUSED, const boolean mode UNUSED)
- {
- 	boolean result = FALSE;
- #ifdef HAVE_REGEX
-@@ -660,7 +660,7 @@
- 	return result;
- }
- 
--extern void printRegexKinds (const langType language __unused__, boolean indent __unused__)
-+extern void printRegexKinds (const langType language UNUSED, boolean indent UNUSED)
- {
- #ifdef HAVE_REGEX
- 	if (language <= SetUpper  &&  Sets [language].count > 0)
---- a/lua.c	(revision 816)
-+++ b/lua.c	(working copy)
-@@ -37,7 +37,7 @@
- */
- 
- /* for debugging purposes */
--static void __unused__ print_string (char *p, char *q)
-+static void UNUSED print_string (char *p, char *q)
- {
- 	for ( ; p != q; p++)
- 		fprintf (errout, "%c", *p);
---- a/main.c	(revision 816)
-+++ b/main.c	(working copy)
-@@ -522,7 +522,7 @@
-  *		Start up code
-  */
- 
--extern int main (int __unused__ argc, char **argv)
-+extern int main (int UNUSED argc, char **argv)
- {
- 	cookedArgs *args;
- #ifdef VMS
---- a/options.c	(revision 816)
-+++ b/options.c	(working copy)
-@@ -730,7 +730,7 @@
- }
- 
- static void processExcludeOption (
--		const char *const option __unused__, const char *const parameter)
-+		const char *const option UNUSED, const char *const parameter)
- {
- 	const char *const fileName = parameter + 1;
- 	if (parameter [0] == '\0')
-@@ -867,7 +867,7 @@
- }
- 
- static void processFilterTerminatorOption (
--		const char *const option __unused__, const char *const parameter)
-+		const char *const option UNUSED, const char *const parameter)
- {
- 	freeString (&Option.filterTerminator);
- 	Option.filterTerminator = stringCopy (parameter);
-@@ -930,8 +930,8 @@
- }
- 
- static void processHelpOption (
--		const char *const option __unused__,
--		const char *const parameter __unused__)
-+		const char *const option UNUSED,
-+		const char *const parameter UNUSED)
- {
- 	printProgramIdentification ();
- 	putchar ('\n');
-@@ -1139,8 +1139,8 @@
- }
- 
- static void processLicenseOption (
--		const char *const option __unused__,
--		const char *const parameter __unused__)
-+		const char *const option UNUSED,
-+		const char *const parameter UNUSED)
- {
- 	printProgramIdentification ();
- 	puts ("");
-@@ -1166,8 +1166,8 @@
- }
- 
- static void processListMapsOption (
--		const char *const __unused__ option,
--		const char *const __unused__ parameter)
-+		const char *const UNUSED option,
-+		const char *const UNUSED parameter)
- {
- 	if (parameter [0] == '\0' || strcasecmp (parameter, "all") == 0)
- 	    printLanguageMaps (LANG_AUTO);
-@@ -1183,8 +1183,8 @@
- }
- 
- static void processListLanguagesOption (
--		const char *const option __unused__,
--		const char *const parameter __unused__)
-+		const char *const option UNUSED,
-+		const char *const parameter UNUSED)
- {
- 	printLanguageList ();
- 	exit (0);
-@@ -1358,8 +1358,8 @@
- }
- 
- static void processVersionOption (
--		const char *const option __unused__,
--		const char *const parameter __unused__)
-+		const char *const option UNUSED,
-+		const char *const parameter UNUSED)
- {
- 	printProgramIdentification ();
- 	exit (0);
---- a/parse.c	(revision 816)
-+++ b/parse.c	(working copy)
-@@ -376,7 +376,7 @@
- */
- 
- extern void processLanguageDefineOption (
--		const char *const option, const char *const parameter __unused__)
-+		const char *const option, const char *const parameter UNUSED)
- {
- #ifdef HAVE_REGEX
- 	if (parameter [0] == '\0')
---- a/routines.c	(revision 816)
-+++ b/routines.c	(working copy)
-@@ -526,7 +526,7 @@
- 
- #if ! defined (HAVE_STAT_ST_INO)
- 
--static void canonicalizePath (char *const path __unused__)
-+static void canonicalizePath (char *const path UNUSED)
- {
- #if defined (MSDOS_STYLE_PATH)
- 	char *p;
diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
deleted file mode 100644
index 7d7c2ec1170a..000000000000
--- a/pkgs/development/tools/ocaml/opam/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  makeWrapper,
-  getconf,
-  ocaml,
-  unzip,
-  ncurses,
-  curl,
-  bubblewrap,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "opam";
-  version = "2.6.1";
-
-  src = fetchurl {
-    url = "https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz";
-    hash = "sha256-67r/pBkuadYS0sGl/FoVsycwMi1+NLxEVq1AdruYcAc=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    unzip
-    ocaml
-    curl
-  ];
-  buildInputs = [
-    ncurses
-    getconf
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ];
-
-  patches = [ ./opam-shebangs.patch ];
-
-  configureFlags = [
-    "--with-vendored-deps"
-    "--with-mccs"
-  ];
-
-  outputs = [
-    "out"
-    "installer"
-  ];
-  setOutputFlags = false;
-
-  postInstall = ''
-    wrapProgram $out/bin/opam \
-      --suffix PATH : ${
-        lib.makeBinPath (
-          [
-            curl
-            getconf
-            unzip
-          ]
-          ++ lib.optionals stdenv.hostPlatform.isLinux [ bubblewrap ]
-        )
-      }
-    $out/bin/opam-installer --prefix=$installer opam-installer.install
-  '';
-
-  doCheck = false;
-
-  meta = {
-    description = "Package manager for OCaml";
-    homepage = "https://opam.ocaml.org/";
-    changelog = "https://github.com/ocaml/opam/raw/${finalAttrs.version}/CHANGES";
-    maintainers = [ ];
-    license = lib.licenses.lgpl21Only;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch b/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
deleted file mode 100644
index cc050bbe2fc0..000000000000
--- a/pkgs/development/tools/ocaml/opam/opam-shebangs.patch
+++ /dev/null
@@ -1,130 +0,0 @@
-diff --git a/src/client/opamInitDefaults.ml b/src/client/opamInitDefaults.ml
-index eca13a7c..1fd66f43 100644
---- a/src/client/opamInitDefaults.ml
-+++ b/src/client/opamInitDefaults.ml
-@@ -38,6 +38,9 @@ let eval_variables =
- let os_filter os =
-   FOp (FIdent ([], OpamVariable.of_string "os", None), `Eq, FString os)
- 
-+let os_distribution_filter distro =
-+  FOp (FIdent ([], OpamVariable.of_string "os-distribution", None), `Eq, FString distro)
-+
- let linux_filter = os_filter "linux"
- let macos_filter = os_filter "macos"
- let openbsd_filter = os_filter "openbsd"
-@@ -51,6 +54,7 @@ let win32_filter = os_filter "win32"
- let not_win32_filter =
-   FOp (FIdent ([], OpamVariable.of_string "os", None), `Neq, FString "win32")
- let sandbox_filter = FOr (linux_filter, macos_filter)
-+let nixos_filter = os_distribution_filter "nixos"
- 
- let gtar_filter = openbsd_filter
- let tar_filter = FNot gtar_filter
-@@ -69,6 +73,11 @@ let sandbox_wrappers =
- 
- let wrappers ~sandboxing () =
-   let w = OpamFile.Wrappers.empty in
-+  let w = { w with
-+          OpamFile.Wrappers.
-+          pre_build = [[CString "%{hooks}%/shebangs.sh", None], Some nixos_filter];
-+        }
-+  in
-   if sandboxing then
-     List.fold_left OpamFile.Wrappers.(fun w -> function
-         | `build wrap_build -> { w with wrap_build }
-@@ -147,6 +156,7 @@ let required_packages_for_cygwin =
- let init_scripts () = [
-   ("sandbox.sh", OpamScript.bwrap), Some bwrap_filter;
-   ("sandbox.sh", OpamScript.sandbox_exec), Some macos_filter;
-+  ("shebangs.sh", OpamScript.patch_shebangs), Some nixos_filter;
- ]
- 
- module I = OpamFile.InitConfig
-diff --git a/src/state/opamScript.mli b/src/state/opamScript.mli
-index 03449970..83de0b53 100644
---- a/src/state/opamScript.mli
-+++ b/src/state/opamScript.mli
-@@ -20,3 +20,4 @@ val env_hook : string
- val env_hook_zsh : string
- val env_hook_csh : string
- val env_hook_fish : string
-+val patch_shebangs : string
-diff --git a/src/state/shellscripts/patch_shebangs.sh b/src/state/shellscripts/patch_shebangs.sh
-new file mode 100755
-index 00000000..3ea84e2d
---- /dev/null
-+++ b/src/state/shellscripts/patch_shebangs.sh
-@@ -0,0 +1,73 @@
-+#!/usr/bin/env bash
-+# This setup hook causes the fixup phase to rewrite all script
-+# interpreter file names (`#!  /path') to paths found in $PATH.  E.g.,
-+# /bin/sh will be rewritten to /nix/store/<hash>-some-bash/bin/sh.
-+# /usr/bin/env gets special treatment so that ".../bin/env python" is
-+# rewritten to /nix/store/<hash>/bin/python.  Interpreters that are
-+# already in the store are left untouched.
-+
-+header() { echo "$1"; }
-+stopNest() { true; }
-+
-+fixupOutputHooks+=('if [ -z "${dontPatchShebangs-}" -a -e "$prefix" ]; then patchShebangs "$prefix"; fi')
-+
-+patchShebangs() {
-+    local dir="$1"
-+    header "patching script interpreter paths in $dir"
-+    local f
-+    local oldPath
-+    local newPath
-+    local arg0
-+    local args
-+    local oldInterpreterLine
-+    local newInterpreterLine
-+
-+    find "$dir" -type f -perm -0100 | while read f; do
-+        if [ "$(head -1 "$f" | head -c+2)" != '#!' ]; then
-+            # missing shebang => not a script
-+            continue
-+        fi
-+
-+        oldInterpreterLine=$(head -1 "$f" | tail -c+3)
-+        read -r oldPath arg0 args <<< "$oldInterpreterLine"
-+
-+        if $(echo "$oldPath" | grep -q "/bin/env$"); then
-+            # Check for unsupported 'env' functionality:
-+            # - options: something starting with a '-'
-+            # - environment variables: foo=bar
-+            if $(echo "$arg0" | grep -q -- "^-.*\|.*=.*"); then
-+                echo "unsupported interpreter directive \"$oldInterpreterLine\" (set dontPatchShebangs=1 and handle shebang patching yourself)"
-+                exit 1
-+            fi
-+            newPath="$(command -v "$arg0" || true)"
-+        else
-+            if [ "$oldPath" = "" ]; then
-+                # If no interpreter is specified linux will use /bin/sh. Set
-+                # oldpath="/bin/sh" so that we get /nix/store/.../sh.
-+                oldPath="/bin/sh"
-+            fi
-+            newPath="$(command -v "$(basename "$oldPath")" || true)"
-+            args="$arg0 $args"
-+        fi
-+
-+        # Strip trailing whitespace introduced when no arguments are present
-+        newInterpreterLine="$(echo "$newPath $args" | sed 's/[[:space:]]*$//')"
-+
-+        if [ -n "$oldPath" -a "${oldPath:0:${#NIX_STORE}}" != "$NIX_STORE" ]; then
-+            if [ -n "$newPath" -a "$newPath" != "$oldPath" ]; then
-+                echo "$f: interpreter directive changed from \"$oldInterpreterLine\" to \"$newInterpreterLine\""
-+                # escape the escape chars so that sed doesn't interpret them
-+                escapedInterpreterLine=$(echo "$newInterpreterLine" | sed 's|\\|\\\\|g')
-+                # Preserve times, see: https://github.com/NixOS/nixpkgs/pull/33281
-+                touch -r "$f" "$f.timestamp"
-+                sed -i -e "1 s|.*|#\!$escapedInterpreterLine|" "$f"
-+                touch -r "$f.timestamp" "$f"
-+                rm "$f.timestamp"
-+            fi
-+        fi
-+    done
-+
-+    stopNest
-+}
-+
-+patchShebangs .
diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
deleted file mode 100644
index 420322fa2e3e..000000000000
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPackages,
-  fetchurl,
-  bison,
-  m4,
-  autoreconfHook,
-  help2man,
-}:
-
-# Avoid 'fetchpatch' to allow 'flex' to be used as a possible 'gcc'
-# dependency during bootstrap. Useful when gcc is built from snapshot
-# or from a git tree (flex lexers are not pre-generated there).
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "flex";
-  version = "2.6.4";
-
-  src = fetchurl {
-    url = "https://github.com/westes/flex/releases/download/v${finalAttrs.version}/flex-${finalAttrs.version}.tar.gz";
-    hash = "sha256-6HquAyvwfCb4WsDtMlCZjDdiHZX4vXSLMfFbM8Re6ZU=";
-  };
-
-  patches = [
-    (fetchurl {
-      # Also upstream, will be part of 2.6.5
-      # https://github.com/westes/flex/commit/24fd0551333e
-      name = "glibc-2.26.patch";
-      url = "https://raw.githubusercontent.com/lede-project/source/0fb14a2b1ab2f82ce63f4437b062229d73d90516/tools/flex/patches/200-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch";
-      hash = "sha256-eSDA0hIIfQbXx0DP1dTQU2uIqBxIXjbB6O+E134g91Y=";
-    })
-    (fetchurl {
-      name = "gcc-15.patch";
-      url = "https://github.com/westes/flex/commit/bf254c75b1e0d2641ebbd7fc85fb183f36a62ea7.patch";
-      hash = "sha256-Bnv23M2K1Qf7pEaEz0ueSNzTCdjMTDiMm+H7JaxUISs=";
-    })
-  ];
-
-  postPatch = ''
-    patchShebangs tests
-  ''
-  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    substituteInPlace Makefile.in --replace-fail "tests" " "
-
-    substituteInPlace doc/Makefile.am --replace-fail 'flex.1: $(top_srcdir)/configure.ac' 'flex.1: '
-  '';
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [
-    autoreconfHook
-    help2man
-  ];
-  buildInputs = [ bison ];
-  propagatedBuildInputs = [ m4 ];
-
-  strictDeps = true;
-
-  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    export ac_cv_func_malloc_0_nonnull=yes
-    export ac_cv_func_realloc_0_nonnull=yes
-  '';
-
-  postConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isCygwin) ''
-    sed -i Makefile -e 's/-no-undefined//;'
-  '';
-
-  dontDisableStatic = stdenv.buildPlatform != stdenv.hostPlatform;
-
-  postInstall = ''
-    ln -s $out/bin/flex $out/bin/lex
-  '';
-
-  __structuredAttrs = true;
-
-  meta = {
-    homepage = "https://github.com/westes/flex";
-    description = "Fast lexical analyser generator";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/servers/sql/mssql/jdbc/default.nix b/pkgs/servers/sql/mssql/jdbc/default.nix
deleted file mode 100644
index 014077667538..000000000000
--- a/pkgs/servers/sql/mssql/jdbc/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mssql-jdbc";
-  version = "13.4.0";
-
-  src = fetchurl {
-    url = "https://github.com/Microsoft/mssql-jdbc/releases/download/v${version}/mssql-jdbc-${version}.jre8.jar";
-    sha256 = "sha256-gba5hgxxO1PCN70x9tZQJRUXgYqD2T5emf3/JQol+NM=";
-  };
-
-  dontUnpack = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/java
-    cp $src $out/share/java/mssql-jdbc.jar
-
-    runHook postInstall
-  '';
-
-  meta = {
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90bf693092f8..2863dfb8e605 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3727,7 +3727,6 @@ with pkgs;
   julia-stable-bin = julia_113-bin;
   julia-bin = julia-stable-bin;
 
-  kotlin = callPackage ../development/compilers/kotlin { };
   lazarus = callPackage ../development/compilers/fpc/lazarus.nix {
     fpc = fpc;
   };
@@ -3876,8 +3875,6 @@ with pkgs;
 
   inherit (ocamlPackages) odig;
 
-  opam = callPackage ../development/tools/ocaml/opam { };
-
   wrapWatcom = callPackage ../development/compilers/open-watcom/wrapper.nix { };
 
   open-watcom-v2-full-unwrapped = open-watcom-v2-unwrapped.override {
@@ -4259,8 +4256,6 @@ with pkgs;
 
   jacinda = haskell.lib.compose.justStaticExecutables haskellPackages.jacinda;
 
-  janet = callPackage ../development/interpreters/janet { };
-
   lambda-lisp-blc = lambda-lisp;
 
   love = love_11;
@@ -4443,7 +4438,6 @@ with pkgs;
     stdenv = stdenvAdapters.makeStaticLibraries stdenv;
   };
 
-  rakudo = callPackage ../development/interpreters/rakudo { };
   inherit (ocamlPackages) reason rtop;
 
   buildRubyGem = callPackage ../development/ruby-modules/gem { };
@@ -4565,7 +4559,6 @@ with pkgs;
 
   guile = guile_3_0;
 
-  mspds = callPackage ../development/misc/msp430/mspds { };
   ### DEVELOPMENT / TOOLS
 
   inherit (callPackage ../development/tools/alloy { })
@@ -4680,7 +4673,6 @@ with pkgs;
   electron-bin = electron_43-bin;
   electron-chromedriver = electron-chromedriver_43;
 
-  autoconf = callPackage ../development/tools/misc/autoconf { };
   automake = automake118x;
 
   automake116x = callPackage ../development/tools/misc/automake/automake-1.16.x.nix { };
@@ -4846,8 +4838,6 @@ with pkgs;
 
   cookiecutter = with python3Packages; toPythonApplication cookiecutter;
 
-  ctags = callPackage ../development/tools/misc/ctags { };
-
   # can't use override - it triggers infinite recursion
   cmakeMinimal = callPackage ../by-name/cm/cmake/package.nix {
     isMinimalBuild = true;
@@ -4943,8 +4933,6 @@ with pkgs;
     haskellPackages.callPackage ../tools/misc/fffuu { }
   );
 
-  flex = callPackage ../development/tools/parsing/flex { };
-
   m4 = gnum4;
 
   gradle-packages = callPackage ../development/tools/build-managers/gradle { };
@@ -4970,8 +4958,6 @@ with pkgs;
 
   jenkins-job-builder = with python3Packages; toPythonApplication jenkins-job-builder;
 
-  kustomize = callPackage ../development/tools/kustomize { };
-
   libtool = libtool_2;
 
   linuxkit = callPackage ../development/tools/misc/linuxkit {
@@ -5209,7 +5195,6 @@ with pkgs;
   acl = callPackage ../development/libraries/acl { };
 
   allegro = allegro4;
-  allegro4 = callPackage ../development/libraries/allegro { };
   ansi2html = with python3.pkgs; toPythonApplication ansi2html;
 
   appstream = callPackage ../development/libraries/appstream { };
@@ -5931,9 +5916,6 @@ with pkgs;
     libxml2
     ;
 
-  libxmlxx = callPackage ../development/libraries/libxmlxx { };
-  libwpe = callPackage ../development/libraries/libwpe { };
-
   luabind = callPackage ../development/libraries/luabind { lua = lua5_1; };
 
   luabind_luajit = luabind.override { lua = luajit; };
@@ -6055,7 +6037,6 @@ with pkgs;
 
   libnghttp2 = nghttp2.lib;
 
-  ngtcp2 = callPackage ../development/libraries/ngtcp2 { };
   nss_latest = callPackage ../development/libraries/nss/latest.nix { };
   nss_esr = callPackage ../development/libraries/nss/esr.nix { };
   nss = nss_esr;
@@ -6510,7 +6491,6 @@ with pkgs;
 
   vtkWithQt6 = vtk.override { withQt6 = true; };
 
-  wayland = callPackage ../development/libraries/wayland { };
   waylandpp = callPackage ../development/libraries/waylandpp {
     graphviz = graphviz-nox;
   };
@@ -7204,7 +7184,6 @@ with pkgs;
     boost = boost179.override { enableShared = false; };
   };
 
-  mssql_jdbc = callPackage ../servers/sql/mssql/jdbc { };
   inherit (callPackage ../servers/mir { })
     mir
     mir_2_15
@@ -8125,7 +8104,6 @@ with pkgs;
 
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
-  cni = callPackage ../applications/networking/cluster/cni { };
   codeblocksFull = codeblocks.override { contribPlugins = true; };
 
   darcs = haskell.lib.compose.disableCabalFlag "library" (
@@ -8218,8 +8196,6 @@ with pkgs;
 
   fvwm = fvwm2;
 
-  gauche = callPackage ../development/interpreters/gauche { };
-
   gimagereader-qt = gimagereader.override {
     withQt6 = true;
   };
@@ -9061,8 +9037,6 @@ with pkgs;
   };
   neovim = wrapNeovim neovim-unwrapped { };
 
-  gnvim-unwrapped = callPackage ../applications/editors/neovim/gnvim { };
-
   virtualbox = callPackage ../applications/virtualization/virtualbox {
     stdenv = stdenv_32bit;
 
