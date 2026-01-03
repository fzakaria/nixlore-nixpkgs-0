From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] zvbi: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:42 +0000
Message-ID: <476638.patch.e5605c677db0@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/e5605c677db0e023f1d781a0ed627cf00c4ad19e
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MinGW shared builds require libtool -no-undefined and pthread support.

- Apply MSYS2's -no-undefined patch for MinGW shared libs
- Disable tests/examples on MinGW (not runnable under cross)
- Provide winpthreads to satisfy <pthread.h> usage and link with -lpthread

Reference: MSYS2 mingw-w64-zvbi packaging.
---
 pkgs/by-name/zv/zvbi/mingw-no-undefined.patch | 14 +++++++++++
 pkgs/by-name/zv/zvbi/package.nix              | 23 ++++++++++++++++---
 2 files changed, 34 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/zv/zvbi/mingw-no-undefined.patch

diff --git a/pkgs/by-name/zv/zvbi/mingw-no-undefined.patch b/pkgs/by-name/zv/zvbi/mingw-no-undefined.patch
new file mode 100644
index 000000000000..b8a51084693d
--- /dev/null
+++ b/pkgs/by-name/zv/zvbi/mingw-no-undefined.patch
@@ -0,0 +1,14 @@
+diff --git a/src/Makefile.am b/src/Makefile.am
+index a48c026..e32aeeb 100644
+--- a/src/Makefile.am
++++ b/src/Makefile.am
+@@ -124,7 +124,7 @@ libzvbi_la_LIBADD = \
+ 	$(LIBS) \
+ 	$(UNICODE_LIBS)
+ 
+-libzvbi_la_LDFLAGS = -version-info $(LIBZVBI_SO_VERSION)
++libzvbi_la_LDFLAGS = -version-info $(LIBZVBI_SO_VERSION) -no-undefined
+ 
+ libzvbi_chains_la_SOURCES = \
+ 	chains.c \
+
diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index 60a80c9269b7..014cd1ffe81e 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -6,6 +6,7 @@
   libiconv,
   libintl,
   stdenv,
+  windows,
   testers,
   validatePkgConfig,
 }:
@@ -21,11 +22,22 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-knc9PejugU6K4EQflfz91keZr3ZJqZu2TKFQFFJrxiI=";
   };
 
-  configureFlags = lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
-    "ac_cv_func_malloc_0_nonnull=yes"
-    "ac_cv_func_realloc_0_nonnull=yes"
+  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+    # MSYS2: mingw-w64-zvbi applies -no-undefined so shared libs can be built on MinGW.
+    ./mingw-no-undefined.patch
   ];
 
+  configureFlags =
+    lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
+      "ac_cv_func_malloc_0_nonnull=yes"
+      "ac_cv_func_realloc_0_nonnull=yes"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      # MSYS2 disables these for MinGW; also cross builds can't run them.
+      "--disable-examples"
+      "--disable-tests"
+    ];
+
   nativeBuildInputs = [
     autoreconfHook
     validatePkgConfig
@@ -34,8 +46,13 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     libiconv
     libintl
+  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # libzvbi.h includes <pthread.h> on MinGW; consumers must see winpthreads headers.
+    windows.pthreads
   ];
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isMinGW "-lpthread";
+
   outputs = [
     "out"
     "dev"
