From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Fix $dev/.../source/arch for arm64 COMPAT_VDSO=y
Date: Thu, 18 Sep 2025 16:04:27 +0000
Message-ID: <444051.patch.a5370153080a@nixpkgs.nixlore.dev>
In-Reply-To: <444051@nixpkgs.nixlore.dev>
References: <444051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444051/commits/a5370153080a4f8151fd8b863f659866591591e2
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When ARCH=arm64 and CONFIG_COMPAT_VDSO=y, the $dev/.../build/ directory
ends up not only containing arch/arm64/, but also
arch/arm/vdso/vdsomunge, which messes up our detection of what arch/*
directory to keep in $dev/.../source.

Instead of detecting on one arch to keep in source/arch/, keep
source/arch/$d/ if build/arch/$d/ exists. Also port the existing logic
of keeping arch/arm/ when arch/arm64/ is to be kept.

CONFIG_COMPAT_VDSO default to y when CONFIG_CC_IS_CLANG=y, so this fixes
pkgsLLVM.linux.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 41d23aa13240..10e387431440 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -489,12 +489,12 @@ lib.makeOverridable (
           # headers on 3.10 though.
 
           chmod u+w -R ..
-          arch=$(cd $dev/lib/modules/${modDirVersion}/build/arch; ls)
+          buildArchDir="$dev/lib/modules/${modDirVersion}/build/arch"
 
           # Remove unused arches
           for d in $(cd arch/; ls); do
-            if [ "$d" = "$arch" ]; then continue; fi
-            if [ "$arch" = arm64 ] && [ "$d" = arm ]; then continue; fi
+            if [ -d "$buildArchDir/$d" ]; then continue; fi
+            if [ -d "$buildArchDir/arm64" ] && [ "$d" = arm ]; then continue; fi
             rm -rf arch/$d
           done
 
@@ -508,7 +508,7 @@ lib.makeOverridable (
           find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
 
           # Keep root and arch-specific Makefiles
-          chmod u-w Makefile arch/"$arch"/Makefile*
+          chmod u-w Makefile arch/*/Makefile*
 
           # Keep whole scripts dir
           chmod u-w -R scripts
