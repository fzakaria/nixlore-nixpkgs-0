From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] sourceHighlight: rename to source-highlight
Date: Mon, 22 Jun 2026 21:09:40 +0000
Message-ID: <534382.patch.b289c52d1801@nixpkgs.nixlore.dev>
In-Reply-To: <534382@nixpkgs.nixlore.dev>
References: <534382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534382/commits/b289c52d1801be0c90c326a3f42a1dbd386d7f6c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asciidoc/package.nix          |   4 +-
 pkgs/by-name/cd/cdimgtools/package.nix        |   4 +-
 pkgs/by-name/gd/gdb/package.nix               |   4 +-
 pkgs/by-name/ig/igraph/package.nix            |   4 +-
 pkgs/by-name/ig/igraph_0/package.nix          |   4 +-
 pkgs/by-name/li/libnl/package.nix             |   4 +-
 pkgs/by-name/li/libtracefs/package.nix        |   4 +-
 ...gcc16-disambiguate-regex-ranges-test.patch |  57 ++++++++++
 pkgs/by-name/so/source-highlight/package.nix  | 106 ++++++++++++++++++
 ...gcc16-disambiguate-regex-ranges-test.patch |  57 ----------
 pkgs/by-name/so/sourceHighlight/package.nix   | 106 ------------------
 pkgs/by-name/tr/trace-cmd/package.nix         |   4 +-
 .../compilers/gnat-bootstrap/default.nix      |   4 +-
 .../rocm-modules/rocgdb/default.nix           |   4 +-
 pkgs/top-level/aliases.nix                    |   1 +
 15 files changed, 184 insertions(+), 183 deletions(-)
 create mode 100644 pkgs/by-name/so/source-highlight/gcc16-disambiguate-regex-ranges-test.patch
 create mode 100644 pkgs/by-name/so/source-highlight/package.nix
 delete mode 100644 pkgs/by-name/so/sourceHighlight/gcc16-disambiguate-regex-ranges-test.patch
 delete mode 100644 pkgs/by-name/so/sourceHighlight/package.nix

diff --git a/pkgs/by-name/as/asciidoc/package.nix b/pkgs/by-name/as/asciidoc/package.nix
index 59207d51cc47..e0de77a8309c 100644
--- a/pkgs/by-name/as/asciidoc/package.nix
+++ b/pkgs/by-name/as/asciidoc/package.nix
@@ -7,7 +7,7 @@
   autoreconfHook,
   installShellFiles,
   enableStandardFeatures ? false,
-  sourceHighlight,
+  source-highlight,
   highlight,
   graphviz,
   texliveMinimal,
@@ -249,7 +249,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
             -e "s|run('convert|run('${imagemagick.out}/bin/convert|g" \
             -i "asciidoc/resources/filters/music/music2png.py"
 
-        sed -e 's|filter="source-highlight|filter="${sourceHighlight}/bin/source-highlight|' \
+        sed -e 's|filter="source-highlight|filter="${source-highlight}/bin/source-highlight|' \
             -e 's|filter="highlight|filter="${highlight}/bin/highlight|' \
             -e 's|filter="pygmentize|filter="${pygments}/bin/pygmentize|' \
             -i "asciidoc/resources/filters/source/source-highlight-filter.conf"
diff --git a/pkgs/by-name/cd/cdimgtools/package.nix b/pkgs/by-name/cd/cdimgtools/package.nix
index cce53c313608..462b46d77952 100644
--- a/pkgs/by-name/cd/cdimgtools/package.nix
+++ b/pkgs/by-name/cd/cdimgtools/package.nix
@@ -10,7 +10,7 @@
   perlPackages,
   asciidoc,
   xmlto,
-  sourceHighlight,
+  source-highlight,
   docbook_xsl,
   docbook_xml_dtd_45,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     asciidoc
     perlPackages.PodPerldoc
     xmlto
-    sourceHighlight
+    source-highlight
     docbook_xsl
     docbook_xml_dtd_45
   ];
diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 430f861c6d42..7a36ca783523 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -20,7 +20,7 @@
   zstd,
   xz,
   dejagnu,
-  sourceHighlight,
+  source-highlight,
   libiconv,
   xxhash,
 
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
     xz
-    sourceHighlight
+    source-highlight
     xxhash
     dejagnu # for tests
   ]
