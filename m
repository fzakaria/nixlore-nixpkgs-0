From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] freebsd.passwd: init
Date: Sun, 07 Dec 2025 05:38:57 +0000
Message-ID: <468621.patch.cb27846fbaeb@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/cb27846fbaebb394b6075201a6f7cd66455e87d3
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../freebsd/patches/14.2/passwd-install.patch | 24 ++++++++++++++++++
 pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix  | 25 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.2/passwd-install.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix

diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.2/passwd-install.patch b/pkgs/os-specific/bsd/freebsd/patches/14.2/passwd-install.patch
new file mode 100644
index 000000000000..7fdb0354d0a0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.2/passwd-install.patch
@@ -0,0 +1,24 @@
+diff --git a/usr.bin/passwd/Makefile b/usr.bin/passwd/Makefile
+index f8734053deb0..3bfc1d0e9b5a 100644
+--- a/usr.bin/passwd/Makefile
++++ b/usr.bin/passwd/Makefile
+@@ -3,7 +3,7 @@
+ PACKAGE	 = runtime
+ PROG	 = passwd
+ BINOWN	 = root
+-BINMODE	 = 4555
++BINMODE	 = 0555
+ PRECIOUSPROG=
+ LIBADD   = pam
+ .if ${MK_NIS} != "no"
+@@ -11,10 +11,4 @@ SYMLINKS = passwd ${BINDIR}/yppasswd
+ MLINKS	 = passwd.1 yppasswd.1
+ .endif
+ 
+-beforeinstall:
+-.for i in passwd yppasswd
+-	[ ! -e ${DESTDIR}${BINDIR}/$i ] || \
+-		chflags noschg ${DESTDIR}${BINDIR}/$i || true
+-.endfor
+-
+ .include <bsd.prog.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix
new file mode 100644
index 000000000000..bcce00501130
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/passwd.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  mkDerivation,
+  libpam,
+}:
+mkDerivation {
+  path = "usr.bin/passwd";
+
+  buildInputs = [
+    libpam
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  postPatch = ''
+    sed -E -i -e '/BINOWN|BINMODE|PRECIOUSPROG/d' $BSDSRCDIR/usr.bin/passwd/Makefile
+  '';
+
+  meta.platforms = lib.platforms.freebsd;
+  meta.mainProgram = "passwd";
+}
