From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak-builder: migrate to by-name
Date: Thu, 05 Nov 2026 13:12:39 +0000
Message-ID: <583611.patch.8ce75d872eb1@nixpkgs.nixlore.dev>
In-Reply-To: <583611@nixpkgs.nixlore.dev>
References: <583611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583611/commits/8ce75d872eb1b92dc91926d8ffb9f279da787706
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/flatpak-builder/fix-paths.patch        | 152 ++++++++++++++++
 .../fl/flatpak-builder/fix-test-paths.patch   | 111 ++++++++++++
 .../fl/flatpak-builder/fix-test-prefix.patch  |  29 +++
 pkgs/by-name/fl/flatpak-builder/package.nix   | 170 ++++++++++++++++++
 .../respect-xml-catalog-files-var.patch       |  13 ++
 .../tools/flatpak-builder/default.nix         | 170 ------------------
 .../tools/flatpak-builder/fix-paths.patch     | 152 ----------------
 .../flatpak-builder/fix-test-paths.patch      | 111 ------------
 .../flatpak-builder/fix-test-prefix.patch     |  29 ---
 .../respect-xml-catalog-files-var.patch       |  13 --
 pkgs/top-level/all-packages.nix               |   4 -
 11 files changed, 475 insertions(+), 479 deletions(-)
 create mode 100644 pkgs/by-name/fl/flatpak-builder/fix-paths.patch
 create mode 100644 pkgs/by-name/fl/flatpak-builder/fix-test-paths.patch
 create mode 100644 pkgs/by-name/fl/flatpak-builder/fix-test-prefix.patch
 create mode 100644 pkgs/by-name/fl/flatpak-builder/package.nix
 create mode 100644 pkgs/by-name/fl/flatpak-builder/respect-xml-catalog-files-var.patch
 delete mode 100644 pkgs/development/tools/flatpak-builder/default.nix
 delete mode 100644 pkgs/development/tools/flatpak-builder/fix-paths.patch
 delete mode 100644 pkgs/development/tools/flatpak-builder/fix-test-paths.patch
 delete mode 100644 pkgs/development/tools/flatpak-builder/fix-test-prefix.patch
 delete mode 100644 pkgs/development/tools/flatpak-builder/respect-xml-catalog-files-var.patch

