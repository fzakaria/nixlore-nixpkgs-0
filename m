From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] megam: migrate to pkgs/by-name
Date: Thu, 09 Jul 2026 00:12:28 +0000
Message-ID: <539761.patch.03e576ffb97a@nixpkgs.nixlore.dev>
In-Reply-To: <539761@nixpkgs.nixlore.dev>
References: <539761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539761/commits/03e576ffb97a3ff559e9bed49d3aa54314778e02
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/megam/default.nix            | 74 -------------------
 .../science/misc/megam/ocaml-3.12.patch       | 12 ---
 .../science/misc/megam/ocaml-includes.patch   | 21 ------
 pkgs/by-name/me/megam/ocaml-3.12.patch        | 12 +++
 pkgs/by-name/me/megam/ocaml-includes.patch    | 21 ++++++
 pkgs/by-name/me/megam/package.nix             | 74 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 107 insertions(+), 109 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/megam/default.nix
 delete mode 100644 pkgs/applications/science/misc/megam/ocaml-3.12.patch
 delete mode 100644 pkgs/applications/science/misc/megam/ocaml-includes.patch
 create mode 100644 pkgs/by-name/me/megam/ocaml-3.12.patch
 create mode 100644 pkgs/by-name/me/megam/ocaml-includes.patch
 create mode 100644 pkgs/by-name/me/megam/package.nix

