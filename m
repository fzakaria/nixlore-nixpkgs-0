From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] libsystre: add POSIX regex wrapper for MinGW
Date: Sat, 03 Jan 2026 16:07:36 +0000
Message-ID: <476638.patch.5613ef97dd1f@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/5613ef97dd1f851568d40840c25675d35a60f9fe
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSYS2 provides mingw-w64-libsystre to supply a POSIX regex.h API on MinGW via TRE.

Add libsystre as a small Meson-built library that installs regex.h and pkg-config files, and propagate tre.dev since regex.h includes <tre/tre.h>.

Reference: MSYS2 mingw-w64-libsystre packaging.
---
 pkgs/by-name/li/libsystre/package.nix         | 47 +++++++++++++++++++
 pkgs/by-name/li/libsystre/src/COPYING         | 30 ++++++++++++
 pkgs/by-name/li/libsystre/src/README          |  6 +++
 pkgs/by-name/li/libsystre/src/meson.build     | 33 +++++++++++++
 .../li/libsystre/src/meson_post_install.py    | 45 ++++++++++++++++++
 pkgs/by-name/li/libsystre/src/regex.h         | 31 ++++++++++++
 pkgs/by-name/li/libsystre/src/systre.c        | 36 ++++++++++++++
 7 files changed, 228 insertions(+)
 create mode 100644 pkgs/by-name/li/libsystre/package.nix
 create mode 100644 pkgs/by-name/li/libsystre/src/COPYING
 create mode 100644 pkgs/by-name/li/libsystre/src/README
 create mode 100644 pkgs/by-name/li/libsystre/src/meson.build
 create mode 100644 pkgs/by-name/li/libsystre/src/meson_post_install.py
 create mode 100644 pkgs/by-name/li/libsystre/src/regex.h
 create mode 100644 pkgs/by-name/li/libsystre/src/systre.c