diff --git a/pkgs/by-name/fl/flatpak-builder/fix-paths.patch b/pkgs/by-name/fl/flatpak-builder/fix-paths.patch
new file mode 100644
index 000000000000..b2ffbf91094a
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder/fix-paths.patch
@@ -0,0 +1,152 @@
+diff --git a/src/builder-context.c b/src/builder-context.c
+index dde12790..3a379297 100644
+--- a/src/builder-context.c
++++ b/src/builder-context.c
+@@ -256,7 +256,7 @@ builder_context_init (BuilderContext *self)
+   g_autofree char *path = NULL;
+ 
+   self->rofiles_file_lock = init;
+-  path = g_find_program_in_path ("rofiles-fuse");
++  path = g_find_program_in_path ("@rofilesfuse@");
+   self->have_rofiles = path != NULL;
+ }
+ 
+@@ -889,7 +889,7 @@ builder_context_enable_rofiles (BuilderContext *self,
+   g_autoptr(GFile) rofiles_base = NULL;
+   g_autoptr(GFile) rofiles_dir = NULL;
+   g_autofree char *tmpdir_name = NULL;
+-  char *argv[] = { "rofiles-fuse",
++  char *argv[] = { "@rofilesfuse@",
+                    "-o",
+                    (
+                     "kernel_cache,entry_timeout=60,attr_timeout=60"
+diff --git a/src/builder-git.c b/src/builder-git.c
+index ef517adb..6ab095f0 100644
+--- a/src/builder-git.c
++++ b/src/builder-git.c
+@@ -44,7 +44,7 @@ git (GFile   *dir,
+   va_list ap;
+ 
+   va_start (ap, error);
+-  res = flatpak_spawn (dir, output, flags, error, "git", ap);
++  res = flatpak_spawn (dir, output, flags, error, "@git@", ap);
+   va_end (ap);
+ 
+   return res;
+@@ -58,7 +58,7 @@ cp (GError **error,
+   va_list ap;
+ 
+   va_start (ap, error);
+-  res = flatpak_spawn (NULL, NULL, 0, error, "cp", ap);
++  res = flatpak_spawn (NULL, NULL, 0, error, "@cp@", ap);
+   va_end (ap);
+ 
+   return res;
+diff --git a/src/builder-source-archive.c b/src/builder-source-archive.c
+index ed66d5b..9ca9486 100644
+--- a/src/builder-source-archive.c
++++ b/src/builder-source-archive.c
+@@ -484,7 +484,7 @@ tar (GFile   *dir,
+   va_list ap;
+
+   va_start (ap, error);
+-  res = flatpak_spawn (dir, NULL, 0, error, "tar", ap);
++  res = flatpak_spawn (dir, NULL, 0, error, "@tar@", ap);
+   va_end (ap);
+
+   return res;
+@@ -496,7 +496,7 @@ unzip (GFile       *dir,
+        GError     **error)
+ {
+   gboolean res;
+-  const char *argv[] = { "bsdunzip", "-q", zip_path, NULL };
++  const char *argv[] = { "@bsdunzip@", "-q", zip_path, NULL };
+
+   res = flatpak_spawnv (dir, NULL, 0, error, argv, NULL);
+
+@@ -522,7 +522,7 @@ unrpm (GFile   *dir,
+        GError **error)
+ {
+   gboolean res;
+-  const gchar *argv[] = { "sh", "-c", "rpm2cpio \"$1\" | cpio -i -d",
++  const gchar *argv[] = { "sh", "-c", "@rpm2cpio@ \"$1\" | @cpio@ -i -d",
+       "sh", /* shell's $0 */
+       rpm_path, /* shell's $1 */
+       NULL };
+@@ -677,7 +677,7 @@ git (GFile   *dir,
+   va_list ap;
+
+   va_start (ap, error);
+-  res = flatpak_spawn (dir, NULL, 0, error, "git", ap);
++  res = flatpak_spawn (dir, NULL, 0, error, "@git@", ap);
+   va_end (ap);
+
+   return res;
+diff --git a/src/builder-source-bzr.c b/src/builder-source-bzr.c
+index ceeec94a..8abe6f53 100644
+--- a/src/builder-source-bzr.c
++++ b/src/builder-source-bzr.c
+@@ -124,7 +124,7 @@ bzr (GFile   *dir,
+   gboolean res;
+   va_list ap;
+ 
+-  brz = g_find_program_in_path ("brz");
++  brz = g_find_program_in_path ("@brz@");
+ 
+   va_start (ap, error);
+   res = flatpak_spawn (dir, output, 0, error, brz ? brz : "bzr", ap);
+diff --git a/src/builder-source-patch.c b/src/builder-source-patch.c
+index 8721e1e4..d7f4d840 100644
+--- a/src/builder-source-patch.c
++++ b/src/builder-source-patch.c
+@@ -250,16 +250,16 @@ patch (GFile      *dir,
+ 
+   args = g_ptr_array_new ();
+   if (use_git) {
+-    g_ptr_array_add (args, "git");
++    g_ptr_array_add (args, "@git@");
+     g_ptr_array_add (args, "apply");
+     g_ptr_array_add (args, "-v");
+   } else if (use_git_am) {
+-    g_ptr_array_add (args, "git");
++    g_ptr_array_add (args, "@git@");
+     g_ptr_array_add (args, "am");
+     g_ptr_array_add (args, "--keep-cr");
+     g_ptr_array_add (args, "--no-gpg-sign");
+   } else {
+-    g_ptr_array_add (args, "patch");
++    g_ptr_array_add (args, "@patch@");
+   }
+   for (i = 0; extra_options != NULL && extra_options[i] != NULL; i++)
+     g_ptr_array_add (args, (gchar *) extra_options[i]);
+diff --git a/src/builder-utils.c b/src/builder-utils.c
+index f1c06db5..2e3347c5 100644
+--- a/src/builder-utils.c
++++ b/src/builder-utils.c
+@@ -149,7 +149,7 @@ strip (GError **error,
+   va_list ap;
+ 
+   va_start (ap, error);
+-  res = flatpak_spawn (NULL, NULL, 0, error, "strip", ap);
++  res = flatpak_spawn (NULL, NULL, 0, error, "@strip@", ap);
+   va_end (ap);
+ 
+   return res;
+@@ -163,7 +163,7 @@ eu_strip (GError **error,
+   va_list ap;
+ 
+   va_start (ap, error);
+-  res = flatpak_spawn (NULL, NULL, 0, error, "eu-strip", ap);
++  res = flatpak_spawn (NULL, NULL, 0, error, "@eustrip@", ap);
+   va_end (ap);
+ 
+   return res;
+@@ -177,7 +177,7 @@ eu_elfcompress (GError **error,
+   va_list ap;
+ 
+   va_start (ap, error);
+-  res = flatpak_spawn (NULL, NULL, 0, error, "eu-elfcompress", ap);
++  res = flatpak_spawn (NULL, NULL, 0, error, "@euelfcompress@", ap);
+   va_end (ap);
+ 
+   return res;
diff --git a/pkgs/by-name/fl/flatpak-builder/fix-test-paths.patch b/pkgs/by-name/fl/flatpak-builder/fix-test-paths.patch
new file mode 100644
index 000000000000..d107ef738d03
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder/fix-test-paths.patch
@@ -0,0 +1,111 @@
+--- a/tests/libtest.sh
++++ b/tests/libtest.sh
+@@ -301,7 +301,7 @@
+ }
+ 
+ skip_without_python2 () {
+-    if ! test -f /usr/bin/python2 || ! /usr/bin/python2 -c "import sys; sys.exit(0 if sys.version_info >= (2, 7) else 1)" ; then
++    if true ; then
+         echo "1..0 # SKIP this test requires /usr/bin/python2 (2.7) support"
+         exit 0
+     fi
+--- a/tests/make-test-runtime.sh
++++ b/tests/make-test-runtime.sh
+@@ -26,6 +26,7 @@
+ PATH="$PATH:/usr/sbin:/sbin"
+ 
+ # Add bash and dependencies
++mkdir -p ${DIR}/nix/store
+ mkdir -p ${DIR}/usr/bin
+ mkdir -p ${DIR}/usr/lib
+ ln -s ../lib ${DIR}/usr/lib64
+@@ -35,73 +36,28 @@
+ else
+     cp `which ldconfig` ${DIR}/usr/bin
+ fi
+-LIBS=`mktemp`
+-BINS=`mktemp`
+-
+-add_bin() {
+-    local f=$1
+-    shift
+-
+-    if grep -qFe "${f}" $BINS; then
+-        # Already handled
+-        return 0
+-    fi
+-
+-    echo $f >> $BINS
+-
+-    # Add library dependencies
+-    (ldd "${f}" | sed "s/.* => //"  | awk '{ print $1}' | grep ^/ | sort -u -o $LIBS $LIBS -)  || true
+-
+-    local shebang=$(sed -n '1s/^#!\([^ ]*\).*/\1/p' "${f}")
+-    if [ x$shebang != x ]; then
+-        add_bin "$shebang"
+-    fi
+-}
+ 
+ for i in $@; do
+-    I=`which $i`
+-    add_bin $I
+-    if test $i == python2; then
+-        mkdir -p ${DIR}/usr/lib/python2.7/lib-dynload
+-        # This is a hardcoded minimal set of modules we need in the current tests.
+-        # Pretty hacky stuff. Add modules as needed.
+-        PYDIR=/usr/lib/python2.7
+-        if test -d /usr/lib64/python2.7; then PYDIR=/usr/lib64/python2.7; fi
+-        for py in site os stat posixpath genericpath warnings \
+-                       linecache types UserDict abc _abcoll \
+-                       _weakrefset copy_reg traceback sysconfig \
+-                       re sre_compile sre_parse sre_constants \
+-                       _sysconfigdata ; do
+-            cp ${PYDIR}/$py.py ${DIR}/usr/lib/python2.7
+-        done
+-        # These might not exist, depending how Python was configured; and the
+-        # part after ${so} might be "module" or ".x86_64-linux-gnu" or
+-        # something else
+-        for so in _locale strop ; do
+-            cp ${PYDIR}/lib-dynload/${so}*.so ${DIR}/usr/lib/python2.7/lib-dynload || :
+-        done
+-        for plat in $( cd ${PYDIR} && echo plat-* ); do
+-            test -e ${PYDIR}/${plat} || continue
+-            mkdir -p ${DIR}/usr/lib/python2.7/${plat}
+-            cp ${PYDIR}/${plat}/*.py ${DIR}/usr/lib/python2.7/${plat}/
+-        done
+-    fi
+-done
+-for i in `cat $BINS`; do
+-    echo Adding binary $i 1>&2
+-    cp "$i" ${DIR}/usr/bin/
+-done
+-for i in `cat $LIBS`; do
+-    echo Adding library $i 1>&2
+-    cp "$i" ${DIR}/usr/lib/
++    I=$(readlink -f $(which $i))
++    requisites=$(nix-store --query --requisites "$I")
++    for r in $requisites; do
++        # a single store item can be needed by multiple paths, no need to copy it again
++        if [ ! -e ${DIR}/$r ]; then
++            cp -r $r ${DIR}/$r
++        fi
++    done
++    ln -s $I ${DIR}/usr/bin/$i
+ done
+ ln -s bash ${DIR}/usr/bin/sh
+ 
+-# We copy the C.UTF8 locale and call it en_US. Its a bit of a lie, but
+-# the real en_US locale is often not available, because its in the
+-# local archive.
++mv ${DIR}/nix/store ${DIR}/usr/store # files outside /usr are not permitted, we will have to replace /nix/store with /usr/store
++chmod -R u+w ${DIR} # nix store has read-only directories which would cause problems during clean-up, files need to be writable for sed
++find ${DIR} -type f -print0 | xargs -0 sed -i 's~/nix/store/~/usr/store/~g' # replace hardcoded paths
++find ${DIR} -type l | xargs -I '{}' sh -c 'tg="$(readlink "$1")"; newtg="${tg#/nix/store/}"; if [ "$tg" != "$newtg" ]; then ln -fs "/usr/store/$newtg" "$1"; fi' -- '{}' # replace symlink targets
++
++# We copy the whole locale archive because we do not have C.UTF8 locale
+ mkdir -p ${DIR}/usr/lib/locale/
+-cp -r /usr/lib/locale/C.* ${DIR}/usr/lib/locale/en_US
++cp @glibcLocales@/lib/locale/locale-archive ${DIR}/usr/lib/locale/locale-archive
+ 
+ if [ x$COLLECTION_ID != x ]; then
+     collection_args=--collection-id=${COLLECTION_ID}
diff --git a/pkgs/by-name/fl/flatpak-builder/fix-test-prefix.patch b/pkgs/by-name/fl/flatpak-builder/fix-test-prefix.patch
new file mode 100644
index 000000000000..fcfc5dcaddcf
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder/fix-test-prefix.patch
@@ -0,0 +1,29 @@
+diff --git a/meson_options.txt b/meson_options.txt
+index d5a0bd22..7d69d3d2 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -22,6 +22,12 @@ option(
+   value: true,
+   description: 'Whether to build and run unit tests'
+ )
++option(
++  'installed_test_prefix',
++  type: 'string',
++  value: '',
++  description: 'Prefix for installed tests'
++)
+ option(
+   'fuse',
+   type: 'combo',
+diff --git a/tests/meson.build b/tests/meson.build
+index 6ec405d1..f43c165c 100644
+--- a/tests/meson.build
++++ b/tests/meson.build
+@@ -1,5 +1,5 @@
+-installed_testdir = get_option('prefix') / get_option('libexecdir') / 'installed-tests' / 'flatpak-builder'
+-installed_tests_metadir = get_option('prefix') / get_option('datadir') / 'installed-tests' / 'flatpak-builder'
++installed_testdir = get_option('installed_test_prefix') / get_option('libexecdir') / 'installed-tests' / 'flatpak-builder'
++installed_tests_metadir = get_option('installed_test_prefix') / get_option('datadir') / 'installed-tests' / 'flatpak-builder'
+
+ test_env = environment()
+ test_env.set('FLATPAK_TESTS_DEBUG', '1')
diff --git a/pkgs/by-name/fl/flatpak-builder/package.nix b/pkgs/by-name/fl/flatpak-builder/package.nix
new file mode 100644
index 000000000000..97c69d818e29
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder/package.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  replaceVars,
+  nixosTests,
+
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  gettext,
+  libxml2,
+  libxslt,
+  pkg-config,
+  xmlto,
+  meson,
+  ninja,
+  gnome,
+  librsvg,
+  makeWrapper,
+
+  acl,
+  appstream,
+  breezy,
+  binutils-unwrapped,
+  bzip2,
+  coreutils,
+  cpio,
+  curl,
+  debugedit,
+  elfutils,
+  flatpak,
+  gitMinimal,
+  glib,
+  glibcLocales,
+  gnumake,
+  gnupg,
+  gnutar,
+  json-glib,
+  libarchive,
+  libcap,
+  libyaml,
+  ostree,
+  patch,
+  rpm,
+  attr,
+}:
+
+let
+  gdkPixbufLoadersCache = gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+    extraLoaders = [ librsvg ];
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flatpak-builder";
+  version = "1.4.10";
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+    "installedTests"
+  ];
+
+  # fetchFromGitHub fetches an archive which does not contain the full source (https://github.com/flatpak/flatpak-builder/issues/558)
+  src = fetchurl {
+    url = "https://github.com/flatpak/flatpak-builder/releases/download/${finalAttrs.version}/flatpak-builder-${finalAttrs.version}.tar.xz";
+    hash = "sha256-sXIQeMBpfIyh19uWUjK1CdGqh/aLTa43jrUAvd3bnME=";
+  };
+
+  patches = [
+    # patch taken from gtk_doc
+    ./respect-xml-catalog-files-var.patch
+
+    # Hardcode paths
+    (replaceVars ./fix-paths.patch {
+      brz = "${breezy}/bin/brz";
+      cp = "${coreutils}/bin/cp";
+      patch = "${patch}/bin/patch";
+      tar = "${gnutar}/bin/tar";
+      bsdunzip = "${libarchive}/bin/bsdunzip";
+      rpm2cpio = "${rpm}/bin/rpm2cpio";
+      cpio = "${cpio}/bin/cpio";
+      git = "${gitMinimal}/bin/git";
+      rofilesfuse = "${ostree}/bin/rofiles-fuse";
+      strip = "${binutils-unwrapped}/bin/strip";
+      eustrip = "${elfutils}/bin/eu-strip";
+      euelfcompress = "${elfutils}/bin/eu-elfcompress";
+    })
+
+    (replaceVars ./fix-test-paths.patch {
+      inherit glibcLocales;
+    })
+    ./fix-test-prefix.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    docbook_xml_dtd_45
+    docbook_xsl
+    gettext
+    libxml2
+    libxslt
+    pkg-config
+    xmlto
+    makeWrapper
+  ];
+
+  buildInputs = [
+    acl
+    appstream
+    bzip2
+    curl
+    debugedit
+    elfutils
+    flatpak
+    glib
+    json-glib
+    libcap
+    libxml2
+    libyaml
+    ostree
+  ];
+
+  mesonFlags = [
+    "-Dinstalled_tests=true"
+    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
+  ];
+
+  # Some scripts used by tests  need to use shebangs that are available in Flatpak runtimes.
+  dontPatchShebangs = true;
+
+  enableParallelBuilding = true;
+
+  # Installed tests
+  postFixup =
+    let
+      installed_testdir = "${placeholder "installedTests"}/libexec/installed-tests/flatpak-builder";
+    in
+    ''
+      for file in ${installed_testdir}/{test-builder.sh,test-builder-python.sh,test-builder-deprecated.sh}; do
+        patchShebangs $file
+      done
+      wrapProgram $out/bin/flatpak-builder --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufLoadersCache}
+    '';
+
+  passthru = {
+    installedTestsDependencies = [
+      gnupg
+      ostree
+      gnumake
+      attr
+      libxml2
+      appstream
+    ];
+
+    tests = {
+      installedTests = nixosTests.installed-tests.flatpak-builder;
+    };
+  };
+
+  meta = {
+    description = "Tool to build flatpaks from source";
+    mainProgram = "flatpak-builder";
+    homepage = "https://github.com/flatpak/flatpak-builder";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/fl/flatpak-builder/respect-xml-catalog-files-var.patch b/pkgs/by-name/fl/flatpak-builder/respect-xml-catalog-files-var.patch
new file mode 100644
index 000000000000..0e259aebd8a5
--- /dev/null
+++ b/pkgs/by-name/fl/flatpak-builder/respect-xml-catalog-files-var.patch
@@ -0,0 +1,13 @@
+--- a/acinclude.m4
++++ b/acinclude.m4
+@@ -40,8 +40,8 @@
+ [
+   AC_REQUIRE([JH_PATH_XML_CATALOG],[JH_PATH_XML_CATALOG(,[:])])dnl
+   AC_MSG_CHECKING([for ifelse([$2],,[$1],[$2]) in XML catalog])
+-  if $jh_found_xmlcatalog && \
+-     AC_RUN_LOG([$XMLCATALOG --noout "$XML_CATALOG_FILE" "$1" >&2]); then
++  # empty argument forces libxml to use XML_CATALOG_FILES variable
++  if AC_RUN_LOG([$XMLCATALOG --noout "" "$1" >&2]); then
+     AC_MSG_RESULT([found])
+     ifelse([$3],,,[$3
+ ])dnl
diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
deleted file mode 100644
index f5a0641f840b..000000000000
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ /dev/null
@@ -1,170 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  replaceVars,
-  nixosTests,
-
-  docbook_xml_dtd_45,
-  docbook_xsl,
-  gettext,
-  libxml2,
-  libxslt,
-  pkg-config,
-  xmlto,
-  meson,
-  ninja,
-  gnome,
-  librsvg,
-  makeWrapper,
-
-  acl,
-  appstream,
-  breezy,
-  binutils,
-  bzip2,
-  coreutils,
-  cpio,
-  curl,
-  debugedit,
-  elfutils,
-  flatpak,
-  gitMinimal,
-  glib,
-  glibcLocales,
-  gnumake,
-  gnupg,
-  gnutar,
-  json-glib,
-  libarchive,
-  libcap,
-  libyaml,
-  ostree,
-  patch,
-  rpm,
-  attr,
-}:
-
-let
-  gdkPixbufLoadersCache = gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
-    extraLoaders = [ librsvg ];
-  };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "flatpak-builder";
-  version = "1.4.10";
-
-  outputs = [
-    "out"
-    "doc"
-    "man"
-    "installedTests"
-  ];
-
-  # fetchFromGitHub fetches an archive which does not contain the full source (https://github.com/flatpak/flatpak-builder/issues/558)
-  src = fetchurl {
-    url = "https://github.com/flatpak/flatpak-builder/releases/download/${finalAttrs.version}/flatpak-builder-${finalAttrs.version}.tar.xz";
-    hash = "sha256-sXIQeMBpfIyh19uWUjK1CdGqh/aLTa43jrUAvd3bnME=";
-  };
-
-  patches = [
-    # patch taken from gtk_doc
-    ./respect-xml-catalog-files-var.patch
-
-    # Hardcode paths
-    (replaceVars ./fix-paths.patch {
-      brz = "${breezy}/bin/brz";
-      cp = "${coreutils}/bin/cp";
-      patch = "${patch}/bin/patch";
-      tar = "${gnutar}/bin/tar";
-      bsdunzip = "${libarchive}/bin/bsdunzip";
-      rpm2cpio = "${rpm}/bin/rpm2cpio";
-      cpio = "${cpio}/bin/cpio";
-      git = "${gitMinimal}/bin/git";
-      rofilesfuse = "${ostree}/bin/rofiles-fuse";
-      strip = "${binutils}/bin/strip";
-      eustrip = "${elfutils}/bin/eu-strip";
-      euelfcompress = "${elfutils}/bin/eu-elfcompress";
-    })
-
-    (replaceVars ./fix-test-paths.patch {
-      inherit glibcLocales;
-    })
-    ./fix-test-prefix.patch
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    docbook_xml_dtd_45
-    docbook_xsl
-    gettext
-    libxml2
-    libxslt
-    pkg-config
-    xmlto
-    makeWrapper
-  ];
-
-  buildInputs = [
-    acl
-    appstream
-    bzip2
-    curl
-    debugedit
-    elfutils
-    flatpak
-    glib
-    json-glib
-    libcap
-    libxml2
-    libyaml
-    ostree
-  ];
-
-  mesonFlags = [
-    "-Dinstalled_tests=true"
-    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
-  ];
-
-  # Some scripts used by tests  need to use shebangs that are available in Flatpak runtimes.
-  dontPatchShebangs = true;
-
-  enableParallelBuilding = true;
-
-  # Installed tests
-  postFixup =
-    let
-      installed_testdir = "${placeholder "installedTests"}/libexec/installed-tests/flatpak-builder";
-    in
-    ''
-      for file in ${installed_testdir}/{test-builder.sh,test-builder-python.sh,test-builder-deprecated.sh}; do
-        patchShebangs $file
-      done
-      wrapProgram $out/bin/flatpak-builder --set GDK_PIXBUF_MODULE_FILE ${gdkPixbufLoadersCache}
-    '';
-
-  passthru = {
-    installedTestsDependencies = [
-      gnupg
-      ostree
-      gnumake
-      attr
-      libxml2
-      appstream
-    ];
-
-    tests = {
-      installedTests = nixosTests.installed-tests.flatpak-builder;
-    };
-  };
-
-  meta = {
-    description = "Tool to build flatpaks from source";
-    mainProgram = "flatpak-builder";
-    homepage = "https://github.com/flatpak/flatpak-builder";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/development/tools/flatpak-builder/fix-paths.patch b/pkgs/development/tools/flatpak-builder/fix-paths.patch
deleted file mode 100644
index b2ffbf91094a..000000000000
--- a/pkgs/development/tools/flatpak-builder/fix-paths.patch
+++ /dev/null
@@ -1,152 +0,0 @@
-diff --git a/src/builder-context.c b/src/builder-context.c
-index dde12790..3a379297 100644
---- a/src/builder-context.c
-+++ b/src/builder-context.c
-@@ -256,7 +256,7 @@ builder_context_init (BuilderContext *self)
-   g_autofree char *path = NULL;
- 
-   self->rofiles_file_lock = init;
--  path = g_find_program_in_path ("rofiles-fuse");
-+  path = g_find_program_in_path ("@rofilesfuse@");
-   self->have_rofiles = path != NULL;
- }
- 
-@@ -889,7 +889,7 @@ builder_context_enable_rofiles (BuilderContext *self,
-   g_autoptr(GFile) rofiles_base = NULL;
-   g_autoptr(GFile) rofiles_dir = NULL;
-   g_autofree char *tmpdir_name = NULL;
--  char *argv[] = { "rofiles-fuse",
-+  char *argv[] = { "@rofilesfuse@",
-                    "-o",
-                    (
-                     "kernel_cache,entry_timeout=60,attr_timeout=60"
-diff --git a/src/builder-git.c b/src/builder-git.c
-index ef517adb..6ab095f0 100644
---- a/src/builder-git.c
-+++ b/src/builder-git.c
-@@ -44,7 +44,7 @@ git (GFile   *dir,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (dir, output, flags, error, "git", ap);
-+  res = flatpak_spawn (dir, output, flags, error, "@git@", ap);
-   va_end (ap);
- 
-   return res;
-@@ -58,7 +58,7 @@ cp (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "cp", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@cp@", ap);
-   va_end (ap);
- 
-   return res;
-diff --git a/src/builder-source-archive.c b/src/builder-source-archive.c
-index ed66d5b..9ca9486 100644
---- a/src/builder-source-archive.c
-+++ b/src/builder-source-archive.c
-@@ -484,7 +484,7 @@ tar (GFile   *dir,
-   va_list ap;
-
-   va_start (ap, error);
--  res = flatpak_spawn (dir, NULL, 0, error, "tar", ap);
-+  res = flatpak_spawn (dir, NULL, 0, error, "@tar@", ap);
-   va_end (ap);
-
-   return res;
-@@ -496,7 +496,7 @@ unzip (GFile       *dir,
-        GError     **error)
- {
-   gboolean res;
--  const char *argv[] = { "bsdunzip", "-q", zip_path, NULL };
-+  const char *argv[] = { "@bsdunzip@", "-q", zip_path, NULL };
-
-   res = flatpak_spawnv (dir, NULL, 0, error, argv, NULL);
-
-@@ -522,7 +522,7 @@ unrpm (GFile   *dir,
-        GError **error)
- {
-   gboolean res;
--  const gchar *argv[] = { "sh", "-c", "rpm2cpio \"$1\" | cpio -i -d",
-+  const gchar *argv[] = { "sh", "-c", "@rpm2cpio@ \"$1\" | @cpio@ -i -d",
-       "sh", /* shell's $0 */
-       rpm_path, /* shell's $1 */
-       NULL };
-@@ -677,7 +677,7 @@ git (GFile   *dir,
-   va_list ap;
-
-   va_start (ap, error);
--  res = flatpak_spawn (dir, NULL, 0, error, "git", ap);
-+  res = flatpak_spawn (dir, NULL, 0, error, "@git@", ap);
-   va_end (ap);
-
-   return res;
-diff --git a/src/builder-source-bzr.c b/src/builder-source-bzr.c
-index ceeec94a..8abe6f53 100644
---- a/src/builder-source-bzr.c
-+++ b/src/builder-source-bzr.c
-@@ -124,7 +124,7 @@ bzr (GFile   *dir,
-   gboolean res;
-   va_list ap;
- 
--  brz = g_find_program_in_path ("brz");
-+  brz = g_find_program_in_path ("@brz@");
- 
-   va_start (ap, error);
-   res = flatpak_spawn (dir, output, 0, error, brz ? brz : "bzr", ap);
-diff --git a/src/builder-source-patch.c b/src/builder-source-patch.c
-index 8721e1e4..d7f4d840 100644
---- a/src/builder-source-patch.c
-+++ b/src/builder-source-patch.c
-@@ -250,16 +250,16 @@ patch (GFile      *dir,
- 
-   args = g_ptr_array_new ();
-   if (use_git) {
--    g_ptr_array_add (args, "git");
-+    g_ptr_array_add (args, "@git@");
-     g_ptr_array_add (args, "apply");
-     g_ptr_array_add (args, "-v");
-   } else if (use_git_am) {
--    g_ptr_array_add (args, "git");
-+    g_ptr_array_add (args, "@git@");
-     g_ptr_array_add (args, "am");
-     g_ptr_array_add (args, "--keep-cr");
-     g_ptr_array_add (args, "--no-gpg-sign");
-   } else {
--    g_ptr_array_add (args, "patch");
-+    g_ptr_array_add (args, "@patch@");
-   }
-   for (i = 0; extra_options != NULL && extra_options[i] != NULL; i++)
-     g_ptr_array_add (args, (gchar *) extra_options[i]);
-diff --git a/src/builder-utils.c b/src/builder-utils.c
-index f1c06db5..2e3347c5 100644
---- a/src/builder-utils.c
-+++ b/src/builder-utils.c
-@@ -149,7 +149,7 @@ strip (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "strip", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@strip@", ap);
-   va_end (ap);
- 
-   return res;
-@@ -163,7 +163,7 @@ eu_strip (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "eu-strip", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@eustrip@", ap);
-   va_end (ap);
- 
-   return res;
-@@ -177,7 +177,7 @@ eu_elfcompress (GError **error,
-   va_list ap;
- 
-   va_start (ap, error);
--  res = flatpak_spawn (NULL, NULL, 0, error, "eu-elfcompress", ap);
-+  res = flatpak_spawn (NULL, NULL, 0, error, "@euelfcompress@", ap);
-   va_end (ap);
- 
-   return res;
diff --git a/pkgs/development/tools/flatpak-builder/fix-test-paths.patch b/pkgs/development/tools/flatpak-builder/fix-test-paths.patch
deleted file mode 100644
index d107ef738d03..000000000000
--- a/pkgs/development/tools/flatpak-builder/fix-test-paths.patch
+++ /dev/null
@@ -1,111 +0,0 @@
---- a/tests/libtest.sh
-+++ b/tests/libtest.sh
-@@ -301,7 +301,7 @@
- }
- 
- skip_without_python2 () {
--    if ! test -f /usr/bin/python2 || ! /usr/bin/python2 -c "import sys; sys.exit(0 if sys.version_info >= (2, 7) else 1)" ; then
-+    if true ; then
-         echo "1..0 # SKIP this test requires /usr/bin/python2 (2.7) support"
-         exit 0
-     fi
---- a/tests/make-test-runtime.sh
-+++ b/tests/make-test-runtime.sh
-@@ -26,6 +26,7 @@
- PATH="$PATH:/usr/sbin:/sbin"
- 
- # Add bash and dependencies
-+mkdir -p ${DIR}/nix/store
- mkdir -p ${DIR}/usr/bin
- mkdir -p ${DIR}/usr/lib
- ln -s ../lib ${DIR}/usr/lib64
-@@ -35,73 +36,28 @@
- else
-     cp `which ldconfig` ${DIR}/usr/bin
- fi
--LIBS=`mktemp`
--BINS=`mktemp`
--
--add_bin() {
--    local f=$1
--    shift
--
--    if grep -qFe "${f}" $BINS; then
--        # Already handled
--        return 0
--    fi
--
--    echo $f >> $BINS
--
--    # Add library dependencies
--    (ldd "${f}" | sed "s/.* => //"  | awk '{ print $1}' | grep ^/ | sort -u -o $LIBS $LIBS -)  || true
--
--    local shebang=$(sed -n '1s/^#!\([^ ]*\).*/\1/p' "${f}")
--    if [ x$shebang != x ]; then
--        add_bin "$shebang"
--    fi
--}
- 
- for i in $@; do
--    I=`which $i`
--    add_bin $I
--    if test $i == python2; then
--        mkdir -p ${DIR}/usr/lib/python2.7/lib-dynload
--        # This is a hardcoded minimal set of modules we need in the current tests.
--        # Pretty hacky stuff. Add modules as needed.
--        PYDIR=/usr/lib/python2.7
--        if test -d /usr/lib64/python2.7; then PYDIR=/usr/lib64/python2.7; fi
--        for py in site os stat posixpath genericpath warnings \
--                       linecache types UserDict abc _abcoll \
--                       _weakrefset copy_reg traceback sysconfig \
--                       re sre_compile sre_parse sre_constants \
--                       _sysconfigdata ; do
--            cp ${PYDIR}/$py.py ${DIR}/usr/lib/python2.7
--        done
--        # These might not exist, depending how Python was configured; and the
--        # part after ${so} might be "module" or ".x86_64-linux-gnu" or
--        # something else
--        for so in _locale strop ; do
--            cp ${PYDIR}/lib-dynload/${so}*.so ${DIR}/usr/lib/python2.7/lib-dynload || :
--        done
--        for plat in $( cd ${PYDIR} && echo plat-* ); do
--            test -e ${PYDIR}/${plat} || continue
--            mkdir -p ${DIR}/usr/lib/python2.7/${plat}
--            cp ${PYDIR}/${plat}/*.py ${DIR}/usr/lib/python2.7/${plat}/
--        done
--    fi
--done
--for i in `cat $BINS`; do
--    echo Adding binary $i 1>&2
--    cp "$i" ${DIR}/usr/bin/
--done
--for i in `cat $LIBS`; do
--    echo Adding library $i 1>&2
--    cp "$i" ${DIR}/usr/lib/
-+    I=$(readlink -f $(which $i))
-+    requisites=$(nix-store --query --requisites "$I")
-+    for r in $requisites; do
-+        # a single store item can be needed by multiple paths, no need to copy it again
-+        if [ ! -e ${DIR}/$r ]; then
-+            cp -r $r ${DIR}/$r
-+        fi
-+    done
-+    ln -s $I ${DIR}/usr/bin/$i
- done
- ln -s bash ${DIR}/usr/bin/sh
- 
--# We copy the C.UTF8 locale and call it en_US. Its a bit of a lie, but
--# the real en_US locale is often not available, because its in the
--# local archive.
-+mv ${DIR}/nix/store ${DIR}/usr/store # files outside /usr are not permitted, we will have to replace /nix/store with /usr/store
-+chmod -R u+w ${DIR} # nix store has read-only directories which would cause problems during clean-up, files need to be writable for sed
-+find ${DIR} -type f -print0 | xargs -0 sed -i 's~/nix/store/~/usr/store/~g' # replace hardcoded paths
-+find ${DIR} -type l | xargs -I '{}' sh -c 'tg="$(readlink "$1")"; newtg="${tg#/nix/store/}"; if [ "$tg" != "$newtg" ]; then ln -fs "/usr/store/$newtg" "$1"; fi' -- '{}' # replace symlink targets
-+
-+# We copy the whole locale archive because we do not have C.UTF8 locale
- mkdir -p ${DIR}/usr/lib/locale/
--cp -r /usr/lib/locale/C.* ${DIR}/usr/lib/locale/en_US
-+cp @glibcLocales@/lib/locale/locale-archive ${DIR}/usr/lib/locale/locale-archive
- 
- if [ x$COLLECTION_ID != x ]; then
-     collection_args=--collection-id=${COLLECTION_ID}
diff --git a/pkgs/development/tools/flatpak-builder/fix-test-prefix.patch b/pkgs/development/tools/flatpak-builder/fix-test-prefix.patch
deleted file mode 100644
index fcfc5dcaddcf..000000000000
--- a/pkgs/development/tools/flatpak-builder/fix-test-prefix.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/meson_options.txt b/meson_options.txt
-index d5a0bd22..7d69d3d2 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -22,6 +22,12 @@ option(
-   value: true,
-   description: 'Whether to build and run unit tests'
- )
-+option(
-+  'installed_test_prefix',
-+  type: 'string',
-+  value: '',
-+  description: 'Prefix for installed tests'
-+)
- option(
-   'fuse',
-   type: 'combo',
-diff --git a/tests/meson.build b/tests/meson.build
-index 6ec405d1..f43c165c 100644
---- a/tests/meson.build
-+++ b/tests/meson.build
-@@ -1,5 +1,5 @@
--installed_testdir = get_option('prefix') / get_option('libexecdir') / 'installed-tests' / 'flatpak-builder'
--installed_tests_metadir = get_option('prefix') / get_option('datadir') / 'installed-tests' / 'flatpak-builder'
-+installed_testdir = get_option('installed_test_prefix') / get_option('libexecdir') / 'installed-tests' / 'flatpak-builder'
-+installed_tests_metadir = get_option('installed_test_prefix') / get_option('datadir') / 'installed-tests' / 'flatpak-builder'
-
- test_env = environment()
- test_env.set('FLATPAK_TESTS_DEBUG', '1')
diff --git a/pkgs/development/tools/flatpak-builder/respect-xml-catalog-files-var.patch b/pkgs/development/tools/flatpak-builder/respect-xml-catalog-files-var.patch
deleted file mode 100644
index 0e259aebd8a5..000000000000
--- a/pkgs/development/tools/flatpak-builder/respect-xml-catalog-files-var.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/acinclude.m4
-+++ b/acinclude.m4
-@@ -40,8 +40,8 @@
- [
-   AC_REQUIRE([JH_PATH_XML_CATALOG],[JH_PATH_XML_CATALOG(,[:])])dnl
-   AC_MSG_CHECKING([for ifelse([$2],,[$1],[$2]) in XML catalog])
--  if $jh_found_xmlcatalog && \
--     AC_RUN_LOG([$XMLCATALOG --noout "$XML_CATALOG_FILE" "$1" >&2]); then
-+  # empty argument forces libxml to use XML_CATALOG_FILES variable
-+  if AC_RUN_LOG([$XMLCATALOG --noout "" "$1" >&2]); then
-     AC_MSG_RESULT([found])
-     ifelse([$3],,,[$3
- ])dnl
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51d1f3b1a190..3447e705f7ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1899,10 +1899,6 @@ with pkgs;
 
   fabric = with python3Packages; toPythonApplication fabric;
 
-  flatpak-builder = callPackage ../development/tools/flatpak-builder {
-    binutils = binutils-unwrapped;
-  };
-
   bsd-fingerd = bsd-finger.override {
     buildProduct = "daemon";
   };
