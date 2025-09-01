From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pypy: put NIX_CFLAGS_COMPILE under env to fix withCFlags
Date: Mon, 01 Sep 2025 14:03:59 +0000
Message-ID: <439203.patch.6c77e93a0604@nixpkgs.nixlore.dev>
In-Reply-To: <439203@nixpkgs.nixlore.dev>
References: <439203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439203/commits/6c77e93a06047a0fae4abe009e821080dfb6ee4a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/pypy/default.nix       | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 7779b3fbba8f..fa97386d68ce 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -120,14 +120,16 @@ stdenv.mkDerivation rec {
   dontPatchShebangs = true;
   disallowedReferences = [ python ];
 
-  # fix compiler error in curses cffi module, where char* != const char*
-  NIX_CFLAGS_COMPILE =
-    if stdenv.cc.isClang then "-Wno-error=incompatible-function-pointer-types" else null;
-  C_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" buildInputs;
-  LIBRARY_PATH = lib.makeLibraryPath buildInputs;
-  LD_LIBRARY_PATH = lib.makeLibraryPath (
-    builtins.filter (x: x.outPath != stdenv.cc.libc.outPath or "") buildInputs
-  );
+  env = {
+    # fix compiler error in curses cffi module, where char* != const char*
+    NIX_CFLAGS_COMPILE =
+      if stdenv.cc.isClang then "-Wno-error=incompatible-function-pointer-types" else null;
+    C_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" buildInputs;
+    LIBRARY_PATH = lib.makeLibraryPath buildInputs;
+    LD_LIBRARY_PATH = lib.makeLibraryPath (
+      builtins.filter (x: x.outPath != stdenv.cc.libc.outPath or "") buildInputs
+    );
+  };
 
   patches = [
     ./dont_fetch_vendored_deps.patch