diff --git a/pkgs/applications/science/misc/megam/default.nix b/pkgs/applications/science/misc/megam/default.nix
deleted file mode 100644
index 53f1760943a0..000000000000
--- a/pkgs/applications/science/misc/megam/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ocaml-ng,
-  ncurses,
-}:
-
-let
-  inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
-in
-
-stdenv.mkDerivation {
-  pname = "megam";
-  version = "0.92";
-
-  src = fetchurl {
-    url = "http://hal3.name/megam/megam_src.tgz";
-    hash = "sha256-3A6fWf+FE0Sf471AsmAUH4nIik7fbdyLijlMdY5Jck4=";
-  };
-
-  patches = [
-    ./ocaml-includes.patch
-    ./ocaml-3.12.patch
-  ];
-
-  postPatch = ''
-    # Deprecated in ocaml 3.10 https://github.com/ocaml/ocaml/commit/f6190f3d0c49c5220d443ee8d03ca5072d68aa87
-    # Deprecated in ocaml 3.08 https://github.com/ocaml/ocaml/commit/0c7aecb88dc696f66f49f3bed54a037361a26b8d
-    substituteInPlace fastdot_c.c --replace-fail copy_double caml_copy_double --replace-fail Bigarray_val Caml_ba_array_val --replace-fail caml_bigarray caml_ba_array
-    # They were already deprecated in 3.12 https://v2.ocaml.org/releases/3.12/htmlman/libref/Array.html
-    substituteInPlace abffs.ml main.ml --replace-fail create_matrix make_matrix
-    substituteInPlace intHashtbl.ml --replace-fail Array.create Array.make
-  '';
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [ ocaml ];
-
-  buildInputs = [ ncurses ];
-
-  makeFlags = [
-    "CAML_INCLUDES=${ocaml}/lib/ocaml/caml"
-    ("WITHBIGARRAY=" + lib.optionalString (lib.versionOlder ocaml.version "4.08.0") "bigarray.cma")
-    "all"
-    "opt"
-  ];
-
-  # see https://bugzilla.redhat.com/show_bug.cgi?id=435559
-  dontStrip = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 megam $out/bin/megam
-    install -Dm755 megam.opt $out/bin/megam.opt
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "MEGA Model Optimization Package";
-    longDescription = ''
-      The software here is an implementation of maximum likelihood and maximum a
-      posterior optimization of the parameters of these models. The algorithms
-      used are much more efficient than the iterative scaling techniques used in
-      almost every other maxent package out there.
-    '';
-    homepage = "http://www.umiacs.umd.edu/~hal/megam";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ leixb ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/science/misc/megam/ocaml-3.12.patch b/pkgs/applications/science/misc/megam/ocaml-3.12.patch
deleted file mode 100644
index 8265acf6e4a7..000000000000
--- a/pkgs/applications/science/misc/megam/ocaml-3.12.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
---- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
-+++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
-@@ -59,7 +59,7 @@
- 
- WITHUNIX =unix.cma -cclib -lunix
- 
--WITHSTR =str.cma -cclib -lstr
-+WITHSTR =str.cma -cclib -lcamlstr
- 
- WITHBIGARRAY =bigarray.cma -cclib -lbigarray
- 
diff --git a/pkgs/applications/science/misc/megam/ocaml-includes.patch b/pkgs/applications/science/misc/megam/ocaml-includes.patch
deleted file mode 100644
index d4f38949b4d3..000000000000
--- a/pkgs/applications/science/misc/megam/ocaml-includes.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
---- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
-+++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
-@@ -41,7 +41,7 @@
- #
- # The Caml compilers. #
- # You may fix here the path to access the Caml compiler on your machine
--CAMLC = ocamlc -g
-+CAMLC = ocamlc -g $(WITHCLIBS)
- CAMLOPT = ocamlopt -unsafe -ccopt -O4 -ccopt -ffast-math -inline 99999 
- CAMLDEP = ocamldep
- CAMLLEX = ocamllex
-@@ -70,7 +70,7 @@
- WITHDBM =dbm.cma -cclib -lmldbm -cclib -lndbm
- 
- #WITHCLIBS =-I /usr/lib/ocaml/3.09.2/caml
--WITHCLIBS =-I /usr/lib/ocaml/caml
-+WITHCLIBS =-I $(CAML_INCLUDES) -I +unix -I +str
- 
- ################ End of user's variables #####################
- 
diff --git a/pkgs/by-name/me/megam/ocaml-3.12.patch b/pkgs/by-name/me/megam/ocaml-3.12.patch
new file mode 100644
index 000000000000..8265acf6e4a7
--- /dev/null
+++ b/pkgs/by-name/me/megam/ocaml-3.12.patch
@@ -0,0 +1,12 @@
+diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
+--- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
++++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
+@@ -59,7 +59,7 @@
+ 
+ WITHUNIX =unix.cma -cclib -lunix
+ 
+-WITHSTR =str.cma -cclib -lstr
++WITHSTR =str.cma -cclib -lcamlstr
+ 
+ WITHBIGARRAY =bigarray.cma -cclib -lbigarray
+ 
diff --git a/pkgs/by-name/me/megam/ocaml-includes.patch b/pkgs/by-name/me/megam/ocaml-includes.patch
new file mode 100644
index 000000000000..d4f38949b4d3
--- /dev/null
+++ b/pkgs/by-name/me/megam/ocaml-includes.patch
@@ -0,0 +1,21 @@
+diff -ru megam_0.92/Makefile megam_0.92-b/Makefile
+--- megam_0.92/Makefile	2007-10-08 18:06:04.000000000 +0100
++++ megam_0.92-b/Makefile	2013-11-25 10:14:20.000000000 +0000
+@@ -41,7 +41,7 @@
+ #
+ # The Caml compilers. #
+ # You may fix here the path to access the Caml compiler on your machine
+-CAMLC = ocamlc -g
++CAMLC = ocamlc -g $(WITHCLIBS)
+ CAMLOPT = ocamlopt -unsafe -ccopt -O4 -ccopt -ffast-math -inline 99999 
+ CAMLDEP = ocamldep
+ CAMLLEX = ocamllex
+@@ -70,7 +70,7 @@
+ WITHDBM =dbm.cma -cclib -lmldbm -cclib -lndbm
+ 
+ #WITHCLIBS =-I /usr/lib/ocaml/3.09.2/caml
+-WITHCLIBS =-I /usr/lib/ocaml/caml
++WITHCLIBS =-I $(CAML_INCLUDES) -I +unix -I +str
+ 
+ ################ End of user's variables #####################
+ 
diff --git a/pkgs/by-name/me/megam/package.nix b/pkgs/by-name/me/megam/package.nix
new file mode 100644
index 000000000000..53f1760943a0
--- /dev/null
+++ b/pkgs/by-name/me/megam/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ocaml-ng,
+  ncurses,
+}:
+
+let
+  inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
+in
+
+stdenv.mkDerivation {
+  pname = "megam";
+  version = "0.92";
+
+  src = fetchurl {
+    url = "http://hal3.name/megam/megam_src.tgz";
+    hash = "sha256-3A6fWf+FE0Sf471AsmAUH4nIik7fbdyLijlMdY5Jck4=";
+  };
+
+  patches = [
+    ./ocaml-includes.patch
+    ./ocaml-3.12.patch
+  ];
+
+  postPatch = ''
+    # Deprecated in ocaml 3.10 https://github.com/ocaml/ocaml/commit/f6190f3d0c49c5220d443ee8d03ca5072d68aa87
+    # Deprecated in ocaml 3.08 https://github.com/ocaml/ocaml/commit/0c7aecb88dc696f66f49f3bed54a037361a26b8d
+    substituteInPlace fastdot_c.c --replace-fail copy_double caml_copy_double --replace-fail Bigarray_val Caml_ba_array_val --replace-fail caml_bigarray caml_ba_array
+    # They were already deprecated in 3.12 https://v2.ocaml.org/releases/3.12/htmlman/libref/Array.html
+    substituteInPlace abffs.ml main.ml --replace-fail create_matrix make_matrix
+    substituteInPlace intHashtbl.ml --replace-fail Array.create Array.make
+  '';
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ ocaml ];
+
+  buildInputs = [ ncurses ];
+
+  makeFlags = [
+    "CAML_INCLUDES=${ocaml}/lib/ocaml/caml"
+    ("WITHBIGARRAY=" + lib.optionalString (lib.versionOlder ocaml.version "4.08.0") "bigarray.cma")
+    "all"
+    "opt"
+  ];
+
+  # see https://bugzilla.redhat.com/show_bug.cgi?id=435559
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 megam $out/bin/megam
+    install -Dm755 megam.opt $out/bin/megam.opt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "MEGA Model Optimization Package";
+    longDescription = ''
+      The software here is an implementation of maximum likelihood and maximum a
+      posterior optimization of the parameters of these models. The algorithms
+      used are much more efficient than the iterative scaling techniques used in
+      almost every other maxent package out there.
+    '';
+    homepage = "http://www.umiacs.umd.edu/~hal/megam";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ leixb ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65d5ae575b6a..8e2620988152 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10633,8 +10633,6 @@ with pkgs;
     cudaSupport = true;
   };
 
-  megam = callPackage ../applications/science/misc/megam { };
-
   spyder = with python3.pkgs; toPythonApplication spyder;
 
   ### SCIENCE / PHYSICS