diff --git a/pkgs/by-name/li/libsystre/package.nix b/pkgs/by-name/li/libsystre/package.nix
new file mode 100644
index 000000000000..cb15d89f08a8
--- /dev/null
+++ b/pkgs/by-name/li/libsystre/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  tre,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libsystre";
+  version = "1.0.2";
+
+  # MSYS2 carries libsystre as a small, standalone wrapper source bundle.
+  # Reference: fix-nixpkgs/MINGW-packages/mingw-w64-libsystre
+  src = ./src;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    tre
+  ];
+
+  # libsystre's installed regex.h includes <tre/tre.h>, so consumers need tre headers.
+  propagatedBuildInputs = [
+    tre.dev
+  ];
+
+  postPatch = ''
+    patchShebangs meson_post_install.py
+  '';
+
+  meta = {
+    description = "Wrapper around TRE that provides a POSIX regex API (libgnurx/libregex replacement)";
+    homepage = "https://github.com/msys2/MINGW-packages/tree/master/mingw-w64-libsystre";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.windows;
+  };
+})
+
+
diff --git a/pkgs/by-name/li/libsystre/src/COPYING b/pkgs/by-name/li/libsystre/src/COPYING
new file mode 100644
index 000000000000..7cf944733e2d
--- /dev/null
+++ b/pkgs/by-name/li/libsystre/src/COPYING
@@ -0,0 +1,30 @@
+This is the license, copyright notice, and disclaimer for libsystre, a wrapper
+around the TRE Regular Expression library.
+
+Copyright (c) 2015 LRN <lrn1986@gmail.com>
+All rights reserved.
+
+Redistribution and use in source and binary forms, with or without
+modification, are permitted provided that the following conditions
+are met:
+
+  1. Redistributions of source code must retain the above copyright
+     notice, this list of conditions and the following disclaimer.
+
+  2. Redistributions in binary form must reproduce the above copyright
+     notice, this list of conditions and the following disclaimer in the
+     documentation and/or other materials provided with the distribution.
+
+THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDER AND CONTRIBUTORS
+``AS IS'' AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
+LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
+A PARTICULAR PURPOSE ARE DISCLAIMED.  IN NO EVENT SHALL THE COPYRIGHT
+HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
+SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
+LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
+DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
+THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
+(INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
+OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+
+
diff --git a/pkgs/by-name/li/libsystre/src/README b/pkgs/by-name/li/libsystre/src/README
new file mode 100644
index 000000000000..9ee9f2fe92e5
--- /dev/null
+++ b/pkgs/by-name/li/libsystre/src/README
@@ -0,0 +1,6 @@
+This is a wrapper around TRE that provides POSIX API.
+
+Because it's a standalone library, it is a drop-in replacement for
+the outdated libgnurx or libregex, able to satisfy any configure check.
+
+
diff --git a/pkgs/by-name/li/libsystre/src/meson.build b/pkgs/by-name/li/libsystre/src/meson.build
new file mode 100644
index 000000000000..d11b2075d1ba
--- /dev/null
+++ b/pkgs/by-name/li/libsystre/src/meson.build
@@ -0,0 +1,33 @@
+project(
+    'systre',
+    'c',
+    version: '1.0.2',
+    license: 'BSD-2-Clause',
+    meson_version: '>=0.50.0',
+    default_options: ['warning_level=1', 'default_library=both'],
+)
+
+tre_dep = dependency('tre')
+
+libsystre = library(
+    'systre',
+    'systre.c',
+    soversion: 0,
+    install: true,
+    dependencies: tre_dep,
+)
+
+install_headers('regex.h')
+
+pkg = import('pkgconfig')
+pkg.generate(
+    libsystre,
+    name: 'regex',
+    libraries: tre_dep,
+    description: 'Regular Expressions library',
+    filebase: 'regex',
+)
+
+meson.add_install_script('meson_post_install.py')
+
+
diff --git a/pkgs/by-name/li/libsystre/src/meson_post_install.py b/pkgs/by-name/li/libsystre/src/meson_post_install.py
new file mode 100644
index 000000000000..2814ad7779c2
--- /dev/null
+++ b/pkgs/by-name/li/libsystre/src/meson_post_install.py
@@ -0,0 +1,45 @@
+#!/usr/bin/env python3
+
+import os
+import sys
+import shutil
+
+def main():
+    prefix = os.environ.get('MESON_INSTALL_DESTDIR_PREFIX')
+    assert prefix, 'MESON_INSTALL_DESTDIR_PREFIX not set'
+
+    libdir = os.path.join(prefix, 'lib')
+    pkgconfigdir = os.path.join(libdir, 'pkgconfig')
+
+    if os.path.exists(os.path.join(libdir, "libsystre.dll.a")):
+        shutil.copy2(
+            os.path.join(libdir, "libsystre.dll.a"),
+            os.path.join(libdir, "libgnurx.dll.a")
+        )
+        shutil.copy2(
+            os.path.join(libdir, "libsystre.dll.a"),
+            os.path.join(libdir, "libregex.dll.a")
+        )
+
+    if os.path.exists(os.path.join(libdir, "libsystre.a")):
+        shutil.copy2(
+            os.path.join(libdir, "libsystre.a"),
+            os.path.join(libdir, "libgnurx.a")
+        )
+        shutil.copy2(
+            os.path.join(libdir, "libsystre.a"),
+            os.path.join(libdir, "libregex.a")
+        )
+
+    if os.path.exists(os.path.join(pkgconfigdir, "regex.pc")):
+        shutil.copy2(
+            os.path.join(pkgconfigdir, "regex.pc"),
+            os.path.join(pkgconfigdir, "gnurx.pc")
+        )
+
+    return 0
+
+if __name__ == "__main__":
+    sys.exit(main())
+
+
diff --git a/pkgs/by-name/li/libsystre/src/regex.h b/pkgs/by-name/li/libsystre/src/regex.h
new file mode 100644
index 000000000000..2483f6e8a816
--- /dev/null
+++ b/pkgs/by-name/li/libsystre/src/regex.h
@@ -0,0 +1,31 @@
+/*
+  regex.h - POSIX regular expression API definitions
+
+  This header is under public domain.
+
+*/
+
+#ifndef _REGEX_H
+#define _REGEX_H 1
+
+#include <tre/tre.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+int regcomp(regex_t *preg, const char *pattern,
+       int cflags);
+size_t regerror(int errcode, const regex_t *preg,
+       char *errbuf, size_t errbuf_size);
+int regexec(const regex_t *preg, const char *string,
+       size_t nmatch, regmatch_t pmatch[], int eflags);
+void regfree(regex_t *preg);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* regex.h */
+
+
diff --git a/pkgs/by-name/li/libsystre/src/systre.c b/pkgs/by-name/li/libsystre/src/systre.c
new file mode 100644
index 000000000000..3b6257c2e138
--- /dev/null
+++ b/pkgs/by-name/li/libsystre/src/systre.c
@@ -0,0 +1,36 @@
+/*
+  systre.c - TRE wrapper
+
+  This software is released under a BSD-style license.
+  See the file COPYING  for details and copyright.
+
+*/
+
+#include "regex.h"
+
+int
+regcomp(regex_t *preg, const char *regex, int cflags)
+{
+  return tre_regcomp(preg, regex, cflags);
+}
+
+void
+regfree(regex_t *preg)
+{
+  tre_regfree(preg);
+}
+
+size_t
+regerror(int errcode, const regex_t *preg, char *errbuf, size_t errbuf_size)
+{
+  return tre_regerror(errcode, preg, errbuf, errbuf_size);
+}
+
+int
+regexec(const regex_t *preg, const char *str,
+	size_t nmatch, regmatch_t pmatch[], int eflags)
+{
+  return tre_regexec(preg, str, nmatch, pmatch, eflags);
+}
+
+
