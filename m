From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: 1.3.2 -> 1.4
Date: Fri, 20 Nov 2026 23:15:52 +0000
Message-ID: <591063.patch.688f13cf5489@nixpkgs.nixlore.dev>
In-Reply-To: <591063@nixpkgs.nixlore.dev>
References: <591063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591063/commits/688f13cf5489ad9f30cb864a8e5ef532334008bb
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/madler/zlib/releases/tag/v1.4
diff: https://github.com/madler/zlib/compare/v1.3.2...v1.4
(cherry picked from commit b49a8319d10bd2edab22b420d7ecb42c6b333dca)
---
 pkgs/by-name/mi/minizip/package.nix           | 13 ---------
 .../libraries/zlib/cve-2026-85091.patch       | 27 -----------------
 pkgs/development/libraries/zlib/default.nix   | 11 ++-----
 .../libraries/zlib/export-variable.patch      | 29 -------------------
 4 files changed, 2 insertions(+), 78 deletions(-)
 delete mode 100644 pkgs/development/libraries/zlib/cve-2026-85091.patch
 delete mode 100644 pkgs/development/libraries/zlib/export-variable.patch

diff --git a/pkgs/by-name/mi/minizip/package.nix b/pkgs/by-name/mi/minizip/package.nix
index e2e1757f03d4..d3e5221c3c51 100644
--- a/pkgs/by-name/mi/minizip/package.nix
+++ b/pkgs/by-name/mi/minizip/package.nix
@@ -3,25 +3,12 @@
   stdenv,
   zlib,
   autoreconfHook,
-  fetchpatch,
 }:
 
 stdenv.mkDerivation {
   pname = "minizip";
   inherit (zlib) src version;
 
-  patches = [
-    # install missing header for qtwebengine:
-    #   https://github.com/madler/zlib/pull/1178
-    (fetchpatch {
-      name = "add-int.h.patch";
-      url = "https://github.com/madler/zlib/commit/cb14dc9ade3759352417a300e6c2ed73268f1d97.patch";
-      hash = "sha256-eX06nYLRPqpkbBAOso1ynGDYs9dcRAI14cG89qXuUzo=";
-    })
-  ];
-
-  patchFlags = [ "-p3" ];
-
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ zlib ];
 
diff --git a/pkgs/development/libraries/zlib/cve-2026-85091.patch b/pkgs/development/libraries/zlib/cve-2026-85091.patch
deleted file mode 100644
index 49f6b63108c2..000000000000
--- a/pkgs/development/libraries/zlib/cve-2026-85091.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From df84af25dc1942490e1d1c899a07619152a46148 Mon Sep 17 00:00:00 2001
-From: Mark Adler <git@madler.net>
-Date: Wed, 16 Sep 2026 16:26:14 -0700
-Subject: [PATCH] Fix buffer overflow bug in non-blocking gzwrite.
-
-This addresses CVE-2026-85091.
----
- gzwrite.c | 5 ++++-
- 1 file changed, 4 insertions(+), 1 deletion(-)
-
-diff --git a/gzwrite.c b/gzwrite.c
-index b217b85ce..512329244 100644
---- a/gzwrite.c
-+++ b/gzwrite.c
-@@ -242,8 +242,11 @@ local z_size_t gz_write(gz_statep state, voidpc buf, z_size_t len) {
-             n -= state->strm.avail_in;
-             state->x.pos += n;
-             len -= n;
--            if (ret == -1)
-+            if (ret == -1) {
-+                state->strm.avail_in = 0;
-+                state->strm.next_in = state->in;
-                 return state->again ? put - len : 0;
-+            }
-         } while (len);
-     }
- 
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 6a31f4dbae59..9911a7689c1a 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -30,7 +30,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zlib";
-  version = "1.3.2";
+  version = "1.4";
 
   src =
     let
@@ -43,16 +43,9 @@ stdenv.mkDerivation (finalAttrs: {
         # Stable archive path, but captcha can be encountered, causing hash mismatch.
         "https://www.zlib.net/fossils/zlib-${version}.tar.gz"
       ];
-      hash = "sha256-uzKaCizQJ00FUZ1hxmfAYuBpkNcuEl7i36jeZPARnRY=";
+      hash = "sha256-At0Vl4NnenScBK290CtVuKK8x+BU9Rt2tUkZmpFq1YQ=";
     };
 
-  # https://github.com/madler/zlib/pull/1171
-  patches = [
-    ./export-variable.patch
-    # CVE-2026-85091: buffer overflow in non-blocking gzwrite
-    ./cve-2026-85091.patch
-  ];
-
   postPatch = ''
     substituteInPlace configure \
       --replace-fail '/usr/bin/libtool' '${stdenv.cc.targetPrefix}ar' \
diff --git a/pkgs/development/libraries/zlib/export-variable.patch b/pkgs/development/libraries/zlib/export-variable.patch
deleted file mode 100644
index a33af41e0405..000000000000
--- a/pkgs/development/libraries/zlib/export-variable.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 3625bc4c8e2015bbd0d902c75d9ef8bb5a8a3c17 Mon Sep 17 00:00:00 2001
-From: Robert Wolke <rwolke@users.noreply.github.com>
-Date: Wed, 18 Feb 2026 14:33:27 +0100
-Subject: [PATCH] fix: Add missing replacment of VGFMAFLAG
-
----
- configure | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/configure b/configure
-index bc723443e..4e6c8d85b 100755
---- a/configure
-+++ b/configure
-@@ -1024,6 +1024,7 @@ sed < ${SRCDIR}Makefile.in "
- /^LDFLAGS *=/s#=.*#=$LDFLAGS#
- /^LDSHARED *=/s#=.*#=$LDSHARED#
- /^CPP *=/s#=.*#=$CPP#
-+/^VGFMAFLAG *=/s#=.*#=$VGFMAFLAG#
- /^STATICLIB *=/s#=.*#=$STATICLIB#
- /^SHAREDLIB *=/s#=.*#=$SHAREDLIB#
- /^SHAREDLIBV *=/s#=.*#=$SHAREDLIBV#
-@@ -1054,6 +1055,7 @@ sed < ${SRCDIR}zlib.pc.in "
- /^CC *=/s#=.*#=$CC#
- /^CFLAGS *=/s#=.*#=$CFLAGS#
- /^CPP *=/s#=.*#=$CPP#
-+/^VGFMAFLAG *=/s#=.*#=$VGFMAFLAG#
- /^LDSHARED *=/s#=.*#=$LDSHARED#
- /^STATICLIB *=/s#=.*#=$STATICLIB#
- /^SHAREDLIB *=/s#=.*#=$SHAREDLIB#
