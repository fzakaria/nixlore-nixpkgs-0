From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/modules/installer/cd-dvd/iso-image: Make GRUB code more modular
Date: Tue, 15 Sep 2026 01:22:15 +0000
Message-ID: <563405.patch.0ca982b8b5eb@nixpkgs.nixlore.dev>
In-Reply-To: <563405@nixpkgs.nixlore.dev>
References: <563405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563405/commits/0ca982b8b5eb809f9601e7971b27cecb16426a2d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/iso-image.nix | 126 ++++++++++++-------
 1 file changed, 84 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index a664369dc95e..2c23dd429533 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -64,7 +64,8 @@ let
       )}
     '';
 
-  targetArch = if config.boot.loader.grub.forcei686 then "ia32" else pkgs.stdenv.hostPlatform.efiArch;
+  efiTargetArch =
+    if config.boot.loader.grub.forcei686 then "ia32" else pkgs.stdenv.hostPlatform.efiArch;
 
   # Timeout in syslinux is in units of 1/10 of a second.
   # null means max timeout (35996, just under 1h in 1/10 seconds)
@@ -75,7 +76,7 @@ let
   # Timeout in grub is in seconds.
   # null means max timeout (infinity)
   # 0 means disable timeout
-  grubEfiTimeout = if config.boot.loader.timeout == null then -1 else config.boot.loader.timeout;
+  grubTimeout = if config.boot.loader.timeout == null then -1 else config.boot.loader.timeout;
 
   optionsSubMenus = [
     {
@@ -216,21 +217,41 @@ let
     [ baseIsolinuxCfg ] ++ lib.optional config.boot.loader.grub.memtest86.enable isolinuxMemtest86Entry
   );
 
+  efiRoot = "/EFI/BOOT";
+
   refindBinary =
-    if targetArch == "x64" || targetArch == "aa64" then "refind_${targetArch}.efi" else null;
+    if efiTargetArch == "x64" || efiTargetArch == "aa64" then "refind_${efiTargetArch}.efi" else null;
 
   # Setup instructions for rEFInd.
   refind =
     if refindBinary != null then
       ''
         # Adds rEFInd to the ISO.
-        cp -v ${pkgs.refind}/share/refind/${refindBinary} $out/EFI/BOOT/
+        cp -v ${pkgs.refind}/share/refind/${refindBinary} $out/${efiRoot}
       ''
     else
-      "# No refind for ${targetArch}";
+      "# No refind for ${efiTargetArch}";
 
   grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
 
+  grubRoot = efiRoot;
+
+  grubInstallerMarker = "/EFI/nixos-installer-image";
+  grubConfigPath = "${grubRoot}/grub.cfg";
+
+  # Tiny config embedded into GRUB, that finds the main config file
+  # * "#" is not understood by GRUB at this point, produces errors on the console
+  grubEmbeddedCfg = pkgs.writers.writeText "grub-embedded.cfg" (
+    # Search the drive we're booting from using the marker file
+    ''
+      search --set=root --file ${grubInstallerMarker}
+    ''
+    # Switch to real config file
+    + ''
+      configfile ($root)/${grubConfigPath}
+    ''
+  );
+
   # Per-(sub)menu GRUB config snippet
   # * ''${loadFontsCalls} gets substituted via envsubst in a final step, because it
   #   requires running `find` on the configured theme path
@@ -241,8 +262,8 @@ let
     # Menu configuration
     #
 
-    # Search using a "marker file"
-    search --set=root --file /EFI/nixos-installer-image
+    # Search the drive we're booting from using the marker file
+    search --set=root --file ${grubInstallerMarker}
 
     insmod gfxterm
     insmod png
@@ -284,13 +305,13 @@ let
     if config.isoImage.grubTheme != null then
       ''
         # Sets theme.
-        set theme=($root)/EFI/BOOT/grub-theme/theme.txt
+        set theme=($root)/${grubRoot}/grub-theme/theme.txt
         # Load theme fonts
         ''${loadFontsCalls}
       ''
     else
       ''
-        if background_image ($root)/EFI/BOOT/efi-background.png; then
+        if background_image ($root)/${efiRoot}/efi-background.png; then
           # Black background means transparent background when there
           # is a background image set... This seems undocumented :(
           set color_normal=black/black
@@ -305,7 +326,7 @@ let
   + ''
 
     hiddenentry 'Text mode' --hotkey 't' {
-      loadfont ($root)/EFI/BOOT/unicode.pf2
+      loadfont ($root)/${grubRoot}/unicode.pf2
       set textmode=true
       terminal_output console
     }
@@ -324,10 +345,10 @@ let
   #    will get white-on-black console-like text on sub-menus. *sigh*
   grubFullCfg = pkgs.writers.writeText "grub-full.cfg" (
     ''
-      set timeout=${toString grubEfiTimeout}
+      set timeout=${toString grubTimeout}
 
       clear
-      # This message will only be viewable on the default (UEFI) console.
+      # This message will only be viewable on the default (i.e. UEFI) console.
       echo ""
       echo "Loading graphical boot menu..."
       echo ""
@@ -377,7 +398,7 @@ let
           # Force root to be the FAT partition
           # Otherwise it breaks rEFInd's boot
           search --set=root --no-floppy --fs-uuid 1234-5678
-          chainloader ($root)/EFI/BOOT/${refindBinary}
+          chainloader ($root)/${efiRoot}/${refindBinary}
         }
       fi
     ''
@@ -391,7 +412,7 @@ let
         fwsetup
         clear
         echo ""
-        echo "If you see this message, your EFI system doesn't support this feature."
+        echo "If you see this message, then your (i.e. EFI) system doesn't support this feature."
         echo ""
       }
       menuentry 'Shutdown' --class shutdown {
@@ -415,13 +436,15 @@ let
     "loopback"
     "chain"
     "halt"
-
+  ]
+  ++ lib.optionals config.isoImage.makeEfiBootable [
     # Allows rebooting into firmware setup interface
     "efifwsetup"
 
     # EFI Graphics Output Protocol
     "efi_gop"
-
+  ]
+  ++ [
     # User commands
     "ls"
 
@@ -449,38 +472,50 @@ let
     "png"
   ];
 
