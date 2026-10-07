From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] linux: move `installkernel` script wiring to `installFlags`
Date: Wed, 07 Oct 2026 01:38:29 +0000
Message-ID: <571141.patch.30e05543b6be@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/30e05543b6bebd6db54d2861c9231a8dc3604d94
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/build.nix | 108 +++++++++++-------------
 1 file changed, 51 insertions(+), 57 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 99e90f5084b0..234d78931581 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -230,6 +230,57 @@ lib.makeOverridable (
 
     installFlags = [
       "INSTALL_PATH=${placeholder "out"}"
+
+      # All we really need to do here is copy the final image and System.map to $out,
+      # and use the kernel's modules_install, firmware_install, dtbs_install, etc. targets
+      # for the rest. Easy, right?
+      #
+      # Unfortunately for us, the obvious way of getting the built image path,
+      # make -s image_name, does not work correctly, because some architectures
+      # (*cough* aarch64 *cough*) change KBUILD_IMAGE on the fly in their install targets,
+      # so we end up attempting to install the thing we didn't actually build.
+      #
+      # Thankfully, there's a way out that doesn't involve just hardcoding everything.
+      #
+      # The kernel has an install target, which runs a pretty simple shell script
+      # (located at scripts/install.sh or arch/$arch/boot/install.sh, depending on
+      # which kernel version you're looking at) that tries to do something sensible.
+      #
+      # (it would be great to hijack this script immediately, as it has all the
+      #   information we need passed to it and we don't need it to try and be smart,
+      #   but unfortunately, the exact location of the scripts differs between kernel
+      #   versions, and they're seemingly not considered to be public API at all)
+      #
+      # One of the ways it tries to discover what "something sensible" actually is
+      # is by delegating to what's supposed to be a user-provided install script
+      # located at ~/bin/installkernel.
+      #
+      # (the other options are:
+      #   - a distribution-specific script at /sbin/installkernel,
+      #        which we can't really create in the sandbox easily
+      #   - an architecture-specific script at arch/$arch/boot/install.sh,
+      #        which attempts to guess _something_ and usually guesses very wrong)
+      #
+      # More specifically, the install script exec's into ~/bin/installkernel, if one
+      # exists, with the following arguments:
+      #
+      # $1: $KERNELRELEASE - full kernel version string
+      # $2: $KBUILD_IMAGE - the final image path
+      # $3: System.map - path to System.map file, seemingly hardcoded everywhere
+      # $4: $INSTALL_PATH - path to the destination directory as specified in installFlags
+      #
+      # $2 is exactly what we want, so hijack the script and use the knowledge given to it
+      # by the makefile overlords for our own nefarious ends.
+      #
+      # Note that the makefiles specifically look in ~/bin/installkernel, and
+      # writeShellScriptBin writes the script to <store path>/bin/installkernel,
+      # so HOME needs to be set to just the store path.
+      #
+      # FIXME: figure out a less roundabout way of doing this.
+      "HOME=${buildPackages.writeShellScriptBin "installkernel" ''
+        cp -av $2 $4
+        cp -av $3 $4
+      ''}"
     ]
     ++ (optional isModular "INSTALL_MOD_PATH=${placeholder "modules"}")
     ++ optionals buildDTBs [
@@ -426,63 +477,6 @@ lib.makeOverridable (
       find -empty -type d -delete
     '';
 
-    preInstall =
-      let
-        # All we really need to do here is copy the final image and System.map to $out,
-        # and use the kernel's modules_install, firmware_install, dtbs_install, etc. targets
-        # for the rest. Easy, right?
-        #
-        # Unfortunately for us, the obvious way of getting the built image path,
-        # make -s image_name, does not work correctly, because some architectures
-        # (*cough* aarch64 *cough*) change KBUILD_IMAGE on the fly in their install targets,
-        # so we end up attempting to install the thing we didn't actually build.
-        #
-        # Thankfully, there's a way out that doesn't involve just hardcoding everything.
-        #
-        # The kernel has an install target, which runs a pretty simple shell script
-        # (located at scripts/install.sh or arch/$arch/boot/install.sh, depending on
-        # which kernel version you're looking at) that tries to do something sensible.
-        #
-        # (it would be great to hijack this script immediately, as it has all the
-        #   information we need passed to it and we don't need it to try and be smart,
-        #   but unfortunately, the exact location of the scripts differs between kernel
-        #   versions, and they're seemingly not considered to be public API at all)
-        #
-        # One of the ways it tries to discover what "something sensible" actually is
-        # is by delegating to what's supposed to be a user-provided install script
-        # located at ~/bin/installkernel.
-        #
-        # (the other options are:
-        #   - a distribution-specific script at /sbin/installkernel,
-        #        which we can't really create in the sandbox easily
-        #   - an architecture-specific script at arch/$arch/boot/install.sh,
-        #        which attempts to guess _something_ and usually guesses very wrong)
-        #
-        # More specifically, the install script exec's into ~/bin/installkernel, if one
-        # exists, with the following arguments:
-        #
-        # $1: $KERNELRELEASE - full kernel version string
-        # $2: $KBUILD_IMAGE - the final image path
-        # $3: System.map - path to System.map file, seemingly hardcoded everywhere
-        # $4: $INSTALL_PATH - path to the destination directory as specified in installFlags
-        #
-        # $2 is exactly what we want, so hijack the script and use the knowledge given to it
-        # by the makefile overlords for our own nefarious ends.
-        #
-        # Note that the makefiles specifically look in ~/bin/installkernel, and
-        # writeShellScriptBin writes the script to <store path>/bin/installkernel,
-        # so HOME needs to be set to just the store path.
-        #
-        # FIXME: figure out a less roundabout way of doing this.
-        installkernel = buildPackages.writeShellScriptBin "installkernel" ''
-          cp -av $2 $4
-          cp -av $3 $4
-        '';
-      in
-      ''
-        export HOME=${installkernel}
-      '';
-
     preFixup = ''
       if [ -z "''${dontStrip-}" -a -e $out/vmlinux ]; then
         $STRIP -v -S -p $out/vmlinux
