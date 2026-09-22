From: =?utf-8?q?Richard_Tich=C3=BD?= <richard@tichy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbsd.make: fix broken build for linux
Date: Tue, 22 Sep 2026 00:58:56 +0000
Message-ID: <565687.patch.3f4732309d4c@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687/commits/3f4732309d4cb6a2d62e722e663ac451d82aa079
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both latest aarch64 and x86_64 Linux builds failed:
aarch64 - https://hydra.nixos.org/build/345307975
x86_64 - https://hydra.nixos.org/build/345307974

Signed-off-by: Richard Tichý <richard@tichy.io>
---
 pkgs/os-specific/bsd/netbsd/pkgs/make.nix     | 15 -----------
 .../make/0001-Dont-use-sysctl-on-Linux.patch  | 26 +++++++++++++++++++
 .../bsd/netbsd/pkgs/make/package.nix          | 20 ++++++++++++++
 3 files changed, 46 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/os-specific/bsd/netbsd/pkgs/make.nix
 create mode 100644 pkgs/os-specific/bsd/netbsd/pkgs/make/0001-Dont-use-sysctl-on-Linux.patch
 create mode 100644 pkgs/os-specific/bsd/netbsd/pkgs/make/package.nix

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make.nix
deleted file mode 100644
index 266afa36ad72..000000000000
--- a/pkgs/os-specific/bsd/netbsd/pkgs/make.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ mkDerivation, make-rules }:
-
-mkDerivation {
-  path = "usr.bin/make";
-
-  postPatch = make-rules.postPatch + ''
-    # make needs this to pick up our sys make files
-    appendToVar NIX_CFLAGS_COMPILE "-D_PATH_DEFSYSPATH=\"$out/share/mk\""
-  '';
-
-  postInstall = ''
-    make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
-  '';
-  extraPaths = [ "share/mk" ];
-}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make/0001-Dont-use-sysctl-on-Linux.patch b/pkgs/os-specific/bsd/netbsd/pkgs/make/0001-Dont-use-sysctl-on-Linux.patch
new file mode 100644
index 000000000000..58c36907367f
--- /dev/null
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/make/0001-Dont-use-sysctl-on-Linux.patch
@@ -0,0 +1,26 @@
+Using ARCH_MACHINE variable or unknown if variable not present on Linux.
+
+The header `sys/sysctl.h` has been removed from glibc a long ago (since v2.30 stub, removed completely in v2.31).
+
+diff --git a/usr.bin/make/main.c b/usr.bin/make/main.c
+index c6e52a5..757fa7e 100644
+--- a/usr.bin/make/main.c
++++ b/usr.bin/make/main.c
+@@ -118,7 +118,7 @@ __RCSID("$NetBSD: main.c,v 1.273.6.1 2021/04/30 14:07:02 martin Exp $");
+ #include <sys/param.h>
+ #include <sys/resource.h>
+ #include <sys/stat.h>
+-#ifdef MAKE_NATIVE
++#if defined(MAKE_NATIVE) && !defined(__linux__)
+ #include <sys/sysctl.h>
+ #endif
+ #include <sys/utsname.h>
+@@ -1028,7 +1028,7 @@ main(int argc, char **argv)
+ 	}
+ 
+ 	if (!machine_arch) {
+-#ifdef MAKE_NATIVE
++#if defined(MAKE_NATIVE) && !defined(__linux__)
+ 	    static char machine_arch_buf[sizeof(utsname.machine)];
+ 	    const int mib[2] = { CTL_HW, HW_MACHINE_ARCH };
+ 	    size_t len = sizeof(machine_arch_buf);
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/make/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/make/package.nix
new file mode 100644
index 000000000000..006de613167b
--- /dev/null
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/make/package.nix
@@ -0,0 +1,20 @@
+{ mkDerivation, make-rules }:
+
+mkDerivation {
+  path = "usr.bin/make";
+
+  patches = [
+    ./0001-Dont-use-sysctl-on-Linux.patch
+  ];
+
+  postPatch = make-rules.postPatch + ''
+    # make needs this to pick up our sys make files
+    appendToVar NIX_CFLAGS_COMPILE "-D_PATH_DEFSYSPATH=\"$out/share/mk\""
+    appendToVar NIX_CFLAGS_COMPILE "-DHAVE_STRSEP"
+  '';
+
+  postInstall = ''
+    make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
+  '';
+  extraPaths = [ "share/mk" ];
+}
