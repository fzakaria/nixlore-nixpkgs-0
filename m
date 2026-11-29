From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/make-disk-image: use buildPackages for image-building tools
Date: Sun, 29 Nov 2026 16:49:52 +0000
Message-ID: <595117.patch.2005b3774fb7@nixpkgs.nixlore.dev>
In-Reply-To: <595117@nixpkgs.nixlore.dev>
References: <595117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595117/commits/2005b3774fb755fb13ce3c874204ec9261379482
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix | 43 +++++++++++++++++++++++++++--------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..4eb9520bed19 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -139,7 +139,7 @@
   touchEFIVars ? false,
 
   # OVMF firmware derivation
-  OVMF ? pkgs.OVMF.fd,
+  OVMF ? pkgs.buildPackages.OVMF.fd,
 
   # EFI firmware
   efiFirmware ? OVMF.firmware,
@@ -245,6 +245,25 @@ assert (
     attrs: ((attrs.user or null) == null) == ((attrs.group or null) == null)
   ) contents) "Contents of the disk image should set none of {user, group} or both at the same time."
 );
+assert (
+  lib.assertMsg pkgs.stdenv.buildPlatform.isLinux "make-disk-image requires a Linux buildPlatform, got ${pkgs.stdenv.buildPlatform.system}."
+);
+assert (
+  lib.assertMsg
+    (
+      (installBootLoader || lib.any (attrs: (attrs.user or null) != null) contents)
+      -> pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform
+    )
+    "make-disk-image cannot execute target binaries (installBootLoader or contents with user/group) when buildPlatform (${pkgs.stdenv.buildPlatform.config}) cannot execute hostPlatform (${pkgs.stdenv.hostPlatform.config})."
+);
+assert (
+  lib.assertMsg (
+    touchEFIVars
+    ->
+      pkgs.stdenv.buildPlatform.parsed.cpu == pkgs.stdenv.hostPlatform.parsed.cpu
+      && (OVMF ? stdenv -> OVMF.stdenv.hostPlatform.parsed.cpu == pkgs.stdenv.buildPlatform.parsed.cpu)
+  ) "touchEFIVars requires buildPlatform, hostPlatform, and OVMF to have the same CPU architecture."
+);
 
 let
   format' = format;
@@ -375,10 +394,12 @@ let
 
   useEFIBoot = touchEFIVars;
 
+  buildPkgs = pkgs.buildPackages;
+
   nixpkgs = lib.cleanSource pkgs.path;
 
   # FIXME: merge with channel.nix / make-channel.nix.
-  channelSources = pkgs.runCommand "nixos-${config.system.nixos.version}" { } ''
+  channelSources = buildPkgs.runCommand "nixos-${config.system.nixos.version}" { } ''
     mkdir -p $out
     cp -prd ${nixpkgs.outPath} $out/nixos
     chmod -R u+w $out/nixos
@@ -390,14 +411,14 @@ let
   '';
 
   binPath = lib.makeBinPath (
-    with pkgs;
+    with buildPkgs;
     [
       rsync
       util-linux
       parted
       e2fsprogs
       lkl
-      config.system.build.nixos-install
+      nixos-install
       nixos-enter
       nix
       systemdMinimal
@@ -419,7 +440,7 @@ let
 
   additionalPaths' = lib.subtractLists basePaths additionalPaths;
 
-  closureInfo = pkgs.closureInfo {
+  closureInfo = buildPkgs.closureInfo {
     rootPaths = basePaths ++ additionalPaths';
   };
 
@@ -640,7 +661,7 @@ let
         ''
       else
         ''
-          ${pkgs.qemu-utils}/bin/qemu-img convert -f raw -O ${format} ${compress} $diskImage $out/${filename}
+          ${buildPkgs.qemu-utils}/bin/qemu-img convert -f raw -O ${format} ${compress} $diskImage $out/${filename}
         ''
     }
     diskImage=$out/${filename}
@@ -657,11 +678,11 @@ let
     echo "file ${format}-image $out/${filename}" >> $out/nix-support/hydra-build-products
   '';
 
-  buildImage = pkgs.vmTools.runInLinuxVM (
-    pkgs.runCommand name
+  buildImage = buildPkgs.vmTools.runInLinuxVM (
+    buildPkgs.runCommand name
       {
         preVM = prepareImage + lib.optionalString touchEFIVars createEFIVars;
-        buildInputs = with pkgs; [
+        buildInputs = with buildPkgs; [
           util-linux
           e2fsprogs
           dosfstools
@@ -794,6 +815,8 @@ let
   );
 in
 if onlyNixStore then
-  pkgs.runCommand name { } (prepareImage + moveOrConvertImage + createHydraBuildProducts + postVM)
+  buildPkgs.runCommand name { } (
+    prepareImage + moveOrConvertImage + createHydraBuildProducts + postVM
+  )
 else
   buildImage