-  grubModulesOptional = [
+  grubModulesOptional = lib.optionals config.isoImage.makeEfiBootable [
     "efi_uga"
   ];
 
-  # The EFI boot image.
-  efiDir =
-    pkgs.runCommand "efi-directory"
+  # The GRUB (EFI) boot image.
+  grubDir =
+    let
+      grubBuildPkg = pkgs.buildPackages.grub2_efi;
+      grubHostPkg = grubPkgs.grub2_efi;
+      grubBootName = "BOOT${lib.toUpper efiTargetArch}.EFI";
+    in
+    pkgs.runCommand "grub-directory"
       {
         nativeBuildInputs = [
-          pkgs.buildPackages.grub2_efi
+          grubBuildPkg
           pkgs.buildPackages.gettext
         ];
         strictDeps = true;
       }
       (
         ''
-          mkdir -p $out/EFI/BOOT
+          echo "Checking embedded config: ${grubEmbeddedCfg}"
+          grub-script-check ${grubEmbeddedCfg} || (
+            cat --number ${grubEmbeddedCfg}
+            exit 1
+          )
+
+          mkdir -p $(dirname $out/${grubConfigPath})
           export loadFontsCalls="$(
             find ${config.isoImage.grubTheme} \
               -iname '*.pf2' \
-              -printf 'loadfont ($root)/EFI/BOOT/grub-theme/%P\n'
+              -printf 'loadfont ($root)/${grubRoot}/grub-theme/%P\n'
           )"
-          envsubst "\''${loadFontsCalls}" <${grubFullCfg} >$out/EFI/BOOT/grub.cfg
+          envsubst "\''${loadFontsCalls}" <${grubFullCfg} >$out/${grubConfigPath}
 
-          echo "Checking full config: $out/EFI/BOOT/grub.cfg"
-          grub-script-check $out/EFI/BOOT/grub.cfg || (
-            cat --number $out/EFI/BOOT/grub.cfg
+          echo "Checking full config: $out/${grubConfigPath}"
+          grub-script-check $out/${grubConfigPath} || (
+            cat --number $out/${grubConfigPath}
             exit 1
           )
 
           # Add a marker so GRUB can find the filesystem.
-          touch $out/EFI/nixos-installer-image
+          mkdir -p $(dirname $out/${grubInstallerMarker})
+          touch $out/${grubInstallerMarker}
 
           # ALWAYS required modules.
           MODULES=(${lib.strings.concatMapStringsSep " " lib.strings.escapeShellArg grubModulesRequired})
@@ -493,7 +528,7 @@ let
           # Modules that may or may not be available per-platform.
           echo "Adding additional modules:"
           for mod in ${lib.strings.concatStringsSep " " grubModulesOptional}; do
-            if [ -f ${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget}/$mod.mod ]; then
+            if [ -f ${grubHostPkg}/lib/grub/${grubHostPkg.grubTarget}/$mod.mod ]; then
               echo " - $mod"
               MODULES+=("$mod")
             fi
@@ -502,14 +537,15 @@ let
           # Make our own efi program, we can't rely on "grub-install" since it seems to
           # probe for devices, even with --skip-fs-probe.
           grub-mkimage \
-            --directory=${grubPkgs.grub2_efi}/lib/grub/${grubPkgs.grub2_efi.grubTarget} \
-            -o $out/EFI/BOOT/BOOT${lib.toUpper targetArch}.EFI \
-            -p /EFI/BOOT \
-            -O ${grubPkgs.grub2_efi.grubTarget} \
+            --directory=${grubHostPkg}/lib/grub/${grubHostPkg.grubTarget} \
+            -o $out/${grubRoot}/${grubBootName} \
+            -c ${grubEmbeddedCfg} \
+            -p ${grubRoot} \
+            -O ${grubHostPkg.grubTarget} \
             ''${MODULES[@]}
-          cp ${grubPkgs.grub2_efi}/share/grub/unicode.pf2 $out/EFI/BOOT/
+          cp ${grubHostPkg}/share/grub/unicode.pf2 $out/${grubRoot}
         ''
-        + refind
+        + lib.optionalString config.isoImage.makeEfiBootable refind
       );
 
   efiImg =
@@ -526,8 +562,8 @@ let
       #   dates (cp -p, touch, mcopy -m, faketime for label), IDs (mkfs.vfat -i)
       ''
         mkdir ./contents && cd ./contents
-        mkdir -p ./EFI/BOOT
-        cp -rp "${efiDir}"/EFI/BOOT/{grub.cfg,*.EFI,*.efi} ./EFI/BOOT
+        mkdir -p ./${efiRoot}
+        cp -rp "${grubDir}"/${efiRoot}/{grub.cfg,*.EFI,*.efi} ./${efiRoot}
 
         # Rewrite dates for everything in the FS
         find . -exec touch --date=2000-01-01 {} +
@@ -908,7 +944,9 @@ in
       grubPkgs.grub2
     ]
     ++ lib.optional (config.isoImage.makeBiosBootable) pkgs.syslinux;