diff --git a/pkgs/by-name/ig/igraph/package.nix b/pkgs/by-name/ig/igraph/package.nix
index 9c9dfffaaa7d..1ea0a0886ad7 100644
--- a/pkgs/by-name/ig/igraph/package.nix
+++ b/pkgs/by-name/ig/igraph/package.nix
@@ -18,7 +18,7 @@
   pkg-config,
   plfit,
   python3,
-  sourceHighlight,
+  source-highlight,
   xmlto,
 }:
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xsl
     pkg-config
     python3
-    sourceHighlight
+    source-highlight
     xmlto
   ];
 
diff --git a/pkgs/by-name/ig/igraph_0/package.nix b/pkgs/by-name/ig/igraph_0/package.nix
index 8a54b75e24b0..f6fef1fa3baa 100644
--- a/pkgs/by-name/ig/igraph_0/package.nix
+++ b/pkgs/by-name/ig/igraph_0/package.nix
@@ -18,7 +18,7 @@
   pkg-config,
   plfit,
   python3,
-  sourceHighlight,
+  source-highlight,
   xmlto,
 }:
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     pkg-config
     python3
-    sourceHighlight
+    source-highlight
     xmlto
   ];
 
diff --git a/pkgs/by-name/li/libnl/package.nix b/pkgs/by-name/li/libnl/package.nix
index 4e7ec50f0d16..7d010499a298 100644
--- a/pkgs/by-name/li/libnl/package.nix
+++ b/pkgs/by-name/li/libnl/package.nix
@@ -15,7 +15,7 @@
   graphviz,
   mscgen,
   asciidoc,
-  sourceHighlight,
+  source-highlight,
   python3Packages,
 }:
 
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     graphviz
     mscgen
     asciidoc
-    sourceHighlight
+    source-highlight
     python3Packages.pygments
   ];
 
diff --git a/pkgs/by-name/li/libtracefs/package.nix b/pkgs/by-name/li/libtracefs/package.nix
index bd83e3469db2..13cd381734be 100644
--- a/pkgs/by-name/li/libtracefs/package.nix
+++ b/pkgs/by-name/li/libtracefs/package.nix
@@ -8,7 +8,7 @@
   xmlto,
   docbook_xml_dtd_45,
   docbook_xsl,
-  sourceHighlight,
+  source-highlight,
   meson,
   flex,
   bison,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     xmlto
     docbook_xml_dtd_45
     docbook_xsl
-    sourceHighlight
+    source-highlight
     flex
     bison
   ];
