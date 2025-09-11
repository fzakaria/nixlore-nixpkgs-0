From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pypy: fix eval
Date: Thu, 11 Sep 2025 22:56:43 +0000
Message-ID: <442224.patch.c71ffb21a9d0@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224/commits/c71ffb21a9d0adcf785c5bd3a0bd69bd0a650b57
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/pypy/default.nix      | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index fa97386d68ce..5f4f0d537e0a 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -120,16 +120,18 @@ stdenv.mkDerivation rec {
   dontPatchShebangs = true;
   disallowedReferences = [ python ];
 
-  env = {
-    # fix compiler error in curses cffi module, where char* != const char*
-    NIX_CFLAGS_COMPILE =
-      if stdenv.cc.isClang then "-Wno-error=incompatible-function-pointer-types" else null;
-    C_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" buildInputs;
-    LIBRARY_PATH = lib.makeLibraryPath buildInputs;
-    LD_LIBRARY_PATH = lib.makeLibraryPath (
-      builtins.filter (x: x.outPath != stdenv.cc.libc.outPath or "") buildInputs
-    );
-  };
+  env =
+    lib.optionalAttrs stdenv.cc.isClang {
+      # fix compiler error in curses cffi module, where char* != const char*
+      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-function-pointer-types";
+    }
+    // {
+      C_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" buildInputs;
+      LIBRARY_PATH = lib.makeLibraryPath buildInputs;
+      LD_LIBRARY_PATH = lib.makeLibraryPath (
+        builtins.filter (x: x.outPath != stdenv.cc.libc.outPath or "") buildInputs
+      );
+    };
 
   patches = [
     ./dont_fetch_vendored_deps.patch
