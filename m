From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] freebsd.ctfmerge: init
Date: Sun, 07 Dec 2025 05:39:14 +0000
Message-ID: <468621.patch.3c859ae23fbc@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/3c859ae23fbc4ca48e78e5a1c200dd768368bf4f
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/freebsd/pkgs/ctfmerge.nix | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/ctfmerge.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/ctfmerge.nix b/pkgs/os-specific/bsd/freebsd/pkgs/ctfmerge.nix
new file mode 100644
index 000000000000..2803df747350
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/ctfmerge.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  mkDerivation,
+  compatIfNeeded,
+  libelf,
+  zlib,
+  libspl,
+}:
+
+mkDerivation {
+  path = "cddl/usr.bin/ctfmerge";
+  extraPaths = [
+    "cddl/compat/opensolaris"
+    "cddl/contrib/opensolaris"
+    "sys/cddl/compat/opensolaris"
+    "sys/cddl/contrib/opensolaris"
+    "sys/contrib/openzfs"
+  ];
+  OPENSOLARIS_USR_DISTDIR = "$(SRCTOP)/cddl/contrib/opensolaris";
+  OPENSOLARIS_SYS_DISTDIR = "$(SRCTOP)/sys/cddl/contrib/opensolaris";
+
+  makeFlags = [
+    "STRIP=-s"
+    "MK_WERROR=no"
+    "MK_TESTS=no"
+  ];
+
+  buildInputs = compatIfNeeded ++ [
+    zlib
+    libspl
+    libelf
+  ];
+
+  meta.license = lib.licenses.cddl;
+}