diff --git a/pkgs/by-name/so/source-highlight/gcc16-disambiguate-regex-ranges-test.patch b/pkgs/by-name/so/source-highlight/gcc16-disambiguate-regex-ranges-test.patch
new file mode 100644
index 000000000000..2008304ca948
--- /dev/null
+++ b/pkgs/by-name/so/source-highlight/gcc16-disambiguate-regex-ranges-test.patch
@@ -0,0 +1,57 @@
+diff --git a/lib/tests/test_regexranges_main.cpp b/lib/tests/test_regexranges_main.cpp
+index 567d79230c..e28bba47e5 100644
+--- a/lib/tests/test_regexranges_main.cpp
++++ b/lib/tests/test_regexranges_main.cpp
+@@ -12,26 +12,26 @@
+ using namespace std;
+ using namespace srchilite;
+ 
+-RegexRanges ranges;
++RegexRanges regexRanges;
+ 
+ void check_range_regex(const string &s, bool expectedTrue = true) {
+     cout << "checking " << s << endl;
+     if (expectedTrue)
+-        assertTrue(ranges.addRegexRange(s));
++        assertTrue(regexRanges.addRegexRange(s));
+     else
+-        assertFalse(ranges.addRegexRange(s));
++        assertFalse(regexRanges.addRegexRange(s));
+ }
+ 
+ void check_match(const string &line, const string &expected = "") {
+     cout << "searching inside " << line;
+     const boost::regex *matched = 0;
+     if (expected != "") {
+-        matched = ranges.matches(line);
++        matched = regexRanges.matches(line);
+         assertTrue(matched != 0);
+         assertEquals(expected, matched->str());
+         cout << " found " << *matched << endl;
+     } else {
+-        assertTrue(ranges.matches(line) == 0);
++        assertTrue(regexRanges.matches(line) == 0);
+         cout << " not found" << endl;
+     }
+ }
+@@ -39,9 +39,9 @@
+ void check_in_range(const string &s, bool expectedTrue = true) {
+     cout << "checking " << s << "... ";
+     if (expectedTrue) {
+-        assertTrue(ranges.isInRange(s));
++        assertTrue(regexRanges.isInRange(s));
+     } else {
+-        assertFalse(ranges.isInRange(s));
++        assertFalse(regexRanges.isInRange(s));
+     }
+     cout << expectedTrue << endl;
+ }
+@@ -57,7 +57,7 @@
+     check_range_regex("{notclosed");
+ 
+     // reset regular expressions
+-    ranges.clear();
++    regexRanges.clear();
+ 
+     check_range_regex("/// foo");
+     check_range_regex("/// bar");
diff --git a/pkgs/by-name/so/source-highlight/package.nix b/pkgs/by-name/so/source-highlight/package.nix
new file mode 100644
index 000000000000..1aefe6c81d21
--- /dev/null
+++ b/pkgs/by-name/so/source-highlight/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+  boost,
+  updateAutotoolsGnuConfigScriptsHook,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "source-highlight";
+  version = "3.1.9";
+
+  outputs = [
+    "out"
+    "doc"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnu/src-highlite/source-highlight-${finalAttrs.version}.tar.gz";
+    sha256 = "148w47k3zswbxvhg83z38ifi85f9dqcpg7icvvw1cm6bg21x4zrs";
+  };
+
+  patches = [
+    # gcc-11 compat upstream patch
+    (fetchpatch {
+      url = "https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=904949c9026cb772dc93fbe0947a252ef47127f4";
+      hash = "sha256-h9DyD+pmlQT5dmKjWI9t0gCIYHe7pYkP55LnOqsE0vI=";
+      excludes = [ "ChangeLog" ];
+    })
+
+    # Upstream fix for clang-13 and gcc-12 test support
+    (fetchpatch {
+      name = "gcc-12.patch";
+      url = "https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=ab9fe5cb9b85c5afab94f2a7f4b6d7d473c14ee9";
+      hash = "sha256-wmSLgLnLuFE+IC6AjxzZp/HEnaOCS1VfY2cac0T7Y+w=";
+    })
+
+    # GCC 16 detects ambiguity in the `ranges` name in a test (conflicts with
+    # `namespace std::range { }` from GCC), so we rename the variable to
+    # disambiguate.
+    ./gcc16-disambiguate-regex-ranges-test.patch
+  ]
+  ++ lib.optionals stdenv.cc.isClang [
+    # Adds compatibility with C++17 by removing the `register` storage class specifier.
+    (fetchpatch {
+      name = "remove-register-keyword";
+      url = "https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=416b39758dba2c74515584514a959ad1b0ad50d1";
+      hash = "sha256-R5A7IGHhU82EqceMCsuNBanhRz4dFVqiaH8637dr7jw=";
+      includes = [ "lib/*" ];
+    })
+  ];
+
+  # source-highlight uses its own binary to generate documentation.
+  # During cross-compilation, that binary was built for the target
+  # platform architecture, so it may not run on the build host.
+  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    substituteInPlace Makefile.in --replace-fail "src doc tests" "src tests"
+  '';
+
+  strictDeps = true;
+  # necessary to build on FreeBSD native pending inclusion of
+  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
+  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
+  buildInputs = [
+    boost
+  ]
+  ++ lib.optional (stdenv.targetPlatform.useLLVM or false) (
+    llvmPackages.compiler-rt.override {
+      doFakeLibgcc = true;
+    }
+  );
+
+  configureFlags = [
+    "--with-boost=${boost.out}"
+    "--with-bash-completion=${placeholder "out"}/share/bash-completion/completions"
+  ];
+
+  env = lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
+    # Force linking to "libgcc" so tests pass
+    NIX_CFLAGS_COMPILE = "-lgcc";
+  };
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+  # Upstream uses the same intermediate files in multiple tests, running
+  # them in parallel by make will eventually break one or more tests.
+  enableParallelChecking = false;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Source code renderer with syntax highlighting";
+    longDescription = ''
+      GNU Source-highlight, given a source file, produces a document
+      with syntax highlighting.
+    '';
+    homepage = "https://www.gnu.org/software/src-highlite/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/by-name/so/sourceHighlight/gcc16-disambiguate-regex-ranges-test.patch b/pkgs/by-name/so/sourceHighlight/gcc16-disambiguate-regex-ranges-test.patch
deleted file mode 100644
index 2008304ca948..000000000000
--- a/pkgs/by-name/so/sourceHighlight/gcc16-disambiguate-regex-ranges-test.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-diff --git a/lib/tests/test_regexranges_main.cpp b/lib/tests/test_regexranges_main.cpp
-index 567d79230c..e28bba47e5 100644
---- a/lib/tests/test_regexranges_main.cpp
-+++ b/lib/tests/test_regexranges_main.cpp
-@@ -12,26 +12,26 @@
- using namespace std;
- using namespace srchilite;
- 
--RegexRanges ranges;
-+RegexRanges regexRanges;
- 
- void check_range_regex(const string &s, bool expectedTrue = true) {
-     cout << "checking " << s << endl;
-     if (expectedTrue)
--        assertTrue(ranges.addRegexRange(s));
-+        assertTrue(regexRanges.addRegexRange(s));
-     else
--        assertFalse(ranges.addRegexRange(s));
-+        assertFalse(regexRanges.addRegexRange(s));
- }
- 
- void check_match(const string &line, const string &expected = "") {
-     cout << "searching inside " << line;
-     const boost::regex *matched = 0;
-     if (expected != "") {
--        matched = ranges.matches(line);
-+        matched = regexRanges.matches(line);
-         assertTrue(matched != 0);
-         assertEquals(expected, matched->str());
-         cout << " found " << *matched << endl;
-     } else {
--        assertTrue(ranges.matches(line) == 0);
-+        assertTrue(regexRanges.matches(line) == 0);
-         cout << " not found" << endl;
-     }
- }
-@@ -39,9 +39,9 @@
- void check_in_range(const string &s, bool expectedTrue = true) {
-     cout << "checking " << s << "... ";
-     if (expectedTrue) {
--        assertTrue(ranges.isInRange(s));
-+        assertTrue(regexRanges.isInRange(s));
-     } else {
--        assertFalse(ranges.isInRange(s));
-+        assertFalse(regexRanges.isInRange(s));
-     }
-     cout << expectedTrue << endl;
- }
-@@ -57,7 +57,7 @@
-     check_range_regex("{notclosed");
- 
-     // reset regular expressions
--    ranges.clear();
-+    regexRanges.clear();
- 
-     check_range_regex("/// foo");
-     check_range_regex("/// bar");
diff --git a/pkgs/by-name/so/sourceHighlight/package.nix b/pkgs/by-name/so/sourceHighlight/package.nix
deleted file mode 100644
index 1aefe6c81d21..000000000000
--- a/pkgs/by-name/so/sourceHighlight/package.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-  boost,
-  updateAutotoolsGnuConfigScriptsHook,
-  llvmPackages,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "source-highlight";
-  version = "3.1.9";
-
-  outputs = [
-    "out"
-    "doc"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnu/src-highlite/source-highlight-${finalAttrs.version}.tar.gz";
-    sha256 = "148w47k3zswbxvhg83z38ifi85f9dqcpg7icvvw1cm6bg21x4zrs";
-  };
-
-  patches = [
-    # gcc-11 compat upstream patch
-    (fetchpatch {
-      url = "https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=904949c9026cb772dc93fbe0947a252ef47127f4";
-      hash = "sha256-h9DyD+pmlQT5dmKjWI9t0gCIYHe7pYkP55LnOqsE0vI=";
-      excludes = [ "ChangeLog" ];
-    })
-
-    # Upstream fix for clang-13 and gcc-12 test support
-    (fetchpatch {
-      name = "gcc-12.patch";
-      url = "https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=ab9fe5cb9b85c5afab94f2a7f4b6d7d473c14ee9";
-      hash = "sha256-wmSLgLnLuFE+IC6AjxzZp/HEnaOCS1VfY2cac0T7Y+w=";
-    })
-
-    # GCC 16 detects ambiguity in the `ranges` name in a test (conflicts with
-    # `namespace std::range { }` from GCC), so we rename the variable to
-    # disambiguate.
-    ./gcc16-disambiguate-regex-ranges-test.patch
-  ]
-  ++ lib.optionals stdenv.cc.isClang [
-    # Adds compatibility with C++17 by removing the `register` storage class specifier.
-    (fetchpatch {
-      name = "remove-register-keyword";
-      url = "https://git.savannah.gnu.org/cgit/src-highlite.git/patch/?id=416b39758dba2c74515584514a959ad1b0ad50d1";
-      hash = "sha256-R5A7IGHhU82EqceMCsuNBanhRz4dFVqiaH8637dr7jw=";
-      includes = [ "lib/*" ];
-    })
-  ];
-
-  # source-highlight uses its own binary to generate documentation.
-  # During cross-compilation, that binary was built for the target
-  # platform architecture, so it may not run on the build host.
-  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    substituteInPlace Makefile.in --replace-fail "src doc tests" "src tests"
-  '';
-
-  strictDeps = true;
-  # necessary to build on FreeBSD native pending inclusion of
-  # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
-  nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
-  buildInputs = [
-    boost
-  ]
-  ++ lib.optional (stdenv.targetPlatform.useLLVM or false) (
-    llvmPackages.compiler-rt.override {
-      doFakeLibgcc = true;
-    }
-  );
-
-  configureFlags = [
-    "--with-boost=${boost.out}"
-    "--with-bash-completion=${placeholder "out"}/share/bash-completion/completions"
-  ];
-
-  env = lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
-    # Force linking to "libgcc" so tests pass
-    NIX_CFLAGS_COMPILE = "-lgcc";
-  };
-
-  doCheck = true;
-
-  enableParallelBuilding = true;
-  # Upstream uses the same intermediate files in multiple tests, running
-  # them in parallel by make will eventually break one or more tests.
-  enableParallelChecking = false;
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Source code renderer with syntax highlighting";
-    longDescription = ''
-      GNU Source-highlight, given a source file, produces a document
-      with syntax highlighting.
-    '';
-    homepage = "https://www.gnu.org/software/src-highlite/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
-  };
-})
diff --git a/pkgs/by-name/tr/trace-cmd/package.nix b/pkgs/by-name/tr/trace-cmd/package.nix
index feef55ea236a..75afc2cb6486 100644
--- a/pkgs/by-name/tr/trace-cmd/package.nix
+++ b/pkgs/by-name/tr/trace-cmd/package.nix
@@ -11,7 +11,7 @@
   libtraceevent,
   libtracefs,
   zstd,
