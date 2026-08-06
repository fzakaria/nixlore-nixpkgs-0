From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse-ext2: drop
Date: Thu, 06 Aug 2026 01:58:39 +0000
Message-ID: <549722.patch.464cb63aac5e@nixpkgs.nixlore.dev>
In-Reply-To: <549722@nixpkgs.nixlore.dev>
References: <549722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549722/commits/464cb63aac5ee4220107a8a56f0c7534b9a72b54
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fu/fuse-ext2/darwin-no-installer.patch    | 31 ------------
 pkgs/by-name/fu/fuse-ext2/package.nix         | 47 -------------------
 .../fu/fuse-ext2/remove-impure-paths.patch    | 35 --------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 113 deletions(-)
 delete mode 100644 pkgs/by-name/fu/fuse-ext2/darwin-no-installer.patch
 delete mode 100644 pkgs/by-name/fu/fuse-ext2/package.nix
 delete mode 100644 pkgs/by-name/fu/fuse-ext2/remove-impure-paths.patch

diff --git a/pkgs/by-name/fu/fuse-ext2/darwin-no-installer.patch b/pkgs/by-name/fu/fuse-ext2/darwin-no-installer.patch
deleted file mode 100644
index 6886bc4fd172..000000000000
--- a/pkgs/by-name/fu/fuse-ext2/darwin-no-installer.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/fuse-ext2/Makefile.am b/fuse-ext2/Makefile.am
-index 9d3a065..c73f337 100644
---- a/fuse-ext2/Makefile.am
-+++ b/fuse-ext2/Makefile.am
-@@ -113,7 +113,7 @@ fuse_ext2_CFLAGS = \
- 	-DHAVE_CONFIG_H \
- 	-I/usr/local/include
- 
--if DARWIN
-+if FALSE
- bin_PROGRAMS += \
- 	fuse-ext2.wait \
- 	fuse-ext2.install \
-@@ -151,9 +151,6 @@ endif
- if DARWIN
- install-exec-local:
- 	$(INSTALL) -d "$(DESTDIR)/$(sbindir)"
--	$(LN_S) -f "/Library/Filesystems/fuse-ext2.fs/Contents/Resources/mount_fuse-ext2" "$(DESTDIR)/$(sbindir)/mount_fuse-ext2"
--	$(LN_S) -f "/usr/local/opt/e2fsprogs/sbin/e2label" "$(DESTDIR)/$(sbindir)/e2label"
--	$(LN_S) -f "/usr/local/opt/e2fsprogs/sbin/mke2fs" "$(DESTDIR)/$(sbindir)/mke2fs"
- endif
- if LINUX
- install-data-hook:
-diff --git a/tools/Makefile.am b/tools/Makefile.am
-index 52f81e1..78c418f 100644
---- a/tools/Makefile.am
-+++ b/tools/Makefile.am
-@@ -1,2 +1,2 @@
- 
--SUBDIRS = macosx
-+SUBDIRS =
diff --git a/pkgs/by-name/fu/fuse-ext2/package.nix b/pkgs/by-name/fu/fuse-ext2/package.nix
deleted file mode 100644
index 405b50286ac3..000000000000
--- a/pkgs/by-name/fu/fuse-ext2/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  e2fsprogs,
-  fuse,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fuse-ext2";
-  version = "0.0.11";
-
-  src = fetchFromGitHub {
-    owner = "alperakcan";
-    repo = "fuse-ext2";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-VQMftlnd6q1PdwhSIQwjffjnkhupY8MUc8E+p1tgvUM=";
-  };
-
-  patches = [
-    # Remove references to paths outside the nix store
-    ./remove-impure-paths.patch
-    # Don't build macOS desktop installer
-    ./darwin-no-installer.patch
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    e2fsprogs
-    fuse
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
-
-  meta = {
-    description = "FUSE module to mount ext2, ext3 and ext4 with read write support";
-    homepage = "https://github.com/alperakcan/fuse-ext2";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ emilytrau ];
-    platforms = lib.platforms.unix;
-    mainProgram = "fuse-ext2";
-  };
-})
diff --git a/pkgs/by-name/fu/fuse-ext2/remove-impure-paths.patch b/pkgs/by-name/fu/fuse-ext2/remove-impure-paths.patch
deleted file mode 100644
index 02a8b1e5a826..000000000000
--- a/pkgs/by-name/fu/fuse-ext2/remove-impure-paths.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/fuse-ext2/Makefile.am b/fuse-ext2/Makefile.am
-index 9d3a065..0bb4341 100644
---- a/fuse-ext2/Makefile.am
-+++ b/fuse-ext2/Makefile.am
-@@ -17,8 +17,7 @@ fuse_ext2_probe_SOURCES = \
- 
- fuse_ext2_probe_CFLAGS = \
- 	-Wall \
--	-DHAVE_CONFIG_H \
--	-I/usr/local/include
-+	-DHAVE_CONFIG_H
- 
- fuse_ext2_SOURCES =	\
- 	fuse-ext2.h \
-@@ -98,9 +97,7 @@ umfuseext2_la_CFLAGS = \
- 	-Wall \
- 	-DHAVE_CONFIG_H \
- 	-D_GNU_SOURCE \
--	$(DEVELFLAGS) \
--	-I$(includedir)/umview \
--	-I/usr/local/include
-+	$(DEVELFLAGS)
- 
- umfuseext2_la_LDFLAGS = \
- 	-module \
-@@ -110,8 +107,7 @@ umfuseext2_la_LDFLAGS = \
- 
- fuse_ext2_CFLAGS = \
- 	-Wall \
--	-DHAVE_CONFIG_H \
--	-I/usr/local/include
-+	-DHAVE_CONFIG_H
- 
- if DARWIN
- bin_PROGRAMS += \
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 336a2e642fab..1fdf735866d3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -884,6 +884,7 @@ mapAliases {
   frozen-bubble = throw "'frozen-bubble' has been removed because it is broken and unmaintained"; # Added 2026-05-17
   frugal = throw "'frugal' was removed because upstream has been pulled"; # Added 2025-12-20
   fuse-7z-ng = throw "'fuse-7z-ng' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-05-05
+  fuse-ext2 = throw "'fuse-ext2' was removed as it is unmaintained, and depends on fuse2"; # Added 2026-08-05
   fusee-launcher = throw "'fusee-launcher' was removed as upstream removed the original source repository fearing legal repercussions"; # Added 2025-07-05
   fuseiso = throw "'fuseiso' has been removed as it is unmaintained upstream, and depends on fuse2"; # Added 2026-05-05
   fusionInventory = warnAlias "'fusionInventory' has been renamed to 'fusioninventory-agent'" fusioninventory-agent; # Added 2026-02-08
