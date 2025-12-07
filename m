From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] freebsd.libctf: init
Date: Sun, 07 Dec 2025 05:39:03 +0000
Message-ID: <468621.patch.aeb8e5c43923@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/aeb8e5c43923f7ea749f87957aa7e0b9634e7939
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix | 46 ++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix
new file mode 100644
index 000000000000..73e330c4361c
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libctf.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  mkDerivation,
+  libspl,
+  zlib,
+}:
+mkDerivation {
+  path = "cddl/lib/libctf";
+  extraPaths = [
+    "cddl/contrib/opensolaris/common/ctf"
+    "cddl/contrib/opensolaris/lib/libctf/common"
+
+    "sys/contrib/openzfs/include"
+    "sys/contrib/openzfs/lib/libspl/include"
+
+    "sys/cddl/compat/opensolaris"
+    "cddl/compat/opensolaris/include"
+
+    "sys/contrib/openzfs/include/os/freebsd/spl/sys/ccompile.h"
+    "cddl/contrib/opensolaris/head"
+    "cddl/contrib/opensolaris/common/ctf"
+    "cddl/contrib/opensolaris/lib/libctf/common"
+    "sys/cddl/contrib/opensolaris/uts/common"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  buildInputs = [
+    zlib
+    libspl
+  ];
+
+  preBuild = ''
+    export OPENSOLARIS_USR_DISTDIR=$BSDSRCDIR/cddl/contrib/opensolaris
+    export OPENSOLARIS_SYS_DISTDIR=$BSDSRCDIR/sys/cddl/contrib/opensolaris
+  '';
+
+  MK_WERROR = "no";
+
+  alwaysKeepStatic = true;
+
+  meta.platforms = lib.platforms.freebsd;
+}
