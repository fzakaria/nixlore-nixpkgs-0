From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: 1.4.4 -> 1.4.6
Date: Mon, 06 Apr 2026 05:10:23 +0000
Message-ID: <507174.patch.233ece11b28a@nixpkgs.nixlore.dev>
In-Reply-To: <507174@nixpkgs.nixlore.dev>
References: <507174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507174/commits/233ece11b28a746eb96a11f2bf3f6146f3a2f935
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhash/do-link-so.patch   | 22 ---------
 pkgs/by-name/rh/rhash/dont-fail-ln.patch | 59 ------------------------
 pkgs/by-name/rh/rhash/package.nix        |  9 +---
 3 files changed, 2 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/by-name/rh/rhash/do-link-so.patch
 delete mode 100644 pkgs/by-name/rh/rhash/dont-fail-ln.patch

diff --git a/pkgs/by-name/rh/rhash/do-link-so.patch b/pkgs/by-name/rh/rhash/do-link-so.patch
deleted file mode 100644
index d75df2d048cd..000000000000
--- a/pkgs/by-name/rh/rhash/do-link-so.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From b8c91ea6551e99e10352386cd46ea26973bb4a4d Mon Sep 17 00:00:00 2001
-From: Aleksey Kravchenko <rhash.admin@gmail.com>
-Date: Mon, 11 Sep 2023 03:49:20 +0300
-Subject: [PATCH] Fix #238: Build on Unix
-
----
- librhash/Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/librhash/Makefile b/librhash/Makefile
-index e8ee862..34f1263 100644
---- a/librhash/Makefile
-+++ b/librhash/Makefile
-@@ -27,7 +27,7 @@ install-lib-static: $(LIBRHASH_STATIC)
- install-lib-shared: $(LIBRHASH_SHARED) $(EXTRA_INSTALL_LIBSHARED)
- 	$(INSTALL) -d $(SO_DIR)
- 	$(INSTALL_SHARED) $(LIBRHASH_SHARED) $(SO_DIR)/
--	test "x$(LIBRHASH_SO_MAJ)" != "x$(LIBRHASH_SHARED)" || ( \
-+	test "x$(LIBRHASH_SO_MAJ)" = "x$(LIBRHASH_SHARED)" || ( \
- 	  rm -f $(LIBDIR)/$(LIBRHASH_SO_MAJ) && \
- 	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ) )
- 
diff --git a/pkgs/by-name/rh/rhash/dont-fail-ln.patch b/pkgs/by-name/rh/rhash/dont-fail-ln.patch
deleted file mode 100644
index 7703db5feb24..000000000000
--- a/pkgs/by-name/rh/rhash/dont-fail-ln.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-From 9ef90b958b7ae50aeeb5c269468034d73d6e2efe Mon Sep 17 00:00:00 2001
-From: Aleksey Kravchenko <rhash.admin@gmail.com>
-Date: Mon, 31 Jul 2023 02:48:15 +0300
-Subject: [PATCH] Fix #238: Build on *BSD
-
----
- configure         | 3 ++-
- librhash/Makefile | 8 ++++----
- 2 files changed, 6 insertions(+), 5 deletions(-)
-
-diff --git a/configure b/configure
-index dae76d5..39ef8c1 100755
---- a/configure
-+++ b/configure
-@@ -567,6 +567,7 @@ qnx()       { test "$OS_LC" = "qnx"; }
- sunos()     { test "$OS_LC" = "sunos"; }
- wine()      { test "$OS_LC" = "wine"; }
- win32()     { cygwin || mingw32 || mingw64 || msys || wine; }
-+bsd()       { dragonfly || freebsd || netbsd || openbsd ; }
- posix_make() { aix || bsdos || hpux || irix || qnx || sunos; }
- 
- #####################################################################
-@@ -713,7 +714,7 @@ if win32; then
- elif darwin; then
-   SHARED_EXT=".${RHASH_VERSION_MAJOR}.dylib"
-   SOLINK_EXT=".dylib"
--elif linux; then
-+elif linux || bsd; then
-   # use the full library version for the library file extension
-   SHARED_EXT=".so.${RHASH_VERSION}"
- fi
-diff --git a/librhash/Makefile b/librhash/Makefile
-index d48e06e..e8ee862 100644
---- a/librhash/Makefile
-+++ b/librhash/Makefile
-@@ -27,9 +27,9 @@ install-lib-static: $(LIBRHASH_STATIC)
- install-lib-shared: $(LIBRHASH_SHARED) $(EXTRA_INSTALL_LIBSHARED)
- 	$(INSTALL) -d $(SO_DIR)
- 	$(INSTALL_SHARED) $(LIBRHASH_SHARED) $(SO_DIR)/
--	test "x$(LIBRHASH_SO_MAJ)" != "x$(LIBRHASH_SHARED)" && \
-+	test "x$(LIBRHASH_SO_MAJ)" != "x$(LIBRHASH_SHARED)" || ( \
- 	  rm -f $(LIBDIR)/$(LIBRHASH_SO_MAJ) && \
--	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ)
-+	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ) )
- 
- install-implib:
- 	$(INSTALL) -d $(LIBDIR)
-@@ -175,9 +175,9 @@ $(EXPORTS_FILE): $(LIB_HEADERS)
- 	  $(LIB_HEADERS) | grep -v "$(EXPORTS_SKIP)" > $@
- 
- $(LIBRHASH_SOLINK):
--	test "x$(LIBRHASH_SO_MAJ)" != "x$(LIBRHASH_SHARED)" && \
-+	test "x$(LIBRHASH_SO_MAJ)" = "x$(LIBRHASH_SHARED)" || ( \
- 	  rm -f $(LIBRHASH_SO_MAJ) && \
--	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ)
-+	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ) )
- 	rm -f $(LIBRHASH_SOLINK)
- 	ln -s $(LIBRHASH_SO_MAJ) $(LIBRHASH_SOLINK)
- 
diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index f517f6eda7c1..adb2c682ce6d 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -8,21 +8,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.4.4";
+  version = "1.4.6";
   pname = "rhash";
 
   src = fetchFromGitHub {
     owner = "rhash";
     repo = "RHash";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-3CW41ULdXoID4cOgrcG2j85tgIJ/sz5hU7A83qpuxf4=";
+    sha256 = "sha256-9/kFI38PG3AKsdDqEV/wEzSel9IlQQ/pvOyhU/N/aV0=";
   };
 
-  patches = [
-    ./dont-fail-ln.patch
-    ./do-link-so.patch
-  ];
-
   nativeBuildInputs = [ which ];
   buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [ gettext ];
 
