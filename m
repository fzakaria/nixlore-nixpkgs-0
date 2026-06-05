From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hol_light: move to by-name/
Date: Fri, 05 Jun 2026 15:35:16 +0000
Message-ID: <528475.patch.a6de94419ae9@nixpkgs.nixlore.dev>
In-Reply-To: <528475@nixpkgs.nixlore.dev>
References: <528475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528475/commits/a6de94419ae97d9f5e0344b66a1d78a923df8d45
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58a1315c6188b0966b77700399614df7e3afd05d)
---
 ...a_j-accept-camlp5-8.05-for-OCaml-5.4.patch |  22 ---
 .../0002-link-findlib-into-ocaml-hol.patch    |  12 --
 .../science/logic/hol_light/default.nix       | 129 -----------------
 ...a_j-accept-camlp5-8.05-for-OCaml-5.4.patch |  22 +++
 .../0002-link-findlib-into-ocaml-hol.patch    |  12 ++
 pkgs/by-name/ho/hol_light/package.nix         | 135 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 pkgs/top-level/ocaml-packages.nix             |   3 +-
 8 files changed, 170 insertions(+), 167 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
 delete mode 100644 pkgs/applications/science/logic/hol_light/0002-link-findlib-into-ocaml-hol.patch
 delete mode 100644 pkgs/applications/science/logic/hol_light/default.nix
 create mode 100644 pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
 create mode 100644 pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch
 create mode 100644 pkgs/by-name/ho/hol_light/package.nix

