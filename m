From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] netbsd.compat: fix building on 11.0
Date: Tue, 13 Oct 2026 18:40:42 +0000
Message-ID: <573715.patch.ac1146f0acec@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/ac1146f0acec74c9735418674b0e4ddd856e94f8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`compat-dont-configure-twice`: rebased. The `config.cache` rule now
stages through `${.TARGET}.tmp` and passes `CPPFLAGS`/`CONFIGURE_ARGS`.
The fix is unchanged -- delete the rule, because we run `configure`
ourselves in `configurePhase` and letting `make` run it again from inside
the build discards that.

`compat-no-force-native`: rebased, with one substantive change. 9.2
accumulated `tools/compat`'s include flags in `CPPFLAGS` and only moved
them into `HOST_CPPFLAGS` at the bottom of the Makefile, beside the
`bsd.hostlib.mk` include -- so deleting that tail, as the patch already
did, left them in `CPPFLAGS` where `bsd.lib.mk` reads them. 11.0 assigns
them straight to `HOST_CPPFLAGS`, which `bsd.lib.mk` never reads, so the
`lib/libc` sources that `tools/compat` pulls in via `.PATH` stopped
finding their headers:

    lib/libc/gen/dirname.c:37:10: fatal error: namespace.h: No such file or directory

The patch now redirects those two assignments to `CPPFLAGS` explicitly.

`compat-host-locale-t`: new. NetBSD's `<nl_types.h>` typedefs `locale_t`
behind `__LOCALE_T_DECLARED`, a macro no non-NetBSD libc defines.
`tools/compat` builds against the *host* libc and `compat_defs.h` includes
`<ctype.h>`, which on glibc already declares `locale_t`, so the typedef
fires twice and `gencat` fails to compile. Claim the declaration in
`compat_defs.h`, right after `<ctype.h>` -- it is included by every host
tool via `nbtool_config.h`, so that is both sufficient and correctly
ordered. This is latent upstream because it only bites when the build host
is not NetBSD.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../compat/compat-dont-configure-twice.patch  | 37 ++++++++----
 .../pkgs/compat/compat-host-locale-t.patch    | 55 +++++++++++++++++
 .../pkgs/compat/compat-no-force-native.patch  | 60 +++++++++++++++----
 .../bsd/netbsd/pkgs/compat/package.nix        |  1 +
 4 files changed, 128 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-host-locale-t.patch

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-dont-configure-twice.patch b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-dont-configure-twice.patch
index 2758e256a616..ad331ba9fece 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-dont-configure-twice.patch
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-dont-configure-twice.patch
@@ -1,21 +1,34 @@
-commit f2d0ff85e05b49e9d11735ce4810b242c1dbf5af
-Author: John Ericson <John.Ericson@Obsidian.Systems>
-Date:   Wed Sep 1 15:38:56 2021 +0000
+From ed3e192669c67009d54b367e3f67f169787289af Mon Sep 17 00:00:00 2001
+From: John Ericson <John.Ericson@Obsidian.Systems>
+Date: Wed, 1 Sep 2021 00:00:00 -0400
+Subject: [PATCH] Make should not hit configure
 
-    Make should not hit configure
+We run `configure` ourselves in `configurePhase`, with the cross-compilation
+arguments we want. Leaving this rule in place means `make` notices the
+`config.cache` dependency and runs `configure` a second time, from within the
+build, discarding that setup.
 
-diff --git a/Makefile b/Makefile
-index b5adb8a5f2e9..1a914ef16739 100644
+Assisted-by: Claude Code (Claude Opus 5.5)
+---
+ tools/compat/Makefile | 9 ---------
+ 1 file changed, 9 deletions(-)
+
+diff --git a/tools/compat/Makefile b/tools/compat/Makefile
+index d09e8edb882b..9fac6f06d802 100644
 --- a/tools/compat/Makefile
 +++ b/tools/compat/Makefile
-@@ -76,11 +76,6 @@ _CURDIR:=	${.CURDIR}
- 
- SRCS:=		${SRCS:M*.c}
+@@ -84,15 +84,6 @@ SRCS:=		${SRCS:M*.c}
+ CONFIGURE_ARGS+=--silent
+ .endif
  
 -config.cache: include/.stamp configure nbtool_config.h.in defs.mk.in
