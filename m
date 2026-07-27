From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] quartus-prime-lite.unwrapped: save space with .qdz symlinks
Date: Mon, 27 Jul 2026 14:35:15 +0000
Message-ID: <546323.patch.21afb11b090a@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323/commits/21afb11b090aa71207dfb1a39286e658a7c44992
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some reason, with `.qdz` files being symlinks, our `unzip` utility
is needed. Otherwise, the build log shows errors like this:

```
Error copying file from /build/arria_lite-25.1std.0.1129.qdz/arria_lite-25.1std.0.1129.qdz to /nix/store/ksrxnhim0pgdny1dnqrjhdl5imvvvyhd-quartus-prime-lite-unwrapped-25.1std.0.1129/arria_lite-25.1std.0.1129.qdz:
/build/arria_lite-25.1std.0.1129.qdz/arria_lite-25.1std.0.1129.qdz does not exist
```
---
 pkgs/by-name/qu/quartus-prime-lite/quartus.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 8970111d6a31..00404e90ef80 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   unstick,
+  unzip,
   fetchurl,
   withQuesta ? true,
   supportedDevices ? [
@@ -24,13 +25,23 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "quartus-prime-lite-unwrapped";
   version = "25.1std.0.1129";
 
-  nativeBuildInputs = [ unstick ];
+  nativeBuildInputs = [
+    unstick
+    # The devices' .qdz files are actually zip files, and without `unzip` here
+    # they are failed to be extracted because the installer tries to run its
+    # own `unzip` utility.
+    unzip
+  ];
 
   buildCommand = ''
     echo "setting up installer..."
   ''
   + lib.pipe finalAttrs.finalPackage.passthru.installers [
     (lib.mapAttrsToList finalAttrs.finalPackage.passthru.download)
+    # NOTE that we don't have a choice but to `cp` the installers and not
+    # symlink them, because the installers lookup for `.qdz` files by looking
+    # at the directory of their real, symlink-resolved location. We can however
+    # symlink the `.qdz` files to `$TEMP`.
     (map (installer: ''
       # `$(cat $NIX_CC/nix-support/dynamic-linker) $src[0]` often segfaults, so cp + patchelf
       cp ${installer} $TEMP/${installer.name}
@@ -62,7 +73,8 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.mapAttrsToList (
         id: hash: finalAttrs.finalPackage.passthru.download "${id}-${finalAttrs.version}.qdz" hash
       ))
-      (map (component: "cp ${component} $TEMP/${component.name}"))
+      # See NOTE above `map` that iterates the installers.
+      (map (component: "ln -s ${component} $TEMP/${component.name}"))
       (lib.concatStringsSep "\n")
     ]
   )
