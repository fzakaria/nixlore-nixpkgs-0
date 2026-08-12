From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coccinelle: migrate to by-name
Date: Wed, 12 Aug 2026 20:22:32 +0000
Message-ID: <552032.patch.0ef414db0c09@nixpkgs.nixlore.dev>
In-Reply-To: <552032@nixpkgs.nixlore.dev>
References: <552032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552032/commits/0ef414db0c096f585705485ee2a700af50ab5059
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coccinelle/package.nix        | 68 +++++++++++++++++++
 .../tools/misc/coccinelle/default.nix         | 68 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 68 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/co/coccinelle/package.nix
 delete mode 100644 pkgs/development/tools/misc/coccinelle/default.nix

diff --git a/pkgs/by-name/co/coccinelle/package.nix b/pkgs/by-name/co/coccinelle/package.nix
new file mode 100644
index 000000000000..1b54815ef1a3
--- /dev/null
+++ b/pkgs/by-name/co/coccinelle/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  ocaml-ng,
+  pkg-config,
+  autoreconfHook,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coccinelle";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    repo = "coccinelle";
+    tag = finalAttrs.version;
+    owner = "coccinelle";
+    hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
+  };
+
+  nativeBuildInputs = with ocamlPackages; [
+    autoreconfHook
+    pkg-config
+    ocaml
+    findlib
+    menhir
+  ];
+
+  buildInputs = with ocamlPackages; [
+    ocaml_pcre
+    parmap
+    pyml
+    stdcompat
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    # Ensure dependencies from Nixpkgs are picked up.
+    rm -rf bundles/
+  '';
+
+  meta = {
+    description = "Program to apply semantic patches to C code";
+    longDescription = ''
+      Coccinelle is a program matching and transformation engine which
+      provides the language SmPL (Semantic Patch Language) for
+      specifying desired matches and transformations in C code.
+      Coccinelle was initially targeted towards performing collateral
+      evolutions in Linux.  Such evolutions comprise the changes that
+      are needed in client code in response to evolutions in library
+      APIs, and may include modifications such as renaming a function,
+      adding a function argument whose value is somehow
+      context-dependent, and reorganizing a data structure.  Beyond
+      collateral evolutions, Coccinelle is successfully used (by us
+      and others) for finding and fixing bugs in systems code.
+    '';
+
+    homepage = "https://coccinelle.gitlabpages.inria.fr/website/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.thoughtpolice ];
+  };
+})
diff --git a/pkgs/development/tools/misc/coccinelle/default.nix b/pkgs/development/tools/misc/coccinelle/default.nix
deleted file mode 100644
index 1b54815ef1a3..000000000000
--- a/pkgs/development/tools/misc/coccinelle/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  ocaml-ng,
-  pkg-config,
-  autoreconfHook,
-}:
-
-let
-  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "coccinelle";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    repo = "coccinelle";
-    tag = finalAttrs.version;
-    owner = "coccinelle";
-    hash = "sha256-ZNWuloXhAXWNNoVWLOuDbC3e6KNL7nzM2346tB04qXA=";
-  };
-
-  nativeBuildInputs = with ocamlPackages; [
-    autoreconfHook
-    pkg-config
-    ocaml
-    findlib
-    menhir
-  ];
-
-  buildInputs = with ocamlPackages; [
-    ocaml_pcre
-    parmap
-    pyml
-    stdcompat
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  postPatch = ''
-    # Ensure dependencies from Nixpkgs are picked up.
-    rm -rf bundles/
-  '';
-
-  meta = {
-    description = "Program to apply semantic patches to C code";
-    longDescription = ''
-      Coccinelle is a program matching and transformation engine which
-      provides the language SmPL (Semantic Patch Language) for
-      specifying desired matches and transformations in C code.
-      Coccinelle was initially targeted towards performing collateral
-      evolutions in Linux.  Such evolutions comprise the changes that
-      are needed in client code in response to evolutions in library
-      APIs, and may include modifications such as renaming a function,
-      adding a function argument whose value is somehow
-      context-dependent, and reorganizing a data structure.  Beyond
-      collateral evolutions, Coccinelle is successfully used (by us
-      and others) for finding and fixing bugs in systems code.
-    '';
-
-    homepage = "https://coccinelle.gitlabpages.inria.fr/website/";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.thoughtpolice ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e078debe5565..3896986c92d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5016,8 +5016,6 @@ with pkgs;
     ];
   };
 
-  coccinelle = callPackage ../development/tools/misc/coccinelle { };
-
   credstash = with python3Packages; toPythonApplication credstash;
 
   css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
