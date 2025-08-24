From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maude: 3.4 -> 3.5
Date: Sun, 24 Aug 2025 08:40:47 +0000
Message-ID: <436408.patch.b678ce47d79c@nixpkgs.nixlore.dev>
In-Reply-To: <436408@nixpkgs.nixlore.dev>
References: <436408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436408/commits/b678ce47d79ce010304ad8de932954370af48a7b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maude/package.nix | 79 ++++++++++++++++---------------
 1 file changed, 41 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/ma/maude/package.nix b/pkgs/by-name/ma/maude/package.nix
index deea3053d2cf..9b7f61d52c81 100644
--- a/pkgs/by-name/ma/maude/package.nix
+++ b/pkgs/by-name/ma/maude/package.nix
@@ -1,48 +1,52 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  unzip,
-  makeWrapper,
-  flex,
+  fetchFromGitHub,
+  autoreconfHook,
   bison,
-  ncurses,
+  flex,
+  makeWrapper,
   buddy,
-  tecla,
-  libsigsegv,
-  gmpxx,
   cln,
+  cvc4,
+  gmpxx,
+  libsigsegv,
+  tecla,
   yices,
   # passthru.tests
   tamarin-prover,
 }:
 
-let
-  version = "3.4";
-in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "maude";
-  inherit version;
+  version = "3.5";
 
-  src = fetchurl {
-    url = "https://github.com/maude-lang/Maude/archive/refs/tags/Maude${version}.tar.gz";
-    sha256 = "IXWEWAmh388NpNSt9wnOpLkzhZ09N+AStO2wn5dRT8o=";
+  src = fetchFromGitHub {
+    owner = "maude-lang";
+    repo = "Maude";
+    tag = "Maude${finalAttrs.version}";
+    hash = "sha256-1no5K3+0N4MCg2Nr+9FgwWH6G9Inwh2MIYuA/auZhys=";
   };
 
+  # Always enabled in CVC4 1.8: https://github.com/CVC4/CVC4/pull/4519
+  postPatch = ''
+    sed -i '/rewrite-divk/d' src/Mixfix/cvc4_Bindings.cc
+  '';
+
   nativeBuildInputs = [
-    flex
+    autoreconfHook
     bison
-    unzip
+    flex
     makeWrapper
   ];
+
   buildInputs = [
-    ncurses
     buddy
-    tecla
+    cln
+    cvc4
     gmpxx
     libsigsegv
-    cln
+    tecla
     yices
   ];
 
@@ -54,22 +58,23 @@ stdenv.mkDerivation {
     "fortify"
   ];
 
-  # Fix for glibc-2.34, see
-  # https://gitweb.gentoo.org/repo/gentoo.git/commit/dev-lang/maude/maude-3.1-r1.ebuild?id=f021cc6cfa1e35eb9c59955830f1fd89bfcb26b4
-  configureFlags = [ "--without-libsigsegv" ];
+  __darwinAllowLocalNetworking = true;
+
+  configureScript = "../configure";
+
+  configureFlags = [
+    "--with-cvc4=yes"
+    "--with-yices2=yes"
+    "--prefix=${placeholder "out"}"
+    "--datadir=${placeholder "out"}/share/maude"
+  ];
+
+  makeFlags = [ "CVC4_LIB=-lcvc4 -lcln" ];
 
-  # Certain tests (in particular, Misc/fileTest) expect us to build in a subdirectory
-  # We'll use the directory Opt/ as suggested in INSTALL
   preConfigure = ''
-    mkdir Opt; cd Opt
-    configureFlagsArray=(
-      --datadir="$out/share/maude"
-      TECLA_LIBS="-ltecla -lncursesw"
-      LIBS="-lcln"
-      CFLAGS="-O3" CXXFLAGS="-O3"
-    )
+    mkdir -p build
+    cd build
   '';
-  configureScript = "../configure";
 
   doCheck = true;
 
@@ -89,7 +94,6 @@ stdenv.mkDerivation {
     description = "High-level specification language";
     mainProgram = "maude";
     license = lib.licenses.gpl2Plus;
-
     longDescription = ''
       Maude is a high-performance reflective language and system
       supporting both equational and rewriting logic specification and
@@ -99,8 +103,7 @@ stdenv.mkDerivation {
       equational specification and programming, Maude also supports
       rewriting logic computation.
     '';
-
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.peti ];
   };
-}
+})
