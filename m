From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap.mes: Fix build
Date: Fri, 27 Feb 2026 12:21:25 +0000
Message-ID: <494798.patch.d49e2fa05089@nixpkgs.nixlore.dev>
In-Reply-To: <494798@nixpkgs.nixlore.dev>
References: <494798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494798/commits/d49e2fa050894c8c2ec72f6d44ddaa16cc342b87
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/mes/ldexpl.c      | 35 +++++++++++++++++++
 .../linux/minimal-bootstrap/mes/libc.nix      |  5 +--
 2 files changed, 36 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/minimal-bootstrap/mes/ldexpl.c

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/ldexpl.c b/pkgs/os-specific/linux/minimal-bootstrap/mes/ldexpl.c
new file mode 100644
index 000000000000..8cd5593603b1
--- /dev/null
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/ldexpl.c
@@ -0,0 +1,35 @@
+/* -*-comment-start: "//";comment-end:""-*-
+ * GNU Mes --- Maxwell Equations of Software
+ * Copyright © 2025 Stefan <stefan-guix@vodafonemail.de>
+ *
+ * This file is part of GNU Mes.
+ *
+ * GNU Mes is free software; you can redistribute it and/or modify it
+ * under the terms of the GNU General Public License as published by
+ * the Free Software Foundation; either version 3 of the License, or (at
+ * your option) any later version.
+ *
+ * GNU Mes is distributed in the hope that it will be useful, but
+ * WITHOUT ANY WARRANTY; without even the implied warranty of
+ * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ * GNU General Public License for more details.
+ *
+ * You should have received a copy of the GNU General Public License
+ * along with GNU Mes.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <math.h>
+
+long double
+ldexpl (long double arg, int exp)
+{
+  if (exp > 0)
+    do
+      arg *= 2;
+    while (--exp);
+  else if (exp < 0)
+    do
+      arg /= 2;
+    while (++exp);
+  return arg;
+}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
index 0f9ca28912d1..53f7c7f53437 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
@@ -21,10 +21,7 @@ let
   sources = (import ./sources.nix).${arch}.linux.gcc;
   inherit (sources) libtcc1_SOURCES libc_gnu_SOURCES;
 
-  ldexpl = fetchurl {
-    url = "https://gitlab.com/janneke/mes/-/raw/c837abed8edb341d4e56913729fbe9803b4de47c/lib/math/ldexpl.c";
-    hash = "sha256-3QoFZZIqVmlMUosEqOdYIMEHzYgQ7GJ7Hz0Bf/1iIig=";
-  };
+  ldexpl = ./ldexpl.c;
 
   # Concatenate all source files into a convenient bundle
   # "gcc" variants of source files (eg. "lib/linux/x86-mes-gcc") can also be
