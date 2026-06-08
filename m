From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] satallax: migrate to by-name
Date: Mon, 08 Jun 2026 00:19:38 +0000
Message-ID: <529333.patch.dae9680cc0f3@nixpkgs.nixlore.dev>
In-Reply-To: <529333@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333/commits/dae9680cc0f379b96004939ab114f989d67852b4
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/satallax/default.nix        | 111 -----------------
 .../logic/satallax/fix-declaration-gcc9.patch |  21 ----
 .../science/logic/satallax/minisat-fenv.patch |  57 ---------
 .../sa/satallax/fix-declaration-gcc9.patch    |  21 ++++
 pkgs/by-name/sa/satallax/minisat-fenv.patch   |  57 +++++++++
 pkgs/by-name/sa/satallax/package.nix          | 115 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 193 insertions(+), 193 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/satallax/default.nix
 delete mode 100644 pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch
 delete mode 100644 pkgs/applications/science/logic/satallax/minisat-fenv.patch
 create mode 100644 pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch
 create mode 100644 pkgs/by-name/sa/satallax/minisat-fenv.patch
 create mode 100644 pkgs/by-name/sa/satallax/package.nix

diff --git a/pkgs/applications/science/logic/satallax/default.nix b/pkgs/applications/science/logic/satallax/default.nix
deleted file mode 100644
index 0c149fdb5be1..000000000000
--- a/pkgs/applications/science/logic/satallax/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml,
-  zlib,
-  which,
-  eprover,
-  makeWrapper,
-  coq,
-}:
-stdenv.mkDerivation rec {
-  pname = "satallax";
-  version = "2.7";
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    ocaml
-    which
-    eprover
-    coq
-  ];
-  buildInputs = [ zlib ];
-
-  src = fetchurl {
-    url = "https://www.ps.uni-saarland.de/~cebrown/satallax/downloads/${pname}-${version}.tar.gz";
-    sha256 = "1kvxn8mc35igk4vigi5cp7w3wpxk2z3bgwllfm4n3h2jfs0vkpib";
-  };
-
-  patches = [
-    # GCC9 doesn't allow default value in friend declaration.
-    ./fix-declaration-gcc9.patch
-  ];
-
-  prePatch = ''
-    patch -p1 -i ${./minisat-fenv.patch} -d minisat
-  '';
-
-  preConfigure = ''
-    mkdir fake-tools
-    echo "echo 'Nix-build-host.localdomain'" > fake-tools/hostname
-    chmod a+x fake-tools/hostname
-    export PATH="$PATH:$PWD/fake-tools"
-
-    (
-      cd picosat-*
-      ./configure
-      make
-    )
-    export PATH="$PATH:$PWD/libexec/satallax"
-
-    mkdir -p "$out/libexec/satallax"
-    cp picosat-*/picosat picosat-*/picomus "$out/libexec/satallax"
-
-    (
-      cd minisat
-      export MROOT=$PWD
-      cd core
-      make
-      cd ../simp
-      make
-    )
-  '';
-
-  # error: invalid suffix on literal; C++11 requires a space between literal and identifier
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-reserved-user-defined-literal";
-
-  installPhase = ''
-    mkdir -p "$out/share/doc/satallax" "$out/bin" "$out/lib" "$out/lib/satallax"
-    cp bin/satallax.opt "$out/bin/satallax"
-    wrapProgram "$out/bin/satallax" \
-      --suffix PATH : "${
-        lib.makeBinPath [
-          coq
-          eprover
-        ]
-      }:$out/libexec/satallax" \
-      --add-flags "-M" --add-flags "$out/lib/satallax/modes"
-
-    cp LICENSE README "$out/share/doc/satallax"
-
-    cp bin/*.so "$out/lib"
-
-    cp -r modes "$out/lib/satallax/"
-    cp -r problems "$out/lib/satallax/"
-    cp -r coq* "$out/lib/satallax/"
-  '';
-
-  doCheck = stdenv.hostPlatform.isLinux;
-
-  checkPhase = ''
-    runHook preCheck
-    if bash ./test | grep ERROR; then
-      echo "Tests failed"
-      exit 1
-    fi
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Automated theorem prover for higher-order logic";
-    mainProgram = "satallax";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.unix;
-    downloadPage = "http://www.ps.uni-saarland.de/~cebrown/satallax/downloads.php";
-    homepage = "http://www.ps.uni-saarland.de/~cebrown/satallax/index.php";
-  };
-}
diff --git a/pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch b/pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch
deleted file mode 100644
index 1933fc25c4da..000000000000
--- a/pkgs/applications/science/logic/satallax/fix-declaration-gcc9.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git i/minisat/core/SolverTypes.h w/minisat/core/SolverTypes.h
---- i/minisat/core/SolverTypes.h
-+++ w/minisat/core/SolverTypes.h
-@@ -47,7 +47,7 @@ struct Lit {
-     int     x;
- 
-     // Use this as a constructor:
--    friend Lit mkLit(Var var, bool sign = false);
-+    friend Lit mkLit(Var var, bool sign);
- 
-     bool operator == (Lit p) const { return x == p.x; }
-     bool operator != (Lit p) const { return x != p.x; }
-@@ -55,7 +55,7 @@ struct Lit {
- };
- 
- 
--inline  Lit  mkLit     (Var var, bool sign) { Lit p; p.x = var + var + (int)sign; return p; }
-+inline  Lit  mkLit     (Var var, bool sign = false) { Lit p; p.x = var + var + (int)sign; return p; }
- inline  Lit  operator ~(Lit p)              { Lit q; q.x = p.x ^ 1; return q; }
- inline  Lit  operator ^(Lit p, bool b)      { Lit q; q.x = p.x ^ (unsigned int)b; return q; }
- inline  bool sign      (Lit p)              { return p.x & 1; }
diff --git a/pkgs/applications/science/logic/satallax/minisat-fenv.patch b/pkgs/applications/science/logic/satallax/minisat-fenv.patch
deleted file mode 100644
index 31e481bd6696..000000000000
--- a/pkgs/applications/science/logic/satallax/minisat-fenv.patch
+++ /dev/null
@@ -1,57 +0,0 @@
-diff --git a/core/Main.cc b/core/Main.cc
-index 2b0d97b..9ba985d 100644
---- a/core/Main.cc
-+++ b/core/Main.cc
-@@ -77,9 +77,13 @@ int main(int argc, char** argv)
-         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
-         // printf("This is MiniSat 2.0 beta\n");
-         
--#if defined(__linux__)
--        fpu_control_t oldcw, newcw;
--        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
-+#if defined(__linux__) && defined(__x86_64__)
-+        fenv_t fenv;
-+
-+        fegetenv(&fenv);
-+        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
-+        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
-+        fesetenv(&fenv);
-         printf("WARNING: for repeatability, setting FPU to use double precision\n");
- #endif
-         // Extra options:
-diff --git a/simp/Main.cc b/simp/Main.cc
-index 2804d7f..7fbdb33 100644
---- a/simp/Main.cc
-+++ b/simp/Main.cc
-@@ -78,9 +78,13 @@ int main(int argc, char** argv)
-         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
-         // printf("This is MiniSat 2.0 beta\n");
-         
--#if defined(__linux__)
--        fpu_control_t oldcw, newcw;
--        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
-+#if defined(__linux__) && defined(__x86_64__)
-+        fenv_t fenv;
-+
-+        fegetenv(&fenv);
-+        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
-+        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
-+        fesetenv(&fenv);
-         printf("WARNING: for repeatability, setting FPU to use double precision\n");
- #endif
-         // Extra options:
-diff --git a/utils/System.h b/utils/System.h
-index 1758192..840bee5 100644
---- a/utils/System.h
-+++ b/utils/System.h
-@@ -21,8 +21,8 @@ OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWA
- #ifndef Minisat_System_h
- #define Minisat_System_h
- 
--#if defined(__linux__)
--#include <fpu_control.h>
-+#if defined(__linux__) && defined(__x86_64__)
-+#include <fenv.h>
- #endif
- 
- #include "mtl/IntTypes.h"
diff --git a/pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch b/pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch
new file mode 100644
index 000000000000..1933fc25c4da
--- /dev/null
+++ b/pkgs/by-name/sa/satallax/fix-declaration-gcc9.patch
@@ -0,0 +1,21 @@
+diff --git i/minisat/core/SolverTypes.h w/minisat/core/SolverTypes.h
+--- i/minisat/core/SolverTypes.h
++++ w/minisat/core/SolverTypes.h
+@@ -47,7 +47,7 @@ struct Lit {
+     int     x;
+ 
+     // Use this as a constructor:
+-    friend Lit mkLit(Var var, bool sign = false);
++    friend Lit mkLit(Var var, bool sign);
+ 
+     bool operator == (Lit p) const { return x == p.x; }
+     bool operator != (Lit p) const { return x != p.x; }
+@@ -55,7 +55,7 @@ struct Lit {
+ };
+ 
+ 
+-inline  Lit  mkLit     (Var var, bool sign) { Lit p; p.x = var + var + (int)sign; return p; }
++inline  Lit  mkLit     (Var var, bool sign = false) { Lit p; p.x = var + var + (int)sign; return p; }
+ inline  Lit  operator ~(Lit p)              { Lit q; q.x = p.x ^ 1; return q; }
+ inline  Lit  operator ^(Lit p, bool b)      { Lit q; q.x = p.x ^ (unsigned int)b; return q; }
+ inline  bool sign      (Lit p)              { return p.x & 1; }
diff --git a/pkgs/by-name/sa/satallax/minisat-fenv.patch b/pkgs/by-name/sa/satallax/minisat-fenv.patch
new file mode 100644
index 000000000000..31e481bd6696
--- /dev/null
+++ b/pkgs/by-name/sa/satallax/minisat-fenv.patch
@@ -0,0 +1,57 @@
+diff --git a/core/Main.cc b/core/Main.cc
+index 2b0d97b..9ba985d 100644
+--- a/core/Main.cc
++++ b/core/Main.cc
+@@ -77,9 +77,13 @@ int main(int argc, char** argv)
+         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
+         // printf("This is MiniSat 2.0 beta\n");
+         
+-#if defined(__linux__)
+-        fpu_control_t oldcw, newcw;
+-        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
++#if defined(__linux__) && defined(__x86_64__)
++        fenv_t fenv;
++
++        fegetenv(&fenv);
++        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
++        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
++        fesetenv(&fenv);
+         printf("WARNING: for repeatability, setting FPU to use double precision\n");
+ #endif
+         // Extra options:
+diff --git a/simp/Main.cc b/simp/Main.cc
+index 2804d7f..7fbdb33 100644
+--- a/simp/Main.cc
++++ b/simp/Main.cc
+@@ -78,9 +78,13 @@ int main(int argc, char** argv)
+         setUsageHelp("USAGE: %s [options] <input-file> <result-output-file>\n\n  where input may be either in plain or gzipped DIMACS.\n");
+         // printf("This is MiniSat 2.0 beta\n");
+         
+-#if defined(__linux__)
+-        fpu_control_t oldcw, newcw;
+-        _FPU_GETCW(oldcw); newcw = (oldcw & ~_FPU_EXTENDED) | _FPU_DOUBLE; _FPU_SETCW(newcw);
++#if defined(__linux__) && defined(__x86_64__)
++        fenv_t fenv;
++
++        fegetenv(&fenv);
++        fenv.__control_word &= ~0x300; /* _FPU_EXTENDED */
++        fenv.__control_word |= 0x200; /* _FPU_DOUBLE */
++        fesetenv(&fenv);
+         printf("WARNING: for repeatability, setting FPU to use double precision\n");
+ #endif
+         // Extra options:
+diff --git a/utils/System.h b/utils/System.h
+index 1758192..840bee5 100644
+--- a/utils/System.h
++++ b/utils/System.h
+@@ -21,8 +21,8 @@ OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWA
+ #ifndef Minisat_System_h
+ #define Minisat_System_h
+ 
+-#if defined(__linux__)
+-#include <fpu_control.h>
++#if defined(__linux__) && defined(__x86_64__)
++#include <fenv.h>
+ #endif
+ 
+ #include "mtl/IntTypes.h"
diff --git a/pkgs/by-name/sa/satallax/package.nix b/pkgs/by-name/sa/satallax/package.nix
new file mode 100644
index 000000000000..feefaaee36aa
--- /dev/null
+++ b/pkgs/by-name/sa/satallax/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+  zlib,
+  which,
+  eprover,
+  makeWrapper,
+  coq,
+}:
+
+let
+  inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "satallax";
+  version = "2.7";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    ocaml
+    which
+    eprover
+    coq
+  ];
+  buildInputs = [ zlib ];
+
+  src = fetchurl {
+    url = "https://www.ps.uni-saarland.de/~cebrown/satallax/downloads/satallax-${finalAttrs.version}.tar.gz";
+    sha256 = "1kvxn8mc35igk4vigi5cp7w3wpxk2z3bgwllfm4n3h2jfs0vkpib";
+  };
+
+  patches = [
+    # GCC9 doesn't allow default value in friend declaration.
+    ./fix-declaration-gcc9.patch
+  ];
+
+  prePatch = ''
+    patch -p1 -i ${./minisat-fenv.patch} -d minisat
+  '';
+
+  preConfigure = ''
+    mkdir fake-tools
+    echo "echo 'Nix-build-host.localdomain'" > fake-tools/hostname
+    chmod a+x fake-tools/hostname
+    export PATH="$PATH:$PWD/fake-tools"
+
+    (
+      cd picosat-*
+      ./configure
+      make
+    )
+    export PATH="$PATH:$PWD/libexec/satallax"
+
+    mkdir -p "$out/libexec/satallax"
+    cp picosat-*/picosat picosat-*/picomus "$out/libexec/satallax"
+
+    (
+      cd minisat
+      export MROOT=$PWD
+      cd core
+      make
+      cd ../simp
+      make
+    )
+  '';
+
+  # error: invalid suffix on literal; C++11 requires a space between literal and identifier
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Wno-reserved-user-defined-literal";
+
+  installPhase = ''
+    mkdir -p "$out/share/doc/satallax" "$out/bin" "$out/lib" "$out/lib/satallax"
+    cp bin/satallax.opt "$out/bin/satallax"
+    wrapProgram "$out/bin/satallax" \
+      --suffix PATH : "${
+        lib.makeBinPath [
+          coq
+          eprover
+        ]
+      }:$out/libexec/satallax" \
+      --add-flags "-M" --add-flags "$out/lib/satallax/modes"
+
+    cp LICENSE README "$out/share/doc/satallax"
+
+    cp bin/*.so "$out/lib"
+
+    cp -r modes "$out/lib/satallax/"
+    cp -r problems "$out/lib/satallax/"
+    cp -r coq* "$out/lib/satallax/"
+  '';
+
+  doCheck = stdenv.hostPlatform.isLinux;
+
+  checkPhase = ''
+    runHook preCheck
+    if bash ./test | grep ERROR; then
+      echo "Tests failed"
+      exit 1
+    fi
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Automated theorem prover for higher-order logic";
+    mainProgram = "satallax";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.unix;
+    downloadPage = "http://www.ps.uni-saarland.de/~cebrown/satallax/downloads.php";
+    homepage = "http://www.ps.uni-saarland.de/~cebrown/satallax/index.php";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8aea356cda63..e6d3bb878a8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10734,10 +10734,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14_unsafe_string) ocaml camlp4;
   };
 
-  satallax = callPackage ../applications/science/logic/satallax {
-    inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
-  };
-
   why3 = callPackage ../applications/science/logic/why3 { coqPackages = coqPackages_8_20; };
 
   tlaps = callPackage ../applications/science/logic/tlaplus/tlaps.nix {
