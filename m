From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] cubicle: migrate to by-name
Date: Mon, 08 Jun 2026 00:19:35 +0000
Message-ID: <529333.patch.5e211460be6e@nixpkgs.nixlore.dev>
In-Reply-To: <529333@nixpkgs.nixlore.dev>
References: <529333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529333/commits/5e211460be6ee2721a940a8c06053b1f5c32aad2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/logic/cubicle/default.nix         | 48 -----------------
 pkgs/by-name/cu/cubicle/package.nix           | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 51 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/cubicle/default.nix
 create mode 100644 pkgs/by-name/cu/cubicle/package.nix

diff --git a/pkgs/applications/science/logic/cubicle/default.nix b/pkgs/applications/science/logic/cubicle/default.nix
deleted file mode 100644
index 10a0b4044f13..000000000000
--- a/pkgs/applications/science/logic/cubicle/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  which,
-  ocamlPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cubicle";
-  version = "1.2.0";
-  src = fetchurl {
-    url = "https://github.com/cubicle-model-checker/cubicle/archive/refs/tags/${version}.tar.gz";
-    hash = "sha256-/EtbXpyXqRm0jGcMfGLAEwdr92061edjFys1V7/w6/Y=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    which
-  ]
-  ++ (with ocamlPackages; [
-    findlib
-    ocaml
-  ]);
-
-  buildInputs = with ocamlPackages; [
-    functory
-    num
-  ];
-
-  # https://github.com/cubicle-model-checker/cubicle/issues/1
-  env = {
-    OCAMLC = "ocamlfind ocamlc -package num";
-    OCAMLOPT = "ocamlfind ocamlopt -package num";
-  };
-
-  meta = {
-    description = "Open source model checker for verifying safety properties of array-based systems";
-    mainProgram = "cubicle";
-    homepage = "https://cubicle.lri.fr/";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ dwarfmaster ];
-  };
-}
diff --git a/pkgs/by-name/cu/cubicle/package.nix b/pkgs/by-name/cu/cubicle/package.nix
new file mode 100644
index 000000000000..4b74a10f6b4a
--- /dev/null
+++ b/pkgs/by-name/cu/cubicle/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  which,
+  ocaml-ng,
+}:
+
+let
+  ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cubicle";
+  version = "1.2.0";
+  src = fetchurl {
+    url = "https://github.com/cubicle-model-checker/cubicle/archive/refs/tags/${finalAttrs.version}.tar.gz";
+    hash = "sha256-/EtbXpyXqRm0jGcMfGLAEwdr92061edjFys1V7/w6/Y=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    which
+  ]
+  ++ (with ocamlPackages; [
+    findlib
+    ocaml
+  ]);
+
+  buildInputs = with ocamlPackages; [
+    functory
+    num
+  ];
+
+  # https://github.com/cubicle-model-checker/cubicle/issues/1
+  env = {
+    OCAMLC = "ocamlfind ocamlc -package num";
+    OCAMLOPT = "ocamlfind ocamlopt -package num";
+  };
+
+  meta = {
+    description = "Open source model checker for verifying safety properties of array-based systems";
+    mainProgram = "cubicle";
+    homepage = "https://cubicle.lri.fr/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ dwarfmaster ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24e30f7808db..ea82fe155297 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10723,10 +10723,6 @@ with pkgs;
     coq
     ;
 
-  cubicle = callPackage ../applications/science/logic/cubicle {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
-
   ekrhyper = callPackage ../applications/science/logic/ekrhyper {
     ocaml = ocaml-ng.ocamlPackages_4_14_unsafe_string.ocaml;
   };
