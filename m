From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abella: migrate to by-name
Date: Sun, 28 Jun 2026 18:31:27 +0000
Message-ID: <536397.patch.558c28699212@nixpkgs.nixlore.dev>
In-Reply-To: <536397@nixpkgs.nixlore.dev>
References: <536397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536397/commits/558c28699212d45f85208c70f6639f2343522904
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../science/logic/abella/default.nix          | 61 -------------------
 pkgs/by-name/ab/abella/package.nix            | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/science/logic/abella/default.nix
 create mode 100644 pkgs/by-name/ab/abella/package.nix

diff --git a/pkgs/applications/science/logic/abella/default.nix b/pkgs/applications/science/logic/abella/default.nix
deleted file mode 100644
index 5902450717b6..000000000000
--- a/pkgs/applications/science/logic/abella/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  rsync,
-  ocamlPackages,
-  dune,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "abella";
-  version = "2.0.8";
-
-  src = fetchurl {
-    url = "http://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
-    hash = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    rsync
-    dune
-  ]
-  ++ (with ocamlPackages; [
-    ocaml
-    menhir
-    findlib
-  ]);
-  buildInputs = with ocamlPackages; [
-    cmdliner
-    yojson
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    rsync -av _build/default/src/abella.exe    $out/bin/abella
-
-    mkdir -p $out/share/emacs/site-lisp/abella/
-    rsync -av emacs/    $out/share/emacs/site-lisp/abella/
-
-    mkdir -p $out/share/abella/examples
-    rsync -av examples/ $out/share/abella/examples/
-  '';
-
-  meta = {
-    description = "Interactive theorem prover";
-    mainProgram = "abella";
-    longDescription = ''
-      Abella is an interactive theorem prover based on lambda-tree syntax.
-      This means that Abella is well-suited for reasoning about the meta-theory
-      of programming languages and other logical systems which manipulate
-      objects with binding.
-    '';
-    homepage = "https://abella-prover.org";
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.bcdarwin ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/ab/abella/package.nix b/pkgs/by-name/ab/abella/package.nix
new file mode 100644
index 000000000000..5902450717b6
--- /dev/null
+++ b/pkgs/by-name/ab/abella/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  rsync,
+  ocamlPackages,
+  dune,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "abella";
+  version = "2.0.8";
+
+  src = fetchurl {
+    url = "http://abella-prover.org/distributions/abella-${finalAttrs.version}.tar.gz";
+    hash = "sha256-80b/RUpE3KRY0Qu8eeTxAbk6mwGG6jVTPOP0qFjyj2M=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    rsync
+    dune
+  ]
+  ++ (with ocamlPackages; [
+    ocaml
+    menhir
+    findlib
+  ]);
+  buildInputs = with ocamlPackages; [
+    cmdliner
+    yojson
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    rsync -av _build/default/src/abella.exe    $out/bin/abella
+
+    mkdir -p $out/share/emacs/site-lisp/abella/
+    rsync -av emacs/    $out/share/emacs/site-lisp/abella/
+
+    mkdir -p $out/share/abella/examples
+    rsync -av examples/ $out/share/abella/examples/
+  '';
+
+  meta = {
+    description = "Interactive theorem prover";
+    mainProgram = "abella";
+    longDescription = ''
+      Abella is an interactive theorem prover based on lambda-tree syntax.
+      This means that Abella is well-suited for reasoning about the meta-theory
+      of programming languages and other logical systems which manipulate
+      objects with binding.
+    '';
+    homepage = "https://abella-prover.org";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.bcdarwin ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1804ddd67af..cdbd50d537e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10513,8 +10513,6 @@ with pkgs;
 
   ### SCIENCE/LOGIC
 
-  abella = callPackage ../applications/science/logic/abella { };
-
   inherit
     (callPackage ./rocq-packages.nix {
       inherit (ocaml-ng)