--	rm -f ${.TARGET}
--	CC=${HOST_CC:Q} CFLAGS=${HOST_CFLAGS:Q} LDFLAGS=${HOST_LDFLAGS:Q} \
--		${HOST_SH} ${.CURDIR}/configure --cache-file=config.cache
+-	rm -f ${.TARGET}.tmp ${.TARGET}
+-	CC=${HOST_CC:Q} CFLAGS=${HOST_CFLAGS:Q} CPPFLAGS=${HOST_CPPFLAGS:Q} \
+-		LDFLAGS=${HOST_LDFLAGS:Q} \
+-		${HOST_SH} ${.CURDIR}/configure \
+-		--cache-file=${.TARGET}.tmp \
+-		${CONFIGURE_ARGS}
+-	mv -f ${.TARGET}.tmp ${.TARGET}
 -
  defs.mk: config.cache
  	@touch ${.TARGET}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-host-locale-t.patch b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-host-locale-t.patch
new file mode 100644
index 000000000000..7c1817ca4c2b
--- /dev/null
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-host-locale-t.patch
@@ -0,0 +1,55 @@
+From 074cb54aba5d6782dc1d6d1c9fd78e538ddfcd5c Mon Sep 17 00:00:00 2001
+From: John Ericson <John.Ericson@Obsidian.Systems>
+Date: Tue, 13 Oct 2026 15:12:38 -0400
+Subject: [PATCH] Don't let NetBSD's <nl_types.h> redeclare the host's locale_t
+
+`tools/compat` is compiled against the *host* libc, and `compat_defs.h` pulls in
+`<ctype.h>`, which on glibc drags in `bits/types/locale_t.h` and declares
+`locale_t` as `struct __locale_struct *`.
+
+Host tools then reach NetBSD's own headers through the shims `configure`
+generates into `tools/compat/include`, and NetBSD's `<nl_types.h>` does:
+
+    #if defined(_NETBSD_SOURCE)
+    #  ifndef __LOCALE_T_DECLARED
+    typedef struct _locale		*locale_t;
+    #  define __LOCALE_T_DECLARED
+    #  endif
+
+Nothing outside NetBSD's own headers sets `__LOCALE_T_DECLARED`, so on a glibc
+host the typedef fires a second time and the build stops:
+
+    nl_types.h:94:34: error: conflicting types for 'locale_t'; have 'struct _locale *'
+    bits/types/locale_t.h:24:20: note: previous declaration of 'locale_t' ...
+
+This is latent in NetBSD's own tree, because it only bites when the build host
+is not NetBSD. `compat_defs.h` is included by every host tool -- via
+`nbtool_config.h`, under `HAVE_NBTOOL_CONFIG_H` -- and always after `<ctype.h>`,
+so claiming the declaration here is both sufficient and correctly ordered.
+
+Assisted-by: Claude Code (Claude Opus 5.5)
+---
+ tools/compat/compat_defs.h | 10 ++++++++++
+ 1 file changed, 10 insertions(+)
+
+diff --git a/tools/compat/compat_defs.h b/tools/compat/compat_defs.h
+index ed8d0dbfae37..e5a3c6c400b9 100644
+--- a/tools/compat/compat_defs.h
++++ b/tools/compat/compat_defs.h
+@@ -108,6 +108,16 @@ typedef unsigned long ulong_t;
+ #include <limits.h>
+ #include <paths.h>
+ #include <ctype.h>
++
++/*
++ * <ctype.h> has just given us the host's locale_t. NetBSD's <nl_types.h>
++ * (and friends) will otherwise typedef their own, incompatible one, since
++ * the only thing suppressing that is a macro no non-NetBSD libc defines.
++ */
++#ifndef __LOCALE_T_DECLARED
++#define __LOCALE_T_DECLARED
++#endif
++
+ #include <stdarg.h>
+ #include <stdio.h>
+ #include <stdlib.h>
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-no-force-native.patch b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-no-force-native.patch
index 117fb7e04298..25e75b99f026 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-no-force-native.patch
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/compat-no-force-native.patch
@@ -1,17 +1,34 @@
-commit 5acf3bdea5140e90135d15d6479f29fbf624f75e
-Author: John Ericson <John.Ericson@Obsidian.Systems>
-Date:   Wed Sep 1 15:38:56 2021 +0000
+From fed09f2a0c9b26c039b69c2fcc8d34607a19803f Mon Sep 17 00:00:00 2001
+From: John Ericson <John.Ericson@Obsidian.Systems>
+Date: Wed, 1 Sep 2021 00:00:00 -0400
+Subject: [PATCH] Don't force building and installing for the build platform
 