-  sourceHighlight,
+  source-highlight,
   gitUpdater,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     xmlto
     docbook_xsl
     docbook_xml_dtd_45
-    sourceHighlight
+    source-highlight
   ];
 
   buildInputs = [
diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 1a710e765b2e..5ecd79240703 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -13,7 +13,7 @@
   libipt,
   zlib,
   dejagnu,
-  sourceHighlight,
+  source-highlight,
   python3,
   elfutils,
   guile,
@@ -137,7 +137,7 @@ stdenv.mkDerivation (
       mpfr
       python3
       readline
-      sourceHighlight
+      source-highlight
       zlib
     ]
     ++ lib.optionals stdenv.buildPlatform.isLinux [
diff --git a/pkgs/development/rocm-modules/rocgdb/default.nix b/pkgs/development/rocm-modules/rocgdb/default.nix
index 918f624b673d..121cf2567c22 100644
--- a/pkgs/development/rocm-modules/rocgdb/default.nix
+++ b/pkgs/development/rocm-modules/rocgdb/default.nix
@@ -18,7 +18,7 @@
   perl,
   python3,
   babeltrace,
-  sourceHighlight,
+  source-highlight,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     rocdbgapi
     python3
     babeltrace
-    sourceHighlight
+    source-highlight
   ];
 
   configureFlags = [
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5ee5726060ff..a73b89a00764 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2451,6 +2451,7 @@ mapAliases {
   sourceHanSerifPackages.korean = throw "'sourceHanSerifPackages.korean' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
   sourceHanSerifPackages.simplified-chinese = throw "'sourceHanSerifPackages.simplified-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
   sourceHanSerifPackages.traditional-chinese = throw "'sourceHanSerifPackages.traditional-chinese' has been renamed to/replaced by 'source-han-serif'"; # Converted to throw 2025-10-27
+  sourceHighlight = warnAlias "'sourceHighlight' has been renamed to/replaced by 'source-highlight'" source-highlight; # Added 2026-10-14
   sourcehut = throw "'sourcehut.*' has been removed due to being broken and unmaintained"; # Added 2025-06-15
   SP800-90B_EntropyAssessment = throw "'SP800-90B_EntropyAssessment' has been renamed to/replaced by 'sp800-90b-entropyassessment'"; # Converted to throw 2025-10-27
   space-orbit = throw "'space-orbit' has been removed because it is unmaintained; Debian upstream stopped tracking it in 2011."; # Added 2025-06-08
