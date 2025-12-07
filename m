From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] freebsd.libproc: init
Date: Sun, 07 Dec 2025 05:39:06 +0000
Message-ID: <468621.patch.c0858cd191b2@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/c0858cd191b2af9ce9ad774a356e9c3d48ca27f4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix
new file mode 100644
index 000000000000..bcef5e4c0c7f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libproc.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  mkDerivation,
+  libctf,
+  librtld-db,
+  zlib,
+}:
+mkDerivation {
+  path = "lib/libproc";
+  extraPaths = [
+    "sys/contrib/openzfs/include"
+    "sys/contrib/openzfs/lib/libspl/include"
+    "sys/contrib/openzfs/lib/libspl/include"
+    "sys/contrib/openzfs/include/os/freebsd/spl/sys/ccompile.h"
+    "cddl/contrib/opensolaris/lib/libctf/common"
+    "sys/cddl/contrib/opensolaris/uts/common"
+    "sys/cddl/compat/opensolaris"
+  ];
+
+  buildInputs = [
+    libctf
+    librtld-db
+    zlib
+  ];
+
+  outputs = [
+    "out"
+    "debug"
+  ];
+
+  MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.freebsd;
+}