-    Don't force building and installing for the build platform
-    
-    Also remove `compat/` subdir from install directories.
+Also remove `compat/` subdir from install directories.
 
-diff --git a/Makefile b/Makefile
-index 4bcf227f0e75..9ed1d6eea6ff 100644
+`tools/compat` is upstream built as a *host* library (`HOSTLIB`, via
+`bsd.hostinit.mk`/`bsd.hostlib.mk`), which hardcodes the build platform and
+installs under `${TOOLDIR}`. We want an ordinary cross-built library, so switch
+it to `LIB` with `bsd.own.mk`/`bsd.lib.mk` and let the normal `INCSDIR`/`DATADIR`
+install paths apply.
+
+`tools/compat`'s Makefile assigns its include flags to `HOST_CPPFLAGS`,
+which `bsd.lib.mk` never reads, so redirect those assignments to `CPPFLAGS`.
+Otherwise the `lib/libc` sources it pulls in via `.PATH` do not find their
+headers:
+
+    lib/libc/gen/dirname.c:37:10: fatal error: namespace.h: No such file or directory
+
+Assisted-by: Claude Code (Claude Opus 5.5)
+---
+ tools/compat/Makefile | 65 +++++++++++++------------------------------
+ 1 file changed, 20 insertions(+), 45 deletions(-)
+
+diff --git a/tools/compat/Makefile b/tools/compat/Makefile
+index 9fac6f06d802..3b4cee8ceb49 100644
 --- a/tools/compat/Makefile
 +++ b/tools/compat/Makefile
-@@ -1,6 +1,6 @@
- #	$NetBSD: Makefile,v 1.87 2019/05/08 02:25:50 thorpej Exp $
+@@ -1,8 +1,8 @@
+ #	$NetBSD: Makefile,v 1.94.2.1 2025/10/19 09:37:13 martin Exp $
  
 -HOSTLIB=	nbcompat
 +LIB=	nbcompat
@@ -19,7 +36,25 @@ index 4bcf227f0e75..9ed1d6eea6ff 100644
 -.include <bsd.hostinit.mk>
 +.include <bsd.own.mk>
  
-@@ -94,63 +94,37 @@ include/.stamp:
+ SRCS=		atoll.c basename.c cdbr.c cdbw.c dirname.c \
+ 		dprintf.c fgetln.c flock.c fparseln.c fpurge.c \
+@@ -33,13 +33,13 @@ BUILD_OSTYPE!=  uname -s
+ 
+ # Disable use of pre-compiled headers on Darwin.
+ .if ${BUILD_OSTYPE} == "Darwin"
+-HOST_CPPFLAGS+=	-no-cpp-precomp
++CPPFLAGS+=	-no-cpp-precomp
+ .endif
+ 
+ # -D_FILE_OFFSET_BITS=64 produces a much more amenable `struct stat', and
+ # other file ops, on many systems, without changing function names.
+ 
+-HOST_CPPFLAGS+=	-I. -I./include -I${.CURDIR} -I${.CURDIR}/sys \
++CPPFLAGS+=	-I. -I./include -I${.CURDIR} -I${.CURDIR}/sys \
+ 		-DHAVE_NBTOOL_CONFIG_H=1 -D_FILE_OFFSET_BITS=64
+ 
+ .PATH:		${.CURDIR}/../../lib/libc/cdb \
+@@ -102,62 +102,37 @@ include/.stamp:
  
  # Install rules
  
@@ -80,8 +115,7 @@ index 4bcf227f0e75..9ed1d6eea6ff 100644
 -
 -# bsd.hostlib.mk wants HOST_CPPFLAGS, not CPPFLAGS
 -
--HOST_CPPFLAGS:=	${CPPFLAGS}
--CPPFLAGS:=	# empty
+-HOST_CPPFLAGS+=	${CPPFLAGS}
 -
 -.include <bsd.hostlib.mk>
 -
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
index 747457afa821..c211ca0112b7 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
@@ -89,6 +89,7 @@ mkDerivation (
       ./compat-cxx-safe-header.patch
       ./compat-dont-configure-twice.patch
       ./compat-no-force-native.patch
+      ./compat-host-locale-t.patch
     ];
 
     preInstall = ''
