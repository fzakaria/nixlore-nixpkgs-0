From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aefs: fix build with c23
Date: Sat, 27 Dec 2025 16:27:24 +0000
Message-ID: <474592.patch.ecb1a24b5af5@nixpkgs.nixlore.dev>
In-Reply-To: <474592@nixpkgs.nixlore.dev>
References: <474592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474592/commits/ecb1a24b5af55d7a9c8211b6eb2a0104b8172aa7
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aefs/fix-build-with-c23.patch | 75 +++++++++++++++++++
 pkgs/by-name/ae/aefs/package.nix              |  5 ++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ae/aefs/fix-build-with-c23.patch

diff --git a/pkgs/by-name/ae/aefs/fix-build-with-c23.patch b/pkgs/by-name/ae/aefs/fix-build-with-c23.patch
new file mode 100644
index 000000000000..e14ed714a5d3
--- /dev/null
+++ b/pkgs/by-name/ae/aefs/fix-build-with-c23.patch
@@ -0,0 +1,75 @@
+From 5fbcd63a4fb8baca13184a2cc718ebf3ebbef245 Mon Sep 17 00:00:00 2001
+From: Moraxyc <i@qaq.li>
+Date: Sun, 28 Dec 2025 00:24:11 +0800
+Subject: [PATCH] fix build with c23
+
+---
+ emxdoc/input.c | 10 +++++-----
+ system/types.h |  5 +----
+ 2 files changed, 6 insertions(+), 9 deletions(-)
+
+diff --git a/emxdoc/input.c b/emxdoc/input.c
+index 50fd7a0..7d9ad4a 100644
+--- a/emxdoc/input.c
++++ b/emxdoc/input.c
+@@ -31,7 +31,7 @@ Boston, MA 02111-1307, USA.  */
+ struct cond
+ {
+   int start_line;
+-  int true;
++  int is_true;
+   int else_seen;
+ };
+ 
+@@ -225,7 +225,7 @@ redo:
+           if (cond_sp + 1 >= COND_STACK_SIZE)
+             fatal ("%s:%d: Conditional stack overflow", input_fname, line_no);
+           ++cond_sp;
+-          cond_stack[cond_sp].true = c1;
++          cond_stack[cond_sp].is_true = c1;
+           cond_stack[cond_sp].start_line = line_no;
+           cond_stack[cond_sp].else_seen = FALSE;
+           goto redo;
+@@ -240,7 +240,7 @@ redo:
+                    input_fname, line_no, escape, escape,
+                    cond_stack[cond_sp].start_line);
+           cond_stack[cond_sp].else_seen = TRUE;
+-          cond_stack[cond_sp].true = !cond_stack[cond_sp].true;
++          cond_stack[cond_sp].is_true = !cond_stack[cond_sp].is_true;
+           goto redo;
+         }
+       else if (strcmp (p, "endif") == 0)
+@@ -254,12 +254,12 @@ redo:
+       else if (p[0] == 'h' && p[1] >= '1' && p[1] <= '0' + SECTION_LEVELS)
+         {
+           /* Support h1 inside if */
+-          if (cond_sp >= 0 && !cond_stack[cond_sp].true)
++          if (cond_sp >= 0 && !cond_stack[cond_sp].is_true)
+             ++ref_no;
+         }
+     }
+ 
+-  if (cond_sp >= 0 && !cond_stack[cond_sp].true)
++  if (cond_sp >= 0 && !cond_stack[cond_sp].is_true)
+     goto redo;
+ 
+   p = input;
+diff --git a/system/types.h b/system/types.h
+index 48b8013..327833f 100644
+--- a/system/types.h
++++ b/system/types.h
+@@ -21,10 +21,7 @@
+ #define _TYPES_H
+ 
+ #include "config.h"
+-
+-
+-/* Booleans (C++/C99) style. */
+-typedef int bool;
++#include <stdbool.h>
+ 
+ #ifndef true
+ #define true 1
+-- 
+2.51.2
+
diff --git a/pkgs/by-name/ae/aefs/package.nix b/pkgs/by-name/ae/aefs/package.nix
index d6f7e54175d3..962a1e817a1a 100644
--- a/pkgs/by-name/ae/aefs/package.nix
+++ b/pkgs/by-name/ae/aefs/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation {
     hash = "sha256-a3YQWxJ7+bYhf1W1kdIykV8U1R4dcDZJ7K3NvNxbF0s=";
   };
 
+  # fix build with c23
+  #   ../system/types.h:27:13: error: 'bool' cannot be defined via 'typedef'
+  #   input.c:228:31: error: expected identifier before 'true'
+  patches = [ ./fix-build-with-c23.patch ];
+
   # autoconf's AC_CHECK_HEADERS and AC_CHECK_LIBS fail to detect libfuse on
   # Darwin if FUSE_USE_VERSION isn't set at configure time.
   #
