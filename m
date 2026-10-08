From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] linux: keep enough to rebuild images from `vmlinux`
Date: Thu, 08 Oct 2026 18:10:35 +0000
Message-ID: <571813.patch.a43236f0859d@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/a43236f0859d073bf65388fd89c1a9cad6eeb8cf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes assembling a compressed `vmlinuz.efi` image after the
fact on AArch64 cheap, and enables injection of certificates with
`scripts/insert-sys-cert`.
---
 pkgs/os-specific/linux/kernel/build.nix | 45 ++++++++++++++++++++++---
 1 file changed, 40 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index f9db4974c5d4..bb6aa4ca7b29 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -435,6 +435,19 @@ lib.makeOverridable (
         # Required for building external modules on some PowerPC
         # configurations.
         "$buildRoot/arch/powerpc/lib/crtsavres.o"
+
+        # Required for `linuxPackages.rebuildImage`.
+        "$buildRoot/System.map"
+        "$buildRoot/drivers/firmware/efi/libstub"
+        ${lib.optionalString stdenv.hostPlatform.isx86 ''
+          # The `bzImage` build is a mess and requires some files in
+          # directories that also have a bunch of other built files,
+          # including large derivatives of `vmlinux`.
+          "$buildRoot/arch/x86/boot/"{!(bzImage|vmlinux.bin|compressed),.*.cmd}
+          "$buildRoot/arch/x86/boot/compressed/"{!(vmlinux|vmlinux.bin*|piggy.o),.*.cmd}
+          "$buildRoot/arch/x86/kernel/cpu/capflags.c"
+          "$buildRoot/arch/x86/lib/inat-tables.c"
+        ''}
       )
       shopt -u extglob
 
@@ -470,15 +483,40 @@ lib.makeOverridable (
       # from drivers/ in the future; it adds 50M to keep all of its
       # headers on 3.10 though.
 
+      # Keep source files for rebuilding images
+      find . -type f -name 'Kconfig*' -exec chmod u-w '{}' +
+      chmod -R u-w drivers/firmware/efi/libstub
+      ${lib.optionalString stdenv.hostPlatform.isx86 ''
+        # As before, `bzImage` is a pain.
+        chmod -R u-w \
+          arch/x86/boot \
+          arch/x86/kernel/*.S \
+          arch/x86/lib \
+          arch/x86/mm \
+          lib/*.c \
+          lib/zstd
+        ${lib.optionalString (lib.versionAtLeast version "6.6") ''
+          chmod -R u-w \
+            arch/x86/coco \
+            arch/x86/virt/vmx/tdx
+        ''}
+      ''}
+
       # Remove unused arches
       for d in $(cd arch/; ls); do
         if [ -d "$buildRoot/arch/$d" ]; then continue; fi
         if [ -d "$buildRoot/arch/arm64" ] && [ "$d" = arm ]; then continue; fi
-        rm -rf arch/$d
+        find arch/$d -writable '(' '!' -type d -o -empty ')' -delete
       done
 
+      # Keep root and arch-specific Makefiles and install scripts
+      chmod u-w Makefile
+      find arch \
+        '(' -name Makefile -o -name install.sh ')' \
+        -exec chmod u-w '{}' +
+
       # Remove all driver-specific code (50M of which is headers)
-      rm -fR drivers
+      find drivers -writable '(' '!' -type d -o -empty ')' -delete
 
       # Keep all headers
       find .  -type f -name '*.h' -print0 | xargs -0 -r chmod u-w
@@ -486,9 +524,6 @@ lib.makeOverridable (
       # Keep linker scripts (they are required for out-of-tree modules on aarch64)
       find .  -type f -name '*.lds' -print0 | xargs -0 -r chmod u-w
 
-      # Keep root and arch-specific Makefiles
-      chmod u-w Makefile arch/*/Makefile*
-
       # Keep rust Makefile
       ${lib.optionalString withRust "chmod u-w rust/Makefile"}
 
