From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartus-prime-lite: switch to `src = requireFile`
Date: Sun, 04 Oct 2026 12:58:59 +0000
Message-ID: <570140.patch.d648c63bf1b3@nixpkgs.nixlore.dev>
In-Reply-To: <570140@nixpkgs.nixlore.dev>
References: <570140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570140/commits/d648c63bf1b335132deaea31d9f6e5f5e9ef55c0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [download link][1] that was used as the main installer, and all
other `.qdz` download links, are now gated on the browser by a login
prompt, and we cannot use `fetchurl` for them. Hence, we have to swtich
to `requireFile`. Using `requireFile` for each of the individual files
can be tedious, so we switch to `src = requireFile` and require only the
`.tar` file containing all the files bundled together. This also allows
to remove the `cp`-to-`$TEMP` + `patchelf` code, since the `unpackPhase`
already copies all the files to the main build directory. The default
`unpackPhase` is now used since we set `buildPhase` instead of setting
`buildCommand`.

[1]: https://download.altera.com/akdlm/software/acdsinst/25.1std/1129/ib_installers/QuartusLiteSetup-25.1std.0.1129-linux.run
---
 .../by-name/qu/quartus-prime-lite/quartus.nix | 95 ++++++-------------
 1 file changed, 28 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index c87343591a8c..d9e42b3b1480 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -3,7 +3,7 @@
   lib,
   unstick,
   unzip,
