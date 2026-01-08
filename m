From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/30] duktape: enable MinGW
Date: Thu, 08 Jan 2026 16:06:49 +0000
Message-ID: <478115.patch.6cd3b594c88f@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/6cd3b594c88f1fc359f3aecff4d010235784ef71
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Build shared library (DLL)
- Fix install layout for Windows
- Install import library for downstream linking
Refs: MSYS2 mingw-w64-duktape.
---
 pkgs/by-name/du/duktape/package.nix | 31 ++++++++++++++++++++++++++---
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/duktape/package.nix b/pkgs/by-name/du/duktape/package.nix
index 31a733872abb..94befcab6a06 100644
--- a/pkgs/by-name/du/duktape/package.nix
+++ b/pkgs/by-name/du/duktape/package.nix
@@ -25,19 +25,44 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     make -f Makefile.cmdline
   ''
-  + lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+  + lib.optionalString (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMinGW) ''
     make INSTALL_PREFIX="$out" -f Makefile.sharedlibrary
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMinGW) ''
+    # The upstream shared library Makefile produces a Unix-named .so even on MinGW,
+    # which doesn't provide an import/static library for consumers (e.g. libproxy).
+    # Build and install a conventional static library instead.
+    $CC -c $NIX_CFLAGS_COMPILE -Isrc -o duktape.o src/duktape.c
+    $AR rcs libduktape.a duktape.o
   '';
 
   installPhase = ''
     install -d $out/bin
-    install -m755 duk $out/bin/
+    install -m755 "duk${stdenv.hostPlatform.extensions.executable}" $out/bin/
   ''
-  + lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+  + lib.optionalString (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isMinGW) ''
     install -d $out/lib/pkgconfig
     install -d $out/include
 
     make INSTALL_PREFIX="$out" -f Makefile.sharedlibrary install
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isMinGW) ''
+    install -d $out/lib $out/lib/pkgconfig $out/include
+    install -m644 libduktape.a $out/lib/
+    install -m644 src/duktape.h src/duk_config.h $out/include/
+
+    cat > $out/lib/pkgconfig/duktape.pc <<EOF
+    prefix=$out
+    exec_prefix=$out
+    libdir=$out/lib
+    includedir=$out/include
+
+    Name: duktape
+    Description: Embeddable Javascript engine, with a focus on portability and compact footprint
+    Version: ${finalAttrs.version}
+    Libs: -L$out/lib -lduktape -lm
+    Cflags: -I$out/include
+    EOF
   '';
 
   enableParallelBuilding = true;
