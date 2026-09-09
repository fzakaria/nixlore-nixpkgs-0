From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: fix here-document hang on Darwin
Date: Wed, 09 Sep 2026 10:34:28 +0000
Message-ID: <561560.patch.bfd7683b02f9@nixpkgs.nixlore.dev>
In-Reply-To: <561560@nixpkgs.nixlore.dev>
References: <561560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561560/commits/bfd7683b02f92c8156cac9795ec8f7b0849b1cbc
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS caps the capacity of newly created pipes at 512 bytes once system-wide
pipe buffer usage reaches the `maxpipekva` limit of 16 MiB, so the capacity
probed at build time does not hold at run time. Bash writes a here-document
into the pipe before forking the reader, so a document between 513 bytes and
that probed capacity blocks forever.

Backport of upstream devel commit 03e7298d, which sets the write end to
O_NONBLOCK and falls back to a temporary file when the write is short.
---
 pkgs/shells/bash/5.nix                        | 32 +++++--
 .../darwin-heredoc-pipesize-dynamic.patch     | 95 +++++++++++++++++++
 2 files changed, 119 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/shells/bash/darwin-heredoc-pipesize-dynamic.patch

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..efbdbb8df94e 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -91,14 +91,30 @@ lib.warnIf (withDocs != null)
 
     patchFlags = [ "-p0" ];
 
