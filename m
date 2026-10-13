From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] netbsd.sys: drop `no-dynamic-linker.patch`, now upstream
Date: Tue, 13 Oct 2026 18:40:43 +0000
Message-ID: <573715.patch.3d5aa38b350a@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/3d5aa38b350aa5fe0ebe23db9e5c6b319a5f823c
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added

    LDFLAGS+= --no-dynamic-linker --noinhibit-exec

to `Makefile.efiboot` in revision 1.17, so the patch no longer applies:

https://cvsweb.netbsd.org/bsdweb.cgi/src/sys/arch/i386/stand/efiboot/Makefile.efiboot.diff?r1=1.16&r2=1.17

`sys-headers` shares this patch list with `sys`, and every package needs
the headers, so this breaks the whole package set, not just the kernel.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix    |  4 ----
 .../bsd/netbsd/pkgs/sys/no-dynamic-linker.patch  | 16 ----------------
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/os-specific/bsd/netbsd/pkgs/sys/no-dynamic-linker.patch

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix b/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
index c0fd72318bd9..1756c21b422b 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/sys/base.nix
@@ -24,10 +24,6 @@
   '';
 
   patches = [
-    # Fix this error when building bootia32.efi and bootx64.efi:
-    # error: PHDR segment not covered by LOAD segment
-    ./no-dynamic-linker.patch
-
     # multiple header dirs, see above
     ./sys-headers-incsdir.patch
   ];
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/sys/no-dynamic-linker.patch b/pkgs/os-specific/bsd/netbsd/pkgs/sys/no-dynamic-linker.patch
deleted file mode 100644
index b3e9f3c88a13..000000000000
--- a/pkgs/os-specific/bsd/netbsd/pkgs/sys/no-dynamic-linker.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-===================================================================
-RCS file: /ftp/cvs/cvsroot/src/sys/arch/i386/stand/efiboot/Makefile.efiboot,v
-rcsdiff: /ftp/cvs/cvsroot/src/sys/arch/i386/stand/efiboot/Makefile.efiboot,v: warning: Unknown phrases like `commitid ...;' are present.
-retrieving revision 1.16
-retrieving revision 1.17
-diff -u -p -r1.16 -r1.17
---- a/sys/arch/i386/stand/efiboot/Makefile.efiboot	2019/09/13 02:19:45	1.16
-+++ b/sys/arch/i386/stand/efiboot/Makefile.efiboot	2020/04/04 15:30:46	1.17
-@@ -41,6 +41,7 @@ BINMODE=444
- .PATH:	${.CURDIR}/../../libsa
- 
- LDSCRIPT?= ${.CURDIR}/ldscript
-+LDFLAGS+= --no-dynamic-linker --noinhibit-exec
- LDFLAGS+= -nostdlib -T${LDSCRIPT} -Bsymbolic -shared -nocombreloc
- CPPFLAGS+= -I$S -I${.CURDIR} -I${.CURDIR}/.. -I$S/lib/libsa
- CPPFLAGS+= -I${.OBJDIR}