-  fetchurl,
+  requireFile,
   withQuesta ? true,
   supportedDevices ? [
     "Arria II"
@@ -24,33 +24,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "quartus-prime-lite-unwrapped";
   version = "25.1std.0.1129";
-
-  nativeBuildInputs = [
-    unstick
-    # The devices' .qdz files are actually zip files, and without `unzip` here
-    # they are failed to be extracted because the installer tries to run its
-    # own `unzip` utility.
-    unzip
-  ];
-
-  buildCommand = ''
-    echo "setting up installer..."
-  ''
-  + lib.pipe finalAttrs.finalPackage.passthru.installers [
-    (lib.mapAttrsToList finalAttrs.finalPackage.passthru.download)
-    # NOTE that we don't have a choice but to `cp` the installers and not
-    # symlink them, because the installers lookup for `.qdz` files by looking
-    # at the directory of their real, symlink-resolved location. We can however
-    # symlink the `.qdz` files to `$TEMP`.
-    (map (installer: ''
-      # `$(cat $NIX_CC/nix-support/dynamic-linker) $src[0]` often segfaults, so cp + patchelf
-      cp ${installer} $TEMP/${installer.name}
-      chmod u+w,+x $TEMP/${installer.name}
-      patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $TEMP/${installer.name}
-    ''))
-    (lib.concatStringsSep "\n")
-  ]
-  + (
+  src =
     let
       availableDevices = lib.pipe finalAttrs.finalPackage.passthru.deviceIds [
         lib.attrNames
@@ -60,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
         (lib.subtractLists availableDevices)
         lib.naturalSort
       ];
+      name = "Quartus-lite-${finalAttrs.version}-linux.tar";
     in
     assert lib.assertMsg (unsupportedRequestedDevices == [ ]) ''
       Unsupported devices requested:
@@ -67,26 +42,34 @@ stdenv.mkDerivation (finalAttrs: {
       Supported devices are:
       ${lib.concatMapStringsSep "\n" (d: " - ${d}") availableDevices}
     '';
-    lib.pipe supportedDevices [
-      (map (name: finalAttrs.finalPackage.passthru.deviceIds.${name}))
-      (ids: lib.getAttrs ids finalAttrs.finalPackage.passthru.components)
-      (lib.mapAttrsToList (
-        id: hash: finalAttrs.finalPackage.passthru.download "${id}-${finalAttrs.version}.qdz" hash
-      ))
-      # See NOTE above `map` that iterates the installers.
-      (map (component: "ln -s ${component} $TEMP/${component.name}"))
-      (lib.concatStringsSep "\n")
-    ]
-  )
-  # New line preceding the below bash commands is required for the `echo` below
-  # to be in its own line.
-  + ''
+    requireFile {
+      inherit name;
+      url = "${finalAttrs.finalPackage.baseURL}/${finalAttrs.finalPackage.URLdir}/${name}";
+      hash = "sha256-FSFYsLRmML+ZrLNwd04SpniYIABRGdJ0tLj7XkPcx0k=";
+    };
+
+  # `src` is roughly 8.9GB, so sending it over to a remote builder and then
+  # downloading the result back doesn't make sense. Also building this
+  # derivation doesn't even consist of any compilation that can benefit from a
+  # remote builder's potentially faster performence.
+  preferLocalBuild = true;
 
+  nativeBuildInputs = [
+    unstick
+    # The devices' .qdz files are actually zip files, and without `unzip` here
+    # they are failed to be extracted because the installer tries to run its
+    # own `unzip` utility.
+    unzip
+  ];
+
+  buildPhase = ''
+    echo "setting up installer..."
+    patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) *.run
     echo "executing installer..."
     # "Could not load seccomp program: Invalid argument" might occur if unstick
     # itself is compiled for x86_64 instead of the non-x86 host. In that case,
     # override the input.
-    unstick $TEMP/${finalAttrs.finalPackage.passthru.mainInstaller} \
+    unstick ./${finalAttrs.finalPackage.passthru.mainInstaller} \
       --disable-components ${
         lib.concatStringsSep "," (
           disabledComponents
@@ -116,37 +99,15 @@ stdenv.mkDerivation (finalAttrs: {
       "MAX II/V" = "max";
       "MAX 10 FPGA" = "max10";
     };
-    components = {
-      "arria_lite" = "sha256-Epxvu1z7Z4vQWASIYEJAy5P7Meee114ZNVIAZnmTEH8=";
-      "cyclone" = "sha256-lKOYy61BHxY4OyonxADg6d7IGwckGX8zu0x6dpGB5Lo=";
-      "cyclone10lp" = "sha256-lurSlhCuE6i2ULKNFvlWNtk6rqdvVwREC607HbMSH2I=";
-      "cyclonev" = "sha256-1uSE/RsKR3hbyLzTGOQn1Ml5j5J26e+SmFI1hl9ry28=";
-      "max" = "sha256-jY/b906fJKgJOL3h5nWR5RQdvAJ3U9of6y4VopGo2z0=";
-      "max10" = "sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=";
-    };
-    installers = {
-      "QuartusLiteSetup-${finalAttrs.version}-linux.run" =
-        "sha256-UYQz7H3NYXJVYK9lM1P3pcMgzOnlKLInR7io3zZ0xOs=";
-    }
-    // lib.optionalAttrs withQuesta {
-      "QuestaSetup-${finalAttrs.version}-linux.run" =
-        "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
-    };
     mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
     # Make it a bit easier to override the download URL schema.
     baseURL = "https://downloads.intel.com/akdlm/software/acdsinst";
     # e.g. "23.1std.1.993" -> "23.1std/993"
-    URLdir = "${lib.versions.majorMinor finalAttrs.version}std/${lib.elemAt (lib.splitVersion finalAttrs.version) 4}/ib_installers";
-    download =
-      name: hash:
-      fetchurl {
-        inherit name hash;
-        url = "${finalAttrs.finalPackage.baseURL}/${finalAttrs.finalPackage.URLdir}/${name}";
-      };
+    URLdir = "${lib.versions.majorMinor finalAttrs.version}std/${lib.elemAt (lib.splitVersion finalAttrs.version) 4}/ib_tar";
   };
 
   meta = {
-    homepage = "https://fpgasoftware.intel.com";
+    homepage = "https://www.altera.com/downloads/fpga-development-tools/quartus-prime-lite-current";
     description = "FPGA design and simulation software";
     mainProgram = "quartus";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