-    patches = upstreamPatches ++ [
-      # Enable PGRP_PIPE independently of the kernel of the build machine.
-      # This doesn't seem to be upstreamed despite such a mention of in https://github.com/NixOS/nixpkgs/pull/77196,
-      # which originally introduced the patch
-      # Some related discussion can be found in
-      # https://lists.gnu.org/archive/html/bug-bash/2015-05/msg00071.html
-      ./pgrp-pipe-5.patch
-    ];
+    patches =
+      upstreamPatches
+      ++ [
+        # Enable PGRP_PIPE independently of the kernel of the build machine.
+        # This doesn't seem to be upstreamed despite such a mention of in https://github.com/NixOS/nixpkgs/pull/77196,
+        # which originally introduced the patch
+        # Some related discussion can be found in
+        # https://lists.gnu.org/archive/html/bug-bash/2015-05/msg00071.html
+        ./pgrp-pipe-5.patch
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        # Backport of upstream devel commit 03e7298d1eb7f7163cda94ee23dcfa983152a540:
+        # macOS can throttle the capacity of new pipes to 512 bytes, which makes
+        # pipe-backed here-documents block. Remove once the fix ships in an
+        # official bash 5.3 patch.
+        # https://lists.gnu.org/archive/html/bug-bash/2026-06/msg00126.html
+        ./darwin-heredoc-pipesize-dynamic.patch
+      ];
+
+    # The patch touches configure.ac as well, so refresh the generated configure
+    # to keep make from trying to regenerate it with autoconf.
+    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      touch configure
+    '';
 
     configureFlags = [
       # At least on Linux bash memory allocator has pathological performance
diff --git a/pkgs/shells/bash/darwin-heredoc-pipesize-dynamic.patch b/pkgs/shells/bash/darwin-heredoc-pipesize-dynamic.patch
new file mode 100644
index 000000000000..babcbfad8121
--- /dev/null
+++ b/pkgs/shells/bash/darwin-heredoc-pipesize-dynamic.patch
@@ -0,0 +1,95 @@
+--- configure
++++ configure
+@@ -23260,7 +23260,7 @@ hpux*)		LOCAL_CFLAGS="-DHPUX -DTGETENT_BROKEN -DTGETFLAG_BROKEN" ;;
+ dgux*)		LOCAL_CFLAGS=-D_DGUX_SOURCE; LOCAL_LIBS=-ldgc ;;
+ isc*)		LOCAL_CFLAGS=-Disc386 ;;
+ rhapsody*)	LOCAL_CFLAGS=-DRHAPSODY ;;
+-darwin*)	LOCAL_CFLAGS=-DMACOSX ;;
++darwin*)	LOCAL_CFLAGS="-DMACOSX -DPIPESIZE_DYNAMIC" ;;
+ sco3.2v5*)	LOCAL_CFLAGS="-b elf -DWAITPID_BROKEN -DPATH_MAX=1024" ;;
+ sco3.2v4*)	LOCAL_CFLAGS="-DMUST_UNBLOCK_CHLD -DPATH_MAX=1024" ;;
+ sco3.2*)	LOCAL_CFLAGS=-DMUST_UNBLOCK_CHLD ;;
+--- configure.ac
++++ configure.ac
+@@ -1211,7 +1211,7 @@ hpux*)		LOCAL_CFLAGS="-DHPUX -DTGETENT_BROKEN -DTGETFLAG_BROKEN" ;;
+ dgux*)		LOCAL_CFLAGS=-D_DGUX_SOURCE; LOCAL_LIBS=-ldgc ;;
+ isc*)		LOCAL_CFLAGS=-Disc386 ;;
+ rhapsody*)	LOCAL_CFLAGS=-DRHAPSODY ;;
+-darwin*)	LOCAL_CFLAGS=-DMACOSX ;;
++darwin*)	LOCAL_CFLAGS="-DMACOSX -DPIPESIZE_DYNAMIC" ;;
+ sco3.2v5*)	LOCAL_CFLAGS="-b elf -DWAITPID_BROKEN -DPATH_MAX=1024" ;;
+ sco3.2v4*)	LOCAL_CFLAGS="-DMUST_UNBLOCK_CHLD -DPATH_MAX=1024" ;;
+ sco3.2*)	LOCAL_CFLAGS=-DMUST_UNBLOCK_CHLD ;;
+--- general.c
++++ general.c
+@@ -615,6 +615,27 @@ sh_unset_nodelay_mode (int fd)
+   return 0;
+ }
+ 
++int
++sh_setnodelay (int fd)
++{
++  int flags;
++
++  if ((flags = fcntl (fd, F_GETFL, 0)) < 0)
++    return -1;
++
++  /* This is defined to O_NDELAY in filecntl.h if O_NONBLOCK is not present
++     and O_NDELAY is defined. */
++#ifdef O_NONBLOCK
++  flags |= O_NONBLOCK;
++#endif
++
++#ifdef O_NDELAY
++  flags |= O_NDELAY;
++#endif
++
++  return (fcntl (fd, F_SETFL, flags));
++}
++
+ /* Just a wrapper for the define in include/filecntl.h */
+ int
+ sh_setclexec (int fd)
+--- general.h
++++ general.h
+@@ -320,6 +320,7 @@ extern int line_isblank (const char *);
+ extern int assignment (const char *, int);
+ 
+ extern int sh_unset_nodelay_mode (int);
++extern int sh_setnodelay (int);
+ extern int sh_setclexec (int);
+ extern int sh_validfd (int);
+ extern int fd_ispipe (int);
+--- redir.c
++++ redir.c
+@@ -478,7 +478,30 @@ here_document_to_fd (WORD_DESC *redirectee, enum r_instruction ri)
+ 	}
+ #endif
+ 
++#if defined (PIPESIZE_DYNAMIC)
++      /* If we can't count on the pipe size determined at compile time to be
++	 constant across systems, define PIPESIZE_DYNAMIC in configure.ac.
++	 We set the pipe's write end to be non-blocking, try to write, and
++	 fall back to a temp file on error. */
++      if (sh_setnodelay (herepipe[1]) < 0)
++	{
++	  close (herepipe[0]);
++	  close (herepipe[1]);
++	  goto use_tempfile;
++	}
++#endif
++      
+       r = heredoc_write (herepipe[1], document, document_len);
++
++#if defined (PIPESIZE_DYNAMIC)
++      if (r == ENOSPC || r == EAGAIN)
++	{
++	  close (herepipe[0]);
++	  close (herepipe[1]);
++	  goto use_tempfile;
++	}
++#endif
++	  
+       if (document != redirectee->word)
+ 	free (document);
+       close (herepipe[1]);