diff --git a/pkgs/applications/science/logic/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch b/pkgs/applications/science/logic/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
deleted file mode 100644
index b47e4a62c486..000000000000
--- a/pkgs/applications/science/logic/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
-Date: Sat, 30 May 2026 16:37:44 +0800
-Subject: pa_j: accept camlp5 8.05 for OCaml 5.4
-
-Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
----
- pa_j/chooser.sh | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/pa_j/chooser.sh b/pa_j/chooser.sh
-index 5ec8d00..de5c8c8 100755
---- a/pa_j/chooser.sh
-+++ b/pa_j/chooser.sh
-@@ -20,7 +20,7 @@ CAMLP5_FULL_VERSION=`camlp5 -v 2>&1 | cut -f3 -d' ' | cut -f1-3 -d'.' | cut -f1
- 
- if test ${OCAML_BINARY_VERSION} = "3.0"
- then echo "pa_j_${OCAML_VERSION}.ml"
--elif test ${CAMLP5_FULL_VERSION} = "8.04.00"
-+elif test ${CAMLP5_BINARY_VERSION} = "8.04" -o ${CAMLP5_BINARY_VERSION} = "8.05"
- then
-   if test ${OCAML_BINARY_VERSION} = "5.4"
-   then echo "pa_j_5.4_8.04.00.ml"
diff --git a/pkgs/applications/science/logic/hol_light/0002-link-findlib-into-ocaml-hol.patch b/pkgs/applications/science/logic/hol_light/0002-link-findlib-into-ocaml-hol.patch
deleted file mode 100644
index 688f2e0506fe..000000000000
--- a/pkgs/applications/science/logic/hol_light/0002-link-findlib-into-ocaml-hol.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Makefile b/Makefile
---- a/Makefile
-+++ b/Makefile
-@@ -128,7 +128,7 @@
- hol.sh: pa_j.cmo ${HOLSRC} bignum.cmo hol_loader.cmo update_database.ml
- 	if [ `uname` = "Linux" ] || [ `uname` = "Darwin" ] ; then \
- 		if [ ${OCAML_UNARY_VERSION} = "5" ] || [ ${OCAML_VERSION} = "4.14" ] ; then \
--			ocamlfind ocamlmktop -package zarith -o ocaml-hol zarith.cma bignum.cmo hol_loader.cmo ; \
-+			ocamlfind ocamlmktop -package zarith,findlib -o ocaml-hol zarith.cma bignum.cmo hol_loader.cmo ; \
- 			sed "s^__DIR__^`pwd`^g; s^__USE_MODULE__^$(HOLLIGHT_USE_MODULE)^g" hol_4.14.sh > hol.sh ; \
- 		else \
- 			ocamlmktop -o ocaml-hol nums.cma bignum.cmo hol_loader.cmo ; \
diff --git a/pkgs/applications/science/logic/hol_light/default.nix b/pkgs/applications/science/logic/hol_light/default.nix
deleted file mode 100644
index 5c10c8e1a184..000000000000
--- a/pkgs/applications/science/logic/hol_light/default.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-  writeText,
-  ocaml,
-  findlib,
-  zarith,
-  camlp5,
-  camlp-streams,
-  fmt,
-  pcre2,
-  ledit,
-  bash,
-}:
-
-let
-  ocamlPath = lib.makeSearchPath "/lib/ocaml/${ocaml.version}/site-lib" [
-    camlp5
-    camlp-streams
-    fmt
-    pcre2
-    zarith
-  ];
-  stublibsPath = lib.makeSearchPath "/lib/ocaml/${ocaml.version}/site-lib/stublibs" [
-    zarith
-    pcre2
-  ];
-in
-
-stdenv.mkDerivation {
-  pname = "hol_light";
-  version = "0-unstable-2026-05-19";
-
-  src = fetchFromGitHub {
-    owner = "jrh13";
-    repo = "hol-light";
-    rev = "9b510bc76da4cecf6e509be44d327c9236ec273f";
-    hash = "sha256-QaTDrGHpHvEde2AK/SD7eM+bAC9vN5o+dQqW1oau1Yo=";
-  };
-
-  patches = [
-    # Accept camlp5 8.05 in the pa_j chooser; submitted upstream.
-    ./0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
-    # Link findlib into ocaml-hol so `#use "topfind"` works in the sandbox.
-    ./0002-link-findlib-into-ocaml-hol.patch
-  ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    camlp5
-    makeBinaryWrapper
-  ];
-  buildInputs = [
-    bash
-    ocaml
-    findlib
-    camlp5
-    ledit
-  ];
-  propagatedBuildInputs = [
-    camlp-streams
-    fmt
-    pcre2
-    zarith
-  ];
-
-  setupHook = writeText "hol-light-setup-hook.sh" ''
-    addHolLight () {
-      if test -d "''$1/lib/hol_light"; then
-        export HOLLIGHT_DIR="''$1/lib/hol_light"
-      fi
-    }
-    addEnvHooks "$targetOffset" addHolLight
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-    patchShebangs .
-    HOLLIGHT_USE_MODULE=1 make hol.sh
-    HOLLIGHT_USE_MODULE=1 make
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/lib/hol_light"
-    cp -a . "$out/lib/hol_light"
-    # The Makefile bakes the build directory into hol.sh; regenerate it
-    # pointing at the install location.
-    sed "s^__DIR__^$out/lib/hol_light^g; s^__USE_MODULE__^1^g" hol_4.14.sh \
-      > "$out/lib/hol_light/hol.sh"
-    chmod +x "$out/lib/hol_light/hol.sh"
-    # Add the findlib site-lib so the toplevel can `#use "topfind"`.
-    substituteInPlace "$out/lib/hol_light/hol.sh" \
-      --replace-fail '-init ''${HOL_ML_PATH} -I ''${HOLLIGHT_DIR}' \
-        '-init ''${HOL_ML_PATH} -I ''${HOLLIGHT_DIR} -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib'
-    makeWrapper "$out/lib/hol_light/hol.sh" "$out/bin/hol_light" \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          ocaml
-          findlib
-          camlp5
-          ledit
-        ]
-      } \
-      --set OCAMLPATH "${ocamlPath}" \
-      --prefix CAML_LD_LIBRARY_PATH : "${stublibsPath}"
-    ln -s hol_light "$out/bin/hol.sh"
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Interactive theorem prover based on Higher-Order Logic";
-    homepage = "http://www.cl.cam.ac.uk/~jrh13/hol-light/";
-    mainProgram = "hol_light";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      thoughtpolice
-      vbgl
-      mkannwischer
-    ];
-  };
-}
diff --git a/pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch b/pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
new file mode 100644
index 000000000000..b47e4a62c486
--- /dev/null
+++ b/pkgs/by-name/ho/hol_light/0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
@@ -0,0 +1,22 @@
+From: "Matthias J. Kannwischer" <matthias@zerorisc.com>
+Date: Sat, 30 May 2026 16:37:44 +0800
+Subject: pa_j: accept camlp5 8.05 for OCaml 5.4
+
+Signed-off-by: Matthias J. Kannwischer <matthias@zerorisc.com>
+---
+ pa_j/chooser.sh | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pa_j/chooser.sh b/pa_j/chooser.sh
+index 5ec8d00..de5c8c8 100755
+--- a/pa_j/chooser.sh
++++ b/pa_j/chooser.sh
+@@ -20,7 +20,7 @@ CAMLP5_FULL_VERSION=`camlp5 -v 2>&1 | cut -f3 -d' ' | cut -f1-3 -d'.' | cut -f1
+ 
+ if test ${OCAML_BINARY_VERSION} = "3.0"
+ then echo "pa_j_${OCAML_VERSION}.ml"
+-elif test ${CAMLP5_FULL_VERSION} = "8.04.00"
++elif test ${CAMLP5_BINARY_VERSION} = "8.04" -o ${CAMLP5_BINARY_VERSION} = "8.05"
+ then
+   if test ${OCAML_BINARY_VERSION} = "5.4"
+   then echo "pa_j_5.4_8.04.00.ml"
diff --git a/pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch b/pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch
new file mode 100644
index 000000000000..688f2e0506fe
--- /dev/null
+++ b/pkgs/by-name/ho/hol_light/0002-link-findlib-into-ocaml-hol.patch
@@ -0,0 +1,12 @@
+diff --git a/Makefile b/Makefile
+--- a/Makefile
++++ b/Makefile
+@@ -128,7 +128,7 @@
+ hol.sh: pa_j.cmo ${HOLSRC} bignum.cmo hol_loader.cmo update_database.ml
+ 	if [ `uname` = "Linux" ] || [ `uname` = "Darwin" ] ; then \
+ 		if [ ${OCAML_UNARY_VERSION} = "5" ] || [ ${OCAML_VERSION} = "4.14" ] ; then \
+-			ocamlfind ocamlmktop -package zarith -o ocaml-hol zarith.cma bignum.cmo hol_loader.cmo ; \
++			ocamlfind ocamlmktop -package zarith,findlib -o ocaml-hol zarith.cma bignum.cmo hol_loader.cmo ; \
+ 			sed "s^__DIR__^`pwd`^g; s^__USE_MODULE__^$(HOLLIGHT_USE_MODULE)^g" hol_4.14.sh > hol.sh ; \
+ 		else \
+ 			ocamlmktop -o ocaml-hol nums.cma bignum.cmo hol_loader.cmo ; \
diff --git a/pkgs/by-name/ho/hol_light/package.nix b/pkgs/by-name/ho/hol_light/package.nix
new file mode 100644
index 000000000000..9cf947c92052
--- /dev/null
+++ b/pkgs/by-name/ho/hol_light/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  writeText,
+  ocamlPackages,
+  ledit,
+  bash,
+}:
+
+let
+  inherit (ocamlPackages)
+    ocaml
+    findlib
+    zarith
+    camlp5
+    camlp-streams
+    fmt
+    pcre2
+    ;
+in
+
+let
+  ocamlPath = lib.makeSearchPath "/lib/ocaml/${ocaml.version}/site-lib" [
+    camlp5
+    camlp-streams
+    fmt
+    pcre2
+    zarith
+  ];
+  stublibsPath = lib.makeSearchPath "/lib/ocaml/${ocaml.version}/site-lib/stublibs" [
+    zarith
+    pcre2
+  ];
+in
+
+stdenv.mkDerivation {
+  pname = "hol_light";
+  version = "0-unstable-2026-05-19";
+
+  src = fetchFromGitHub {
+    owner = "jrh13";
+    repo = "hol-light";
+    rev = "9b510bc76da4cecf6e509be44d327c9236ec273f";
+    hash = "sha256-QaTDrGHpHvEde2AK/SD7eM+bAC9vN5o+dQqW1oau1Yo=";
+  };
+
+  patches = [
+    # Accept camlp5 8.05 in the pa_j chooser; submitted upstream.
+    ./0001-pa_j-accept-camlp5-8.05-for-OCaml-5.4.patch
+    # Link findlib into ocaml-hol so `#use "topfind"` works in the sandbox.
+    ./0002-link-findlib-into-ocaml-hol.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    ocaml
+    findlib
+    camlp5
+    makeBinaryWrapper
+  ];
+  buildInputs = [
+    bash
+    ocaml
+    findlib
+    camlp5
+    ledit
+  ];
+  propagatedBuildInputs = [
+    camlp-streams
+    fmt
+    pcre2
+    zarith
+  ];
+
+  setupHook = writeText "hol-light-setup-hook.sh" ''
+    addHolLight () {
+      if test -d "''$1/lib/hol_light"; then
+        export HOLLIGHT_DIR="''$1/lib/hol_light"
+      fi
+    }
+    addEnvHooks "$targetOffset" addHolLight
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    patchShebangs .
+    HOLLIGHT_USE_MODULE=1 make hol.sh
+    HOLLIGHT_USE_MODULE=1 make
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/lib/hol_light"
+    cp -a . "$out/lib/hol_light"
+    # The Makefile bakes the build directory into hol.sh; regenerate it
+    # pointing at the install location.
+    sed "s^__DIR__^$out/lib/hol_light^g; s^__USE_MODULE__^1^g" hol_4.14.sh \
+      > "$out/lib/hol_light/hol.sh"
+    chmod +x "$out/lib/hol_light/hol.sh"
+    # Add the findlib site-lib so the toplevel can `#use "topfind"`.
+    substituteInPlace "$out/lib/hol_light/hol.sh" \
+      --replace-fail '-init ''${HOL_ML_PATH} -I ''${HOLLIGHT_DIR}' \
+        '-init ''${HOL_ML_PATH} -I ''${HOLLIGHT_DIR} -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib'
+    makeWrapper "$out/lib/hol_light/hol.sh" "$out/bin/hol_light" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ocaml
+          findlib
+          camlp5
+          ledit
+        ]
+      } \
+      --set OCAMLPATH "${ocamlPath}" \
+      --prefix CAML_LD_LIBRARY_PATH : "${stublibsPath}"
+    ln -s hol_light "$out/bin/hol.sh"
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Interactive theorem prover based on Higher-Order Logic";
+    homepage = "http://www.cl.cam.ac.uk/~jrh13/hol-light/";
+    mainProgram = "hol_light";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      thoughtpolice
+      vbgl
+      mkannwischer
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1adc70e3a7b5..46c45b52ff7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11138,8 +11138,6 @@ with pkgs;
     enableUnfree = true;
   };
 
-  inherit (ocamlPackages) hol_light;
-
   isabelle-components = recurseIntoAttrs (callPackage ../by-name/is/isabelle/components { });
 
   lean3 = lean;
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 6416a7daf1ff..6802e6228f46 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2336,8 +2336,6 @@ let
 
         google-drive-ocamlfuse = callPackage ../applications/networking/google-drive-ocamlfuse { };
 
-        hol_light = callPackage ../applications/science/logic/hol_light { };
-
         ### End ###
 
       }
@@ -2348,6 +2346,7 @@ let
         dune_2 = pkgs.dune_2; # Added 2025-12-08
         dune_3 = pkgs.dune_3; # Added 2025-12-08
         gd4o = throw "ocamlPackages.gd4o is not maintained, use ocamlPackages.gd instead";
+        hol_light = pkgs.hol_light; # Added 2026-06-02
         notty = throw "2026-05-05: notty is no longer maintained, use notty-community instead";
         ocaml-freestanding = throw "ocamlPackages.ocaml-freestanding has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
         ocaml-vdom = throw "2023-10-09: ocamlPackages.ocaml-vdom was renamed to ocamlPackages.vdom";
