From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: use in-process zlib reader for faster decompression
Date: Tue, 08 Dec 2026 17:41:10 +0000
Message-ID: <599501.patch.6fcf337f0f70@nixpkgs.nixlore.dev>
In-Reply-To: <599501@nixpkgs.nixlore.dev>
References: <599501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599501/commits/6fcf337f0f70d0a3ae673e18526512b29b503897
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without in-process zlib decompression, man-db spawns as many gzip
instances as needed which takes a significan amount of time especially
when there are a lot of pages. (e.g. the linux manual)
This PR enables the in-process reader which shortened the time to
process from around a 1000s down to around 30s.

There was also a small bug related to newlines in upstream. The patch
includes the fix I have posted as a MR in upstream.
---
 pkgs/by-name/ma/man-db/package.nix            |   5 +
 .../preserve-unterminated-final-lines.patch   | 124 ++++++++++++++++++
 2 files changed, 129 insertions(+)
 create mode 100644 pkgs/by-name/ma/man-db/preserve-unterminated-final-lines.patch

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index f29030ca7a7f..857dacb354b0 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -21,6 +21,7 @@
   pkg-config,
   stdenv,
   util-linuxMinimal,
+  zlib,
   zstd,
 }:
 
@@ -62,12 +63,16 @@ stdenv.mkDerivation (finalAttrs: {
     gdbm
     groff # (Yes, 'groff' is both native and build input)
     libiconv'
+    zlib
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libseccomp) [ libseccomp ];
   nativeCheckInputs = [ libiconv' ]; # for 'iconv' binary; make very sure it matches buildinput libiconv
 
   patches = [
     ./systemwide-man-db-conf.patch
+    # Preserve unterminated final lines in the zlib reader (man-db!25).
+    # https://gitlab.com/man-db/man-db/-/merge_requests/25
+    ./preserve-unterminated-final-lines.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/ma/man-db/preserve-unterminated-final-lines.patch b/pkgs/by-name/ma/man-db/preserve-unterminated-final-lines.patch
new file mode 100644
index 000000000000..0a846c57e3c6
--- /dev/null
+++ b/pkgs/by-name/ma/man-db/preserve-unterminated-final-lines.patch
@@ -0,0 +1,124 @@
+From 81b381d0aff8fb3e033e4200ea52ac856d513351 Mon Sep 17 00:00:00 2001
+From: Shogo Takata <peshogo@gmail.com>
+Date: Wed, 9 Dec 2026 01:21:33 +0900
+Subject: [PATCH] Preserve unterminated final lines in the in-process reader
+
+When parsing the man page lines using the in-process reader, it was
+incorrectly ignoring the last line if it did not end with a newline.
+This makes it return the last line even without a newline.
+Also adds a small regression test.
+---
+ src/decompress.c         | 40 +++++++++++++++++++++-------------------
+ src/tests/Makefile.am    |  1 +
+ src/tests/man-no-newline | 13 +++++++++++++
+ 3 files changed, 35 insertions(+), 19 deletions(-)
+ create mode 100755 src/tests/man-no-newline
+
+diff --git a/src/decompress.c b/src/decompress.c
+index 8fd195d2..48e6877d 100644
+--- a/src/decompress.c
++++ b/src/decompress.c
+@@ -357,7 +357,8 @@ const char *decompress_readline (decompress *d)
+ 	if (d->tag == DECOMPRESS_PIPELINE)
+ 		return pipeline_readline (d->u.p);
+ 	else {
+-		const char *cur, *end;
++		const char *cur, *newline;
++		size_t remaining, line_len;
+ 		assert (d->tag == DECOMPRESS_INPROCESS);
+ 		/* This isn't on the hot path (only called for a few lines
+ 		 * at the start of the file), so we can afford to
+@@ -367,16 +368,16 @@ const char *decompress_readline (decompress *d)
+ 			free (d->u.inprocess.line_cache);
+ 			d->u.inprocess.line_cache = NULL;
+ 		}
+-		cur = d->u.inprocess.buf + d->u.inprocess.offset;
+-		end = memchr (cur, '\n',
+-		              d->u.inprocess.len - d->u.inprocess.offset);
+-		if (end) {
+-			d->u.inprocess.line_cache =
+-			        xstrndup (cur, end - cur + 1);
+-			d->u.inprocess.offset += end - cur + 1;
+-			return d->u.inprocess.line_cache;
+-		} else
++		remaining = d->u.inprocess.len - d->u.inprocess.offset;
++		if (remaining == 0)
+ 			return NULL;
++
++		cur = d->u.inprocess.buf + d->u.inprocess.offset;
++		newline = memchr (cur, '\n', remaining);
++		line_len = newline ? (size_t) (newline - cur) + 1 : remaining;
++		d->u.inprocess.line_cache = xstrndup (cur, line_len);
++		d->u.inprocess.offset += line_len;
++		return d->u.inprocess.line_cache;
+ 	}
+ }
+ 
+@@ -385,7 +386,8 @@ const char *decompress_peekline (decompress *d)
+ 	if (d->tag == DECOMPRESS_PIPELINE)
+ 		return pipeline_peekline (d->u.p);
+ 	else {
+-		const char *cur, *end;
++		const char *cur, *newline;
++		size_t remaining, line_len;
+ 		assert (d->tag == DECOMPRESS_INPROCESS);
+ 		/* This isn't on the hot path (only called for a few lines
+ 		 * at the start of the file), so we can afford to
+@@ -395,15 +397,15 @@ const char *decompress_peekline (decompress *d)
+ 			free (d->u.inprocess.line_cache);
+ 			d->u.inprocess.line_cache = NULL;
+ 		}
+-		cur = d->u.inprocess.buf + d->u.inprocess.offset;
+-		end = memchr (cur, '\n',
+-		              d->u.inprocess.len - d->u.inprocess.offset);
+-		if (end) {
+-			d->u.inprocess.line_cache =
+-			        xstrndup (cur, end - cur + 1);
+-			return d->u.inprocess.line_cache;
+-		} else
++		remaining = d->u.inprocess.len - d->u.inprocess.offset;
++		if (remaining == 0)
+ 			return NULL;
++
++		cur = d->u.inprocess.buf + d->u.inprocess.offset;
++		newline = memchr (cur, '\n', remaining);
++		line_len = newline ? (size_t) (newline - cur) + 1 : remaining;
++		d->u.inprocess.line_cache = xstrndup (cur, line_len);
++		return d->u.inprocess.line_cache;
+ 	}
+ }
+ 
+diff --git a/src/tests/Makefile.am b/src/tests/Makefile.am
+index 1459d18c..ffe62212 100644
+--- a/src/tests/Makefile.am
++++ b/src/tests/Makefile.am
+@@ -38,6 +38,7 @@ ALL_TESTS = \
+ 	man-language-specific-requests \
+ 	man-mandatory-manpath \
+ 	man-missing-locales \
++	man-no-newline \
+ 	man-override-dir \
+ 	man-recode-in-place \
+ 	man-recode-suffix \
+diff --git a/src/tests/man-no-newline b/src/tests/man-no-newline
+new file mode 100755
+index 00000000..779b7b11
+--- /dev/null
++++ b/src/tests/man-no-newline
+@@ -0,0 +1,13 @@
++#! /bin/sh
++
++: "${srcdir=.}"
++# shellcheck source-path=SCRIPTDIR
++. "$srcdir/testlib.sh"
++
++init
++mkdir -p "$tmpdir/man/man1"
++printf '%s' 'needle' | gzip -c >"$tmpdir/man/man1/test.1.gz"
++
++run ${MAN:-man} -M "$abstmpdir/man" -K -w needle >/dev/null
++report 'full-text search finds an unterminated final line' "$?"
++finish
+-- 
+GitLab
+
