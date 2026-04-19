From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libiconvReal: make default on Darwin
Date: Sun, 19 Apr 2026 12:38:38 +0000
Message-ID: <511070.c4275916084@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070#issuecomment-4275916084
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be a (trivial) diff between the patch source and the vendored patch:
```diff
❯ diff -u <(curl --silent -L https://github.com/macports/macports-ports/raw/ce1083dbec406fcea0f2678308ae85639798aa6e/textproc/libiconv/files/patch-utf8mac.diff) pkgs/development/libraries/libiconv/patch-utf8mac.diff
--- /proc/self/fd/16	2026-04-19 14:37:00.591667869 +0200
+++ pkgs/development/libraries/libiconv/patch-utf8mac.diff	2026-04-19 14:35:32.703599797 +0200
@@ -1,5 +1,5 @@
---- lib/converters.h.orig	2016-10-13 19:31:28.000000000 -0500
-+++ lib/converters.h	2017-02-03 19:27:47.000000000 -0600
+--- a/lib/converters.h.orig	2016-10-13 19:31:28.000000000 -0500
++++ b/lib/converters.h	2017-02-03 19:27:47.000000000 -0600
 @@ -122,6 +122,7 @@
  /* General multi-byte encodings */
  #include "utf8.h"
@@ -8,8 +8,8 @@
  #include "ucs2be.h"
  #include "ucs2le.h"
  #include "ucs4.h"
---- lib/encodings.def.orig	2014-01-02 16:23:02.000000000 -0600
-+++ lib/encodings.def	2017-02-03 19:27:47.000000000 -0600
+--- a/lib/encodings.def.orig	2014-01-02 16:23:02.000000000 -0600
++++ b/lib/encodings.def	2017-02-03 19:27:47.000000000 -0600
 @@ -68,6 +68,12 @@
              utf8)
  #endif
@@ -23,8 +23,8 @@
  DEFENCODING(( "UCS-2",                  /* glibc */
                "ISO-10646-UCS-2",        /* IANA */
                "csUnicode",              /* IANA */
---- /dev/null	2024-03-13 21:28:55.000000000 -0500
-+++ lib/utf8mac.h	2024-03-13 21:32:26.000000000 -0500
+--- a//dev/null	2024-03-13 21:28:55.000000000 -0500
++++ b/lib/utf8mac.h	2024-03-13 21:32:26.000000000 -0500
 @@ -0,0 +1,1608 @@
 +/*
 + * Copyright (C) 2003, 2013 Apple Computer, Inc. All rights reserved.
```
Even though it doesn't change the patch in any meaningful way, I think it's best that the source and the vendored version match completely.
