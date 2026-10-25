From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] linuxPackages.nvidiaPackages.legacy_340: fix builds up to 6.18
Date: Sun, 25 Oct 2026 08:49:52 +0000
Message-ID: <578687.patch.2158f7082a0f@nixpkgs.nixlore.dev>
In-Reply-To: <578687@nixpkgs.nixlore.dev>
References: <578687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578687/commits/2158f7082a0f2707332ead7d237c0477f5e352ce
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #554929

(cherry picked from commit abfb17e4c8f34398d83ba4e5264cc0e6235d50fc)
---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 79 +++++++++++--------
 .../legacy340-for-nix-kernel-modules.patch    | 36 +++++++++
 2 files changed, 80 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/os-specific/linux/nvidia-x11/legacy340-for-nix-kernel-modules.patch

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 7f404c6d5523..e1c5b87d5562 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -7,6 +7,7 @@
   stdenv,
   pkgsi686Linux,
   kernel,
+  replaceVars,
 }:
 
 let
@@ -189,39 +190,39 @@ rec {
 
   # Last one supporting x86
   legacy_390 = generic {
-    version = "390.157";
-    sha256_32bit = "sha256-VdZeCkU5qct5YgDF8Qgv4mP7CVHeqvlqnP/rioD3B5k=";
-    sha256_64bit = "sha256-W+u8puj+1da52BBw+541HxjtxTSVJVPL3HHo/QubMoo=";
-    settingsSha256 = "sha256-uJZO4ak/w/yeTQ9QdXJSiaURDLkevlI81de0q4PpFpw=";
-    persistencedSha256 = "sha256-NuqUQbVt80gYTXgIcu0crAORfsj9BCRooyH3Gp1y1ns=";
+      version = "390.157";
+      sha256_32bit = "sha256-VdZeCkU5qct5YgDF8Qgv4mP7CVHeqvlqnP/rioD3B5k=";
+      sha256_64bit = "sha256-W+u8puj+1da52BBw+541HxjtxTSVJVPL3HHo/QubMoo=";
+      settingsSha256 = "sha256-uJZO4ak/w/yeTQ9QdXJSiaURDLkevlI81de0q4PpFpw=";
+      persistencedSha256 = "sha256-NuqUQbVt80gYTXgIcu0crAORfsj9BCRooyH3Gp1y1ns=";
 
-    patches = map (patch: "${aurPatches}/${patch}") [
-      "kernel-4.16+-memory-encryption.patch"
-      "kernel-6.2.patch"
-      "kernel-6.3.patch"
-      "kernel-6.4.patch"
-      "kernel-6.5.patch"
-      "kernel-6.6.patch"
-      "kernel-6.8.patch"
-      "gcc-14.patch"
-      "kernel-6.10.patch"
-      "kernel-6.12.patch"
-      "kernel-6.13.patch"
-      "kernel-6.14.patch"
-      "gcc-15.patch"
-      "kernel-6.15.patch"
-      "kernel-6.17.patch"
-    ];
-    broken = kernel.kernelAtLeast "6.18";
+      patches = map (patch: "${aurPatches}/${patch}") [
+        "kernel-4.16+-memory-encryption.patch"
+        "kernel-6.2.patch"
+        "kernel-6.3.patch"
+        "kernel-6.4.patch"
+        "kernel-6.5.patch"
+        "kernel-6.6.patch"
+        "kernel-6.8.patch"
+        "gcc-14.patch"
+        "kernel-6.10.patch"
+        "kernel-6.12.patch"
+        "kernel-6.13.patch"
+        "kernel-6.14.patch"
+        "gcc-15.patch"
+        "kernel-6.15.patch"
+        "kernel-6.17.patch"
+      ];
+      broken = kernel.kernelAtLeast "6.18";
 
-    # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
-    # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
-    # and https://bbs.archlinux.org/viewtopic.php?pid=2083699#p2083699
-    postInstall = ''
-      mv $out/lib/tls/* $out/lib
-      rmdir $out/lib/tls
-    '';
-  };
+      # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
+      # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
+      # and https://bbs.archlinux.org/viewtopic.php?pid=2083699#p2083699
+      postInstall = ''
+        mv $out/lib/tls/* $out/lib
+        rmdir $out/lib/tls
+      '';
+    };
 
   legacy_340 =
     let
@@ -229,8 +230,8 @@ rec {
       aurPatches = fetchFromGitHub {
         owner = "archlinux-jerry";
         repo = "nvidia-340xx";
-        rev = "7616dfed253aa93ca7d2e05caf6f7f332c439c90";
-        hash = "sha256-1qlYc17aEbLD4W8XXn1qKryBk2ltT6cVIv5zAs0jXZo=";
+        rev = "09154c494dbaa6368bf85c24d1d07956a4bf789a";
+        hash = "sha256-O6UaPV03c0XcN5F5yIGXDb0fBfhtAIzuj/PbKeSMjmg=";
       };
       patchset = [
         "0001-kernel-5.7.patch"
@@ -248,6 +249,10 @@ rec {
         "0013-kernel-6.3.patch"
         "0014-kernel-6.5.patch"
         "0015-kernel-6.6.patch"
+        "0016-kernel-6.8.patch"
+        "0017-gcc-14.patch"
+        "0018-gcc-15.patch"
+        "0019-kernel-6.15.patch"
       ];
     in
     generic {
@@ -258,8 +263,12 @@ rec {
       persistencedSha256 = "1ax4xn3nmxg1y6immq933cqzw6cj04x93saiasdc0kjlv0pvvnkn";
       useGLVND = false;
 
-      broken = kernel.kernelAtLeast "6.7";
-      patches = map (patch: "${aurPatches}/${patch}") patchset;
+      broken = kernel.kernelAtLeast "6.19";
+      patches = map (patch: "${aurPatches}/${patch}") patchset ++ [
+        (replaceVars ./legacy340-for-nix-kernel-modules.patch {
+          inherit (builtins) storeDir;
+        })
+      ];
 
       # fixes the bug described in https://bbs.archlinux.org/viewtopic.php?pid=2083439#p2083439
       # see https://bbs.archlinux.org/viewtopic.php?pid=2083651#p2083651
diff --git a/pkgs/os-specific/linux/nvidia-x11/legacy340-for-nix-kernel-modules.patch b/pkgs/os-specific/linux/nvidia-x11/legacy340-for-nix-kernel-modules.patch
new file mode 100644
index 000000000000..c88c5c09d7c2
--- /dev/null
+++ b/pkgs/os-specific/linux/nvidia-x11/legacy340-for-nix-kernel-modules.patch
@@ -0,0 +1,36 @@
+diff --git a/kernel/Makefile b/kernel/Makefile
+index 0d0dcc4..ee17ee4 100644
+--- a/kernel/Makefile
++++ b/kernel/Makefile
+@@ -182,6 +182,10 @@ ccflags-y += -UDEBUG -U_DEBUG -DNDEBUG
+ #
+ 
+ src ?= .
++ifneq (,$(findstring @storeDir@,$(src)))
++ src := $(shell pwd)
++endif
++
+ include $(src)/nvidia-modules-common.mk
+ 
+ #
+@@ -213,3 +217,7 @@ else
+ endif
+ 
+ module: $(NV_MODULE_TARGET_DEPS)
++
++modules_install: module
++	mkdir -p $(MODLIB)/misc; \
++	cp $(MODULE_OBJECT) $(MODLIB)/misc/
+diff --git a/kernel/nvidia-modules-common.mk b/kernel/nvidia-modules-common.mk
+index c38cb61..ac5c43b 100644
+--- a/kernel/nvidia-modules-common.mk
++++ b/kernel/nvidia-modules-common.mk
+@@ -21,7 +21,7 @@ module module-sign module-install package-install clean print-module-filename \
+ conftest-compile-test
+ 
+ all: install
+-install: package-install
++install: module
+ 
+ #
+ # The precompiled kernel module build process requires a separation of the
