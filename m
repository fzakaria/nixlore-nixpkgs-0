From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] advi: move to by-name
Date: Sun, 20 Sep 2026 18:10:51 +0000
Message-ID: <565300.patch.d8a512130645@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/d8a512130645431b28e97a0f38f656a9817ed0f7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ad/advi/package.nix            | 83 +++++++++++++++++++++
 pkgs/tools/typesetting/tex/advi/default.nix | 82 --------------------
 pkgs/top-level/all-packages.nix             |  4 -
 3 files changed, 83 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/ad/advi/package.nix
 delete mode 100644 pkgs/tools/typesetting/tex/advi/default.nix

diff --git a/pkgs/by-name/ad/advi/package.nix b/pkgs/by-name/ad/advi/package.nix
new file mode 100644
index 000000000000..f844644a8149
--- /dev/null
+++ b/pkgs/by-name/ad/advi/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchurl,
+  lib,
+  makeWrapper,
+  writeShellScriptBin,
+  ghostscriptX,
+  ocaml-ng,
+  texliveMedium,
+  which,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+  # simplified fake-opam edited from tweag's opam-nix
+  fake-opam = writeShellScriptBin "opam" ''
+    case "$1 $2" in
+      "config var")
+        case "$3" in
+          man) echo "$out/share/man";;
+          etc) echo "$out/etc";;
+          doc) echo "$out/share/doc";;
+          share) echo "$out/share";;
+          prefix) echo "$out";;
+          *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
+        esac;;
+      *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
+    esac
+  '';
+
+  # texlive currently does not symlink kpsexpand
+  kpsexpand = writeShellScriptBin "kpsexpand" ''
+    exec kpsetool -v
+  '';
+in
+ocamlPackages.buildDunePackage rec {
+  pname = "advi";
+  version = "2.0.0";
+
+  minimalOCamlVersion = "4.11";
+
+  src = fetchurl {
+    url = "http://advi.inria.fr/advi-${version}.tar.gz";
+    hash = "sha256-c0DQHlvdekJyXCxmR4+Ut/njtoCzmqX6hNazNv8PpBQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace ./Makefile \
+      --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
+      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"
+    substituteInPlace ./src/discover.sh \
+      --replace 'gs_path=$(which gs)' 'gs_path=${ghostscriptX}/bin/gs'
+  '';
+
+  duneVersion = "3";
+
+  nativeBuildInputs = [
+    fake-opam
+    kpsexpand
+    makeWrapper
+    texliveMedium
+    which
+  ];
+  buildInputs = with ocamlPackages; [
+    camlimages
+    ghostscriptX
+    graphics
+  ];
+
+  # install additional files (such as man pages)
+  preInstall = ''
+    make install
+  '';
+
+  # TODO: redirect /share/advi/tex/latex to tex output compatible with texlive.combine
+  # (requires patching check() in advi-latex-files)
+
+  meta = {
+    homepage = "http://advi.inria.fr/";
+    description = "Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX";
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ lib.maintainers.xworld21 ];
+  };
+}
diff --git a/pkgs/tools/typesetting/tex/advi/default.nix b/pkgs/tools/typesetting/tex/advi/default.nix
deleted file mode 100644
index 1a5521f0555e..000000000000
--- a/pkgs/tools/typesetting/tex/advi/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  fetchurl,
-  lib,
-  makeWrapper,
-  writeShellScriptBin,
-  ghostscriptX,
-  ocamlPackages,
-  texliveMedium,
-  which,
-}:
-
-let
-  # simplified fake-opam edited from tweag's opam-nix
-  fake-opam = writeShellScriptBin "opam" ''
-    case "$1 $2" in
-      "config var")
-        case "$3" in
-          man) echo "$out/share/man";;
-          etc) echo "$out/etc";;
-          doc) echo "$out/share/doc";;
-          share) echo "$out/share";;
-          prefix) echo "$out";;
-          *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
-        esac;;
-      *) echo "fake-opam does not understand arguments: $@" ; exit 1 ;;
-    esac
-  '';
-
-  # texlive currently does not symlink kpsexpand
-  kpsexpand = writeShellScriptBin "kpsexpand" ''
-    exec kpsetool -v
-  '';
-in
-ocamlPackages.buildDunePackage rec {
-  pname = "advi";
-  version = "2.0.0";
-
-  minimalOCamlVersion = "4.11";
-
-  src = fetchurl {
-    url = "http://advi.inria.fr/advi-${version}.tar.gz";
-    hash = "sha256-c0DQHlvdekJyXCxmR4+Ut/njtoCzmqX6hNazNv8PpBQ=";
-  };
-
-  postPatch = ''
-    substituteInPlace ./Makefile \
-      --replace "\$(DUNE) install \$(DUNEROOT) --display=short" \
-      "\$(DUNE) install \$(DUNEROOT) --prefix $out --docdir $out/share/doc --mandir $out/share/man"
-    substituteInPlace ./src/discover.sh \
-      --replace 'gs_path=$(which gs)' 'gs_path=${ghostscriptX}/bin/gs'
-  '';
-
-  duneVersion = "3";
-
-  nativeBuildInputs = [
-    fake-opam
-    kpsexpand
-    makeWrapper
-    texliveMedium
-    which
-  ];
-  buildInputs = with ocamlPackages; [
-    camlimages
-    ghostscriptX
-    graphics
-  ];
-
-  # install additional files (such as man pages)
-  preInstall = ''
-    make install
-  '';
-
-  # TODO: redirect /share/advi/tex/latex to tex output compatible with texlive.combine
-  # (requires patching check() in advi-latex-files)
-
-  meta = {
-    homepage = "http://advi.inria.fr/";
-    description = "Unix-platform DVI previewer and a programmable presenter for slides written in LaTeX";
-    license = lib.licenses.lgpl21Only;
-    maintainers = [ lib.maintainers.xworld21 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3db4a708508e..26402e329522 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1558,10 +1558,6 @@ with pkgs;
 
   ### TOOLS/TYPESETTING/TEX
 
-  advi = callPackage ../tools/typesetting/tex/advi {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   dblatexFull = dblatex.override { enableAllFeatures = true; };
 
   latex2mathml = with python3Packages; toPythonApplication latex2mathml;