-    system.extraDependencies = [ grubPkgs.grub2_efi ];
+    system.extraDependencies =
+      lib.optionals (lib.meta.availableOn grubPkgs.hostPlatform grubPkgs.grub2_efi)
+        [ grubPkgs.grub2_efi ];
 
     # In stage 1 of the boot, mount the CD as the root FS by label so
     # that we don't need to know its device.  We pass the label of the
@@ -1029,19 +1067,23 @@ in
           target = "/boot/efi.img";
         }
         {
-          source = "${efiDir}/EFI";
+          source = "${grubDir}/EFI";
           target = "/EFI";
         }
         {
           source = config.isoImage.efiSplashImage;
-          target = "/EFI/BOOT/efi-background.png";
+          target = "${efiRoot}/efi-background.png";
+        }
+        {
+          source = "${grubDir}/${grubInstallerMarker}";
+          target = grubInstallerMarker;
         }
       ]
       ++ lib.optionals (config.isoImage.makeEfiBootable && !config.boot.initrd.systemd.enable) [
         # http://www.supergrubdisk.org/wiki/Loopback.cfg
         # This feature will be removed, and thus is not supported by systemd initrd
         {
-          source = (pkgs.writeTextDir "grub/loopback.cfg" "source /EFI/BOOT/grub.cfg") + "/grub";
+          source = (pkgs.writeTextDir "grub/loopback.cfg" "source ${efiRoot}/grub.cfg") + "/grub";
           target = "/boot/grub";
         }
       ]
@@ -1054,7 +1096,7 @@ in
       ++ lib.optionals (config.isoImage.grubTheme != null) [
         {
           source = config.isoImage.grubTheme;
-          target = "/EFI/BOOT/grub-theme";
+          target = "${efiRoot}/grub-theme";
         }
       ];
 
