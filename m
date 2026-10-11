From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/93] linux: use `make clean` instead of explicit `modules_prepare`
Date: Sun, 11 Oct 2026 14:00:26 +0000
Message-ID: <572819.patch.739a9b2ec00a@nixpkgs.nixlore.dev>
In-Reply-To: <572819@nixpkgs.nixlore.dev>
References: <572819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572819/commits/739a9b2ec00abde3d3aca56288329c12e5da8c27
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`make clean` is [documented] to leave enough to build external modules,
which it almost does for our purposes (we also need to keep `vmlinux`
and `resolve_btfids`, and PowerPC is weird). We can avoid redundant
builds and simplify our packaging by using it and then moving the
entire build directory.

[documented]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Makefile?h=v7.2#n1982>

This also shrinks the `dev` output by dropping some intermediate
object files from `scripts/`.
---
 pkgs/os-specific/linux/kernel/build.nix | 76 +++++++++++++++----------
 1 file changed, 45 insertions(+), 31 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 9be928f40796..f9dd194fdf59 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -417,51 +417,63 @@ lib.makeOverridable (
         echo "Error: modDirVersion ${modDirVersion} specified in the Nix expression is wrong, it should be: $actualModDirVersion"
         exit 1
       fi
-
-      cd $buildRoot
     '';
 
     postInstall = ''
-      mkdir -p $dev
-      cp vmlinux $dev/
-    ''
-    + optionalString isModular ''
-      mkdir -p $dev/lib/modules/${modDirVersion}/build/scripts
-      # Installing from source dir instead of $buildRoot so as to omit intermediate artifacts.
-      cp -rL ../scripts/gdb/ $dev/lib/modules/${modDirVersion}/build/scripts
-      # Installing `constants.py` from `$buildRoot` as it's generated.
-      cp scripts/gdb/linux/constants.py $dev/lib/modules/${modDirVersion}/build/scripts/gdb/linux
-
-      unlink $modules/lib/modules/${modDirVersion}/build
-
-      mkdir -p $dev/lib/modules/${modDirVersion}/build
-
-      cd $dev/lib/modules/${modDirVersion}/source
-
-      cp $buildRoot/{.config,Module.symvers} $dev/lib/modules/${modDirVersion}/build
-      make modules_prepare "''${makeFlags[@]}" O=$dev/lib/modules/${modDirVersion}/build
-
-      # Keep an extra file on powerpc
-      for f in arch/powerpc/lib/crtsavres.o; do
-        if [ -f "$buildRoot/$f" ]; then
-          mkdir -p "$(dirname $dev/lib/modules/${modDirVersion}/build/$f)"
-          cp $buildRoot/$f $dev/lib/modules/${modDirVersion}/build/$f
+      # Keep some extra files.
+      shopt -s extglob
+      keepPaths=(
+        # Required for building external modules with BTF information.
+        "$buildRoot/vmlinux"
+        "$buildRoot/tools/bpf/resolve_btfids/resolve_btfids"
+
+        # Possibly not required by anything, but we kept it before,
+        # Fedora and Arch keep it around, and it seems like it might be
+        # generally useful.
+        "$buildRoot/.config"
+
+        # Required for building external modules on some PowerPC
+        # configurations.
+        "$buildRoot/arch/powerpc/lib/crtsavres.o"
+      )
+      shopt -u extglob
+
+      keepRoot=$(mktemp -d)
+      for path in "''${keepPaths[@]}"; do
+        if [[ -e $path ]]; then
+          keepPath=''${path/#"$buildRoot"/"$keepRoot"}
+          mkdir -p -- "''${keepPath%/*}"
+          mv -- "$path" "$keepPath"
         fi
       done
 
+      make "''${makeFlags[@]}" clean
+
+      find -- "$buildRoot" -type d -empty -delete
+      mv -- "$buildRoot" ..
+      buildRoot="$dev/lib/modules/${modDirVersion}/build"
+      cp -a -- "$keepRoot/." "$buildRoot/"
+
+      # Ensure that `KBUILD_OUTPUT` is set correctly in the retained
+      # build tree’s Makefile; otherwise e.g. the ZFS build breaks.
+      make "''${makeFlags[@]}" outputmakefile
+
+      ln -s "$buildRoot/vmlinux" "$dev/"
+
+      if [[ -v modules ]]; then
+        unlink $modules/lib/modules/${modDirVersion}/build
+      fi
+
       # !!! No documentation on how much of the source tree must be kept
       # If/when kernel builds fail due to missing files, you can add
       # them here. Note that we may see packages requiring headers
       # from drivers/ in the future; it adds 50M to keep all of its
       # headers on 3.10 though.
 
-      chmod u+w -R ..
-      buildArchDir="$dev/lib/modules/${modDirVersion}/build/arch"
-
       # Remove unused arches
       for d in $(cd arch/; ls); do
-        if [ -d "$buildArchDir/$d" ]; then continue; fi
-        if [ -d "$buildArchDir/arm64" ] && [ "$d" = arm ]; then continue; fi
+        if [ -d "$buildRoot/arch/$d" ]; then continue; fi
+        if [ -d "$buildRoot/arch/arm64" ] && [ "$d" = arm ]; then continue; fi
         rm -rf arch/$d
       done
 
@@ -496,6 +508,8 @@ lib.makeOverridable (
       fi
     '';
 
+    stripExclude = [ "lib/modules/${modDirVersion}/build/vmlinux" ];
+
     requiredSystemFeatures = [ "big-parallel" ];
 
     passthru = rec {
