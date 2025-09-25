From: "Pankaj Raghav" <p.raghav@samsung.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libkdumpfile: init at v0.5.5
Date: Thu, 25 Sep 2025 19:54:31 +0000
Message-ID: <446138.patch.ab0831e426f0@nixpkgs.nixlore.dev>
In-Reply-To: <446138@nixpkgs.nixlore.dev>
References: <446138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446138/commits/ab0831e426f0f201214202be8ae146023e4f99e2
X-GitHub-Login: Panky-codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a fixup patch that is causing a build error. This has been fixed
in the latest master but the latest version (v0.5.5) does not include
this change.

The latest version of this package has moved the python bindings to a
different repo. For now, compile the package without any python
bindings[2].

Once the latest version is released, we can remove both the fixup patch
and configure flags

This package is needed for adding drgn[2] package later.

[1] <https://codeberg.org/ptesarik/pykdumpfile
[2] https://github.com/osandov/drgn
---
 pkgs/by-name/li/libkdumpfile/kdumpid.patch | 108 +++++++++++++++++++++
 pkgs/by-name/li/libkdumpfile/package.nix   |  56 +++++++++++
 2 files changed, 164 insertions(+)
 create mode 100644 pkgs/by-name/li/libkdumpfile/kdumpid.patch
 create mode 100644 pkgs/by-name/li/libkdumpfile/package.nix

diff --git a/pkgs/by-name/li/libkdumpfile/kdumpid.patch b/pkgs/by-name/li/libkdumpfile/kdumpid.patch
new file mode 100644
index 000000000000..3cfb4f66aa5d
--- /dev/null
+++ b/pkgs/by-name/li/libkdumpfile/kdumpid.patch
@@ -0,0 +1,108 @@
+commit 62fd4508dcf40b8b39f862d71d18ed83b0db2263
+Author: Sam James <sam@gentoo.org>
+Date:   Thu Dec 26 04:25:40 2024 +0000
+
+    tools: kdumpid: include config.h before <dis-asm.h>
+    
+    Before including bfd.h (or any of the headers installed by binutils),
+    one has to define PACKAGE_NAME and PACKAGE_VERSION for kind of painful
+    reasons described in binutils bug PR14243.
+    
+    This doesn't show up on some distros as they patch out the #ifdef check
+    in the headers, but it does on Gentoo where we don't, at least.
+    
+    Moreover, we want to include config.h before *any* headers anyway, so
+    that e.g. AC_SYSTEM_EXTENSIONS and various other autoconf macros work
+    correctly if used.
+    
+    Bug: https://sourceware.org/PR14243
+    Signed-off-by: Sam James <sam@gentoo.org>
+
+diff --git a/tools/kdumpid/main.c b/tools/kdumpid/main.c
+index f78d36b..53e755a 100644
+--- a/tools/kdumpid/main.c
++++ b/tools/kdumpid/main.c
+@@ -14,6 +14,8 @@
+ 
+ #define _GNU_SOURCE
+ 
++#include "config.h"
++
+ #include <stdio.h>
+ #include <errno.h>
+ #include <stdlib.h>
+diff --git a/tools/kdumpid/ppc.c b/tools/kdumpid/ppc.c
+index 1c63b18..dd97e83 100644
+--- a/tools/kdumpid/ppc.c
++++ b/tools/kdumpid/ppc.c
+@@ -12,6 +12,8 @@
+  * GNU General Public License for more details.
+  */
+ 
++#include "config.h"
++
+ #include <stdarg.h>
+ #include <string.h>
+ 
+diff --git a/tools/kdumpid/ppc64.c b/tools/kdumpid/ppc64.c
+index 11379f8..0cce802 100644
+--- a/tools/kdumpid/ppc64.c
++++ b/tools/kdumpid/ppc64.c
+@@ -12,6 +12,8 @@
+  * GNU General Public License for more details.
+  */
+ 
++#include "config.h"
++
+ #include <stdarg.h>
+ #include <string.h>
+ 
+diff --git a/tools/kdumpid/s390.c b/tools/kdumpid/s390.c
+index 0879cb9..4be5114 100644
+--- a/tools/kdumpid/s390.c
++++ b/tools/kdumpid/s390.c
+@@ -12,6 +12,8 @@
+  * GNU General Public License for more details.
+  */
+ 
++#include "config.h"
++
+ #include <stdarg.h>
+ #include <string.h>
+ 
+diff --git a/tools/kdumpid/search.c b/tools/kdumpid/search.c
+index 83d66c7..9972184 100644
+--- a/tools/kdumpid/search.c
++++ b/tools/kdumpid/search.c
+@@ -12,6 +12,8 @@
+  * GNU General Public License for more details.
+  */
+ 
++#include "config.h"
++
+ #include <stdlib.h>
+ #include <string.h>
+ 
+diff --git a/tools/kdumpid/util.c b/tools/kdumpid/util.c
+index 0e42335..2d5a078 100644
+--- a/tools/kdumpid/util.c
++++ b/tools/kdumpid/util.c
+@@ -12,6 +12,8 @@
+  * GNU General Public License for more details.
+  */
+ 
++#include "config.h"
++
+ #include <string.h>
+ #include <stdlib.h>
+ #include <stdio.h>
+diff --git a/tools/kdumpid/x86.c b/tools/kdumpid/x86.c
+index 5e35778..8cabc4c 100644
+--- a/tools/kdumpid/x86.c
++++ b/tools/kdumpid/x86.c
+@@ -1,3 +1,5 @@
++#include "config.h"
++
+ #include <stdarg.h>
+ #include <stdlib.h>
+ #include <string.h>
diff --git a/pkgs/by-name/li/libkdumpfile/package.nix b/pkgs/by-name/li/libkdumpfile/package.nix
new file mode 100644
index 000000000000..1d25998dd902
--- /dev/null
+++ b/pkgs/by-name/li/libkdumpfile/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  autoconf,
+  automake,
+  libtool,
+  autoreconfHook,
+  pkg-config,
+  zlib,
+  libbfd,
+  lzo,
+  snappy,
+  zstd,
+  doxygen,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libkdumpfile";
+  version = "0.5.5";
+
+  src = fetchgit {
+    url = "https://codeberg.org/ptesarik/libkdumpfile.git";
+    tag = "v${version}";
+    hash = "sha256-Ilgh8WWfdwIN7fquS+az0U+eykOHgsGVX6G4hjx2L8I=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    autoreconfHook
+    pkg-config
+  ];
+  buildInputs = [
+    zlib
+    lzo
+    snappy
+    zstd
+    libbfd
+  ];
+
+  configureFlags = [
+    "--without-python"
+  ];
+
+  patches = [ ./kdumpid.patch ];
+
+  meta = {
+    description = "A library for accessing kernel crash dumps";
+    homepage = "https://codeberg.org/ptesarik/libkdumpfile";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ panky ];
+  };
+}
