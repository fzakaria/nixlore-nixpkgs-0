From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libtas: add libcap to build inputs & remove `setcap` invocation
Date: Mon, 16 Mar 2026 13:16:33 +0000
Message-ID: <500402.patch.e0038eae38f0@nixpkgs.nixlore.dev>
In-Reply-To: <500402@nixpkgs.nixlore.dev>
References: <500402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500402/commits/e0038eae38f0354c2bb745b18698d8b7b2615912
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/clementgallet/libTAS/commit/7eaa44c472bbc60d0fa6d45829e01f1a40c58b9b
libTAS now depends on libcap.

A install hook was added in
https://github.com/clementgallet/libTAS/commit/8e8a1ee002a5e87c8a25b376d1acb2aaf4c415dd
trying to set the binary's capabilities automatically. Capabilities
cannot be set in Nix derivations, so the install hook has to be patched
away.
---
 .../0001-remove-setcap-install-hook.patch     | 22 +++++++++++++++++++
 pkgs/by-name/li/libtas/package.nix            |  5 +++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/li/libtas/0001-remove-setcap-install-hook.patch

diff --git a/pkgs/by-name/li/libtas/0001-remove-setcap-install-hook.patch b/pkgs/by-name/li/libtas/0001-remove-setcap-install-hook.patch
new file mode 100644
index 000000000000..2f4f3dbbe6a8
--- /dev/null
+++ b/pkgs/by-name/li/libtas/0001-remove-setcap-install-hook.patch
@@ -0,0 +1,22 @@
+From 89d1132e29925ee046ed84cfd46180b6a2bb0f3b Mon Sep 17 00:00:00 2001
+From: Michaili K <git@michaili.dev>
+Date: Mon, 16 Mar 2026 13:59:56 +0100
+Subject: [PATCH] remove setcap install hook
+
+---
+ src/program/Makefile.am | 2 --
+ 1 file changed, 2 deletions(-)
+
+diff --git a/src/program/Makefile.am b/src/program/Makefile.am
+index e5d387bd..cd6e7d23 100644
+--- a/src/program/Makefile.am
++++ b/src/program/Makefile.am
+@@ -212,5 +212,3 @@ SUFFIXES = .h _moc.cpp
+ 
+ CLEANFILES = $(libTAS_MOCSOURCES)
+ 
+-install-exec-hook:
+-	if command -v setcap >/dev/null 2>&1; then setcap cap_checkpoint_restore+eip $(DESTDIR)$(bindir)/$(bin_PROGRAMS); fi
+-- 
+2.52.0
+
diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index a8f0d8329de9..967e0d2f4ee6 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -11,6 +11,7 @@
   lua5_4,
   qt5,
   libxcb,
+  libcap,
   libxi,
   file,
   binutils,
@@ -37,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/clementgallet/libTAS/commit/9699b158c522cf778bcdf626d0520fdd0a8b83aa.patch?full_index=1";
       hash = "sha256-vM1f6rvKIFyzEGJ7k+b/Zp4gAv8u6mdDUD5evV+hCJU=";
     })
+    # Capabilities cannot be set in Nix derivations,
+    # so the `setcap` invocation in the install hook must be removed.
+    ./0001-remove-setcap-install-hook.patch
   ];
 
   nativeBuildInputs = [
@@ -51,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     lua5_4
     qt5.qtbase
     libxcb
+    libcap
   ];
 
   configureFlags = [
