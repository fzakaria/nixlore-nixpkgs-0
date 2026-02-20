From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cvc3: migrate to by-name
Date: Fri, 20 Feb 2026 23:00:48 +0000
Message-ID: <492609.patch.513108f8e3b0@nixpkgs.nixlore.dev>
In-Reply-To: <492609@nixpkgs.nixlore.dev>
References: <492609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492609/commits/513108f8e3b0d091f5a59e983bf9eb2d6330ff69
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../logic/cvc3/cvc3-2.4.1-gccv6-fix.patch     | 76 -------------------
 .../science/logic/cvc3/default.nix            | 58 --------------
 .../cv/cvc3/cvc3-2.4.1-gccv6-fix.patch        | 76 +++++++++++++++++++
 pkgs/by-name/cv/cvc3/package.nix              | 63 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  7 --
 5 files changed, 139 insertions(+), 141 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/cvc3/cvc3-2.4.1-gccv6-fix.patch
 delete mode 100644 pkgs/applications/science/logic/cvc3/default.nix
 create mode 100644 pkgs/by-name/cv/cvc3/cvc3-2.4.1-gccv6-fix.patch
 create mode 100644 pkgs/by-name/cv/cvc3/package.nix

diff --git a/pkgs/applications/science/logic/cvc3/cvc3-2.4.1-gccv6-fix.patch b/pkgs/applications/science/logic/cvc3/cvc3-2.4.1-gccv6-fix.patch
deleted file mode 100644
index 1fb3516b8c27..000000000000
--- a/pkgs/applications/science/logic/cvc3/cvc3-2.4.1-gccv6-fix.patch
+++ /dev/null
@@ -1,76 +0,0 @@
-commit 4eb28b907e89be05d92eb704115f821b9b848e60
-Author: Matthew Dawson <matthew@mjdsystems.ca>
-Date:   Sun Oct 16 22:06:03 2016 -0400
-
-    Fix gcc v6 compile failures.
-    
-     * Use std::hash<const char*> over std::hash<char *>, as throwing away the const is not allowed.
-     * Use Hash::hash by default in CDMap over std::hash, to get Hash::hash<CVC3::expr>
-
-diff --git a/src/expr/expr_value.cpp b/src/expr/expr_value.cpp
-index 0c85ff6..e4dd251 100644
---- a/src/expr/expr_value.cpp
-+++ b/src/expr/expr_value.cpp
-@@ -29,7 +29,7 @@ namespace CVC3 {
- // Class ExprValue static members
- ////////////////////////////////////////////////////////////////////////
- 
--std::hash<char*> ExprValue::s_charHash;
-+std::hash<const char*> ExprValue::s_charHash;
- std::hash<long int> ExprValue::s_intHash;
- 
- ////////////////////////////////////////////////////////////////////////
-diff --git a/src/include/cdmap.h b/src/include/cdmap.h
-index faf682a..c3b094c 100644
---- a/src/include/cdmap.h
-+++ b/src/include/cdmap.h
-@@ -43,9 +43,9 @@ namespace CVC3 {
- // Auxiliary class: almost the same as CDO (see cdo.h), but on
- // setNull() call it erases itself from the map.
- 
--template <class Key, class Data, class HashFcn = std::hash<Key> > class CDMap;
-+template <class Key, class Data, class HashFcn = Hash::hash<Key> > class CDMap;
- 
--template <class Key, class Data, class HashFcn = std::hash<Key> >
-+template <class Key, class Data, class HashFcn = Hash::hash<Key> >
- class CDOmap :public ContextObj {
-   Key d_key;
-   Data d_data;
-diff --git a/src/include/expr_hash.h b/src/include/expr_hash.h
-index b2107d7..baa2eab 100644
---- a/src/include/expr_hash.h
-+++ b/src/include/expr_hash.h
-@@ -20,7 +20,6 @@
-  * hash_set over Expr class.
-  */
- /*****************************************************************************/
--
- #ifndef _cvc3__expr_h_
- #include "expr.h"
- #endif
-diff --git a/src/include/expr_value.h b/src/include/expr_value.h
-index 95102b2..f53aa4d 100644
---- a/src/include/expr_value.h
-+++ b/src/include/expr_value.h
-@@ -179,7 +179,7 @@ protected:
-   // Static hash functions.  They don't depend on the context
-   // (ExprManager and such), so it is still thread-safe to have them
-   // static.
--  static std::hash<char*> s_charHash;
-+  static std::hash<const char*> s_charHash;
-   static std::hash<long int> s_intHash;
- 
-   static size_t pointerHash(void* p) { return s_intHash((long int)p); }
-diff --git a/src/theory_core/theory_core.cpp b/src/theory_core/theory_core.cpp
-index df5289f..37ccab9 100644
---- a/src/theory_core/theory_core.cpp
-+++ b/src/theory_core/theory_core.cpp
-@@ -710,7 +710,7 @@ TheoryCore::TheoryCore(ContextManager* cm,
-     //    d_termTheorems(cm->getCurrentContext()),
-     d_predicates(cm->getCurrentContext()),
-     d_solver(NULL),
--    d_simplifyInPlace(false),
-+    d_simplifyInPlace(NULL),
-     d_currentRecursiveSimplifier(NULL),
-     d_resourceLimit(0),
-     d_timeBase(0),
diff --git a/pkgs/applications/science/logic/cvc3/default.nix b/pkgs/applications/science/logic/cvc3/default.nix
deleted file mode 100644
index 8c5f6b146d1b..000000000000
--- a/pkgs/applications/science/logic/cvc3/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  flex,
-  bison,
-  gmp,
-  perl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cvc3";
-  version = "2.4.1";
-
-  src = fetchurl {
-    url = "https://cs.nyu.edu/acsys/cvc3/releases/${version}/${pname}-${version}.tar.gz";
-    sha256 = "1xxcwhz3y6djrycw8sm6xz83wb4hb12rd1n0skvc7fng0rh1snym";
-  };
-
-  buildInputs = [
-    gmp
-    flex
-    bison
-    perl
-  ];
-
-  patches = [ ./cvc3-2.4.1-gccv6-fix.patch ];
-
-  # fails to configure on darwin due to gmp not found
-  configureFlags = [
-    "LIBS=-L${gmp}/lib"
-    "CXXFLAGS=-I${gmp.dev}/include"
-  ];
-
-  postPatch = ''
-    sed -e "s@ /bin/bash@bash@g" -i Makefile.std
-    find . -exec sed -e "s@/usr/bin/perl@${perl}/bin/perl@g" -i '{}' ';'
-
-    # bison 3.7 workaround
-    for f in parsePL parseLisp parsesmtlib parsesmtlib2 ; do
-      ln -s ../parser/''${f}_defs.h src/include/''${f}.hpp
-    done
-  '';
-
-  meta = {
-    description = "Prover for satisfiability modulo theory (SMT)";
-    mainProgram = "cvc3";
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.free;
-    homepage = "https://cs.nyu.edu/acsys/cvc3/index.html";
-  };
-  passthru = {
-    updateInfo = {
-      downloadPage = "https://cs.nyu.edu/acsys/cvc3/download.html";
-    };
-  };
-}
diff --git a/pkgs/by-name/cv/cvc3/cvc3-2.4.1-gccv6-fix.patch b/pkgs/by-name/cv/cvc3/cvc3-2.4.1-gccv6-fix.patch
new file mode 100644
index 000000000000..1fb3516b8c27
--- /dev/null
+++ b/pkgs/by-name/cv/cvc3/cvc3-2.4.1-gccv6-fix.patch
@@ -0,0 +1,76 @@
+commit 4eb28b907e89be05d92eb704115f821b9b848e60
+Author: Matthew Dawson <matthew@mjdsystems.ca>
+Date:   Sun Oct 16 22:06:03 2016 -0400
+
+    Fix gcc v6 compile failures.
+    
+     * Use std::hash<const char*> over std::hash<char *>, as throwing away the const is not allowed.
+     * Use Hash::hash by default in CDMap over std::hash, to get Hash::hash<CVC3::expr>
+
+diff --git a/src/expr/expr_value.cpp b/src/expr/expr_value.cpp
+index 0c85ff6..e4dd251 100644
+--- a/src/expr/expr_value.cpp
++++ b/src/expr/expr_value.cpp
+@@ -29,7 +29,7 @@ namespace CVC3 {
+ // Class ExprValue static members
+ ////////////////////////////////////////////////////////////////////////
+ 
+-std::hash<char*> ExprValue::s_charHash;
++std::hash<const char*> ExprValue::s_charHash;
+ std::hash<long int> ExprValue::s_intHash;
+ 
+ ////////////////////////////////////////////////////////////////////////
+diff --git a/src/include/cdmap.h b/src/include/cdmap.h
+index faf682a..c3b094c 100644
+--- a/src/include/cdmap.h
++++ b/src/include/cdmap.h
+@@ -43,9 +43,9 @@ namespace CVC3 {
+ // Auxiliary class: almost the same as CDO (see cdo.h), but on
+ // setNull() call it erases itself from the map.
+ 
+-template <class Key, class Data, class HashFcn = std::hash<Key> > class CDMap;
++template <class Key, class Data, class HashFcn = Hash::hash<Key> > class CDMap;
+ 
+-template <class Key, class Data, class HashFcn = std::hash<Key> >
++template <class Key, class Data, class HashFcn = Hash::hash<Key> >
+ class CDOmap :public ContextObj {
+   Key d_key;
+   Data d_data;
+diff --git a/src/include/expr_hash.h b/src/include/expr_hash.h
+index b2107d7..baa2eab 100644
+--- a/src/include/expr_hash.h
++++ b/src/include/expr_hash.h
+@@ -20,7 +20,6 @@
+  * hash_set over Expr class.
+  */
+ /*****************************************************************************/
+-
+ #ifndef _cvc3__expr_h_
+ #include "expr.h"
+ #endif
+diff --git a/src/include/expr_value.h b/src/include/expr_value.h
+index 95102b2..f53aa4d 100644
+--- a/src/include/expr_value.h
++++ b/src/include/expr_value.h
+@@ -179,7 +179,7 @@ protected:
+   // Static hash functions.  They don't depend on the context
+   // (ExprManager and such), so it is still thread-safe to have them
+   // static.
+-  static std::hash<char*> s_charHash;
++  static std::hash<const char*> s_charHash;
+   static std::hash<long int> s_intHash;
+ 
+   static size_t pointerHash(void* p) { return s_intHash((long int)p); }
+diff --git a/src/theory_core/theory_core.cpp b/src/theory_core/theory_core.cpp
+index df5289f..37ccab9 100644
+--- a/src/theory_core/theory_core.cpp
++++ b/src/theory_core/theory_core.cpp
+@@ -710,7 +710,7 @@ TheoryCore::TheoryCore(ContextManager* cm,
+     //    d_termTheorems(cm->getCurrentContext()),
+     d_predicates(cm->getCurrentContext()),
+     d_solver(NULL),
+-    d_simplifyInPlace(false),
++    d_simplifyInPlace(NULL),
+     d_currentRecursiveSimplifier(NULL),
+     d_resourceLimit(0),
+     d_timeBase(0),
diff --git a/pkgs/by-name/cv/cvc3/package.nix b/pkgs/by-name/cv/cvc3/package.nix
new file mode 100644
index 000000000000..e83a7d334332
--- /dev/null
+++ b/pkgs/by-name/cv/cvc3/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  flex,
+  bison,
+  gmp,
+  perl,
+}:
+let
+  gmp' = lib.overrideDerivation gmp (_: {
+    dontDisableStatic = true;
+  });
+  stdenv = gccStdenv;
+in
+stdenv.mkDerivation rec {
+  pname = "cvc3";
+  version = "2.4.1";
+
+  src = fetchurl {
+    url = "https://cs.nyu.edu/acsys/cvc3/releases/${version}/${pname}-${version}.tar.gz";
+    sha256 = "1xxcwhz3y6djrycw8sm6xz83wb4hb12rd1n0skvc7fng0rh1snym";
+  };
+
+  buildInputs = [
+    gmp'
+    flex
+    bison
+    perl
+  ];
+
+  patches = [ ./cvc3-2.4.1-gccv6-fix.patch ];
+
+  # fails to configure on darwin due to gmp not found
+  configureFlags = [
+    "LIBS=-L${gmp'}/lib"
+    "CXXFLAGS=-I${gmp'.dev}/include"
+  ];
+
+  postPatch = ''
+    sed -e "s@ /bin/bash@bash@g" -i Makefile.std
+    find . -exec sed -e "s@/usr/bin/perl@${perl}/bin/perl@g" -i '{}' ';'
+
+    # bison 3.7 workaround
+    for f in parsePL parseLisp parsesmtlib parsesmtlib2 ; do
+      ln -s ../parser/''${f}_defs.h src/include/''${f}.hpp
+    done
+  '';
+
+  meta = {
+    description = "Prover for satisfiability modulo theory (SMT)";
+    mainProgram = "cvc3";
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.free;
+    homepage = "https://cs.nyu.edu/acsys/cvc3/index.html";
+  };
+  passthru = {
+    updateInfo = {
+      downloadPage = "https://cs.nyu.edu/acsys/cvc3/download.html";
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1172693508bf..d0bf9920f885 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12086,13 +12086,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  cvc3 = callPackage ../applications/science/logic/cvc3 {
-    gmp = lib.overrideDerivation gmp (_: {
-      dontDisableStatic = true;
-    });
-    stdenv = gccStdenv;
-  };
-
   ekrhyper = callPackage ../applications/science/logic/ekrhyper {
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
