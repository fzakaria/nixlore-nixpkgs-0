From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.zenpower: 0.2.0 -> 0.5.0-unstable-2026-01-07, switch to yet another fork
Date: Fri, 21 Aug 2026 19:23:09 +0000
Message-ID: <555172.patch.0c4f2df8f754@nixpkgs.nixlore.dev>
In-Reply-To: <555172@nixpkgs.nixlore.dev>
References: <555172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555172/commits/0c4f2df8f7549c263efcf957d824b3d5bb0e2b06
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contains support for newer zen platforms.
---
 pkgs/os-specific/linux/zenpower/default.nix   | 22 +++++++++-------
 .../linux/zenpower/kernel-7.2-comp.patch      | 26 +++++++++++++++++++
 2 files changed, 38 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/os-specific/linux/zenpower/kernel-7.2-comp.patch

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index 4b6a4c3e3ad3..3725f847f972 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -6,18 +6,21 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "zenpower";
-  version = "0.2.0";
+stdenv.mkDerivation {
+  pname = "zenpower5";
+  version = "0.5.0-unstable-2026-01-07";
 
   src = fetchFromGitHub {
-    owner = "AliEmreSenel";
-    repo = "zenpower3";
-    tag = "v${version}";
-    hash = "sha256-ro40bIMPkM3rLraZaKqzB8a14zgldMIW4jSUr5GbELo=";
+    owner = "mattkeenan";
+    repo = "zenpower5";
+    rev = "66871d8e59c3741e00de2eb1f61c3b64263ed10b";
+    hash = "sha256-g0zVTDi5owa6XfQN8vlFwGX+gpRIg+5q1F4EuxAk9Sk=";
   };
 
-  hardeningDisable = [ "pic" ];
+  patches = [
+    # https://github.com/mattkeenan/zenpower5/pull/16
+    ./kernel-7.2-comp.patch
+  ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
@@ -30,14 +33,13 @@ stdenv.mkDerivation rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    inherit (src.meta) homepage;
     description = "Linux kernel driver for reading temperature, voltage(SVI2), current(SVI2) and power(SVI2) for AMD Zen family CPUs";
+    homepage = "https://github.com/mattkeenan/zenpower5";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       alexbakker
       artturin
     ];
     platforms = [ "x86_64-linux" ];
-    broken = lib.versionOlder kernel.version "4.14";
   };
 }
diff --git a/pkgs/os-specific/linux/zenpower/kernel-7.2-comp.patch b/pkgs/os-specific/linux/zenpower/kernel-7.2-comp.patch
new file mode 100644
index 000000000000..9ce4de51dfa4
--- /dev/null
+++ b/pkgs/os-specific/linux/zenpower/kernel-7.2-comp.patch
@@ -0,0 +1,26 @@
+From 746c9af943c5aabdba132fed8473599f511b083b Mon Sep 17 00:00:00 2001
+From: "K.Ohta" <whatisthis.sowhat@gmail.com>
+Date: Tue, 18 Aug 2026 09:47:55 +0900
+Subject: [PATCH] Workaround for kernel v7.2.x by upstream's issue 13.
+
+- See https://github.com/mattkeenan/zenpower5/issues/13 .
+- Thanks @pallaswept for make this workaround.
+---
+ zenpower_core.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/zenpower_core.c b/zenpower_core.c
+index fe8ea44..8cabd4c 100644
+--- a/zenpower_core.c
++++ b/zenpower_core.c
+@@ -46,6 +46,10 @@
+ #include <asm/amd_nb.h>
+ #endif
+ 
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(7, 2, 0)
++#include <asm/cpuid/api.h>
++#endif
++
+ #include "zenpower.h"
+ 
+ #if LINUX_VERSION_CODE >= KERNEL_VERSION(6, 14, 0) /* asm/amd_node.h */
