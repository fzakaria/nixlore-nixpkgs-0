From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] quartus-prime-lite.unwrapped: rewrite using exposed passthru attributes
Date: Mon, 27 Jul 2026 14:35:14 +0000
Message-ID: <546323.patch.836db63aa358@nixpkgs.nixlore.dev>
In-Reply-To: <546323@nixpkgs.nixlore.dev>
References: <546323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546323/commits/836db63aa358083c1726faa3ccb7cd3165e001ec
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff in derivations was tested using [`nix-diff`][1], and consists
of just a few `cp` commands taking a different order, and a 1-2 less
empty lines.

Also, simplify devices support assertion.

[1]: https://github.com/Mic92/nix-diff-rs
---
 .../by-name/qu/quartus-prime-lite/quartus.nix | 207 +++++++++---------
 1 file changed, 106 insertions(+), 101 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index 01131c4c1252..8970111d6a31 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -12,118 +12,123 @@
     "MAX II/V"
     "MAX 10 FPGA"
   ],
+  # leaves enabled: quartus, devinfo
+  disabledComponents ? [
+    "quartus_help"
+    "quartus_update"
+    "questa_fe"
+  ],
 }:
 
-let
-  deviceIds = {
-    "Arria II" = "arria_lite";
-    "Cyclone V" = "cyclonev";
-    "Cyclone IV" = "cyclone";
-    "Cyclone 10 LP" = "cyclone10lp";
-    "MAX II/V" = "max";
-    "MAX 10 FPGA" = "max10";
-  };
-
-  supportedDeviceIds =
-    assert lib.assertMsg (lib.all (
-      name: lib.hasAttr name deviceIds
-    ) supportedDevices) "Supported devices are: ${lib.concatStringsSep ", " (lib.attrNames deviceIds)}";
-    lib.listToAttrs (
-      map (name: {
-        inherit name;
-        value = deviceIds.${name};
-      }) supportedDevices
-    );
-
-  unsupportedDeviceIds = lib.removeAttrs deviceIds (lib.attrNames supportedDeviceIds);
-
-  componentHashes = {
-    "arria_lite" = "sha256-Epxvu1z7Z4vQWASIYEJAy5P7Meee114ZNVIAZnmTEH8=";
-    "cyclone" = "sha256-lKOYy61BHxY4OyonxADg6d7IGwckGX8zu0x6dpGB5Lo=";
-    "cyclone10lp" = "sha256-lurSlhCuE6i2ULKNFvlWNtk6rqdvVwREC607HbMSH2I=";
-    "cyclonev" = "sha256-1uSE/RsKR3hbyLzTGOQn1Ml5j5J26e+SmFI1hl9ry28=";
-    "max" = "sha256-jY/b906fJKgJOL3h5nWR5RQdvAJ3U9of6y4VopGo2z0=";
-    "max10" = "sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=";
-  };
-
-  version = "25.1std.0.1129";
-
-  download =
-    { name, sha256 }:
-    fetchurl {
-      inherit name sha256;
-      # e.g. "23.1std.1.993" -> "23.1std/993"
-      url = "https://downloads.intel.com/akdlm/software/acdsinst/${lib.versions.majorMinor version}std/${lib.elemAt (lib.splitVersion version) 4}/ib_installers/${name}";
-    };
-
-  installers = map download (
-    [
-      {
-        name = "QuartusLiteSetup-${version}-linux.run";
-        sha256 = "sha256-UYQz7H3NYXJVYK9lM1P3pcMgzOnlKLInR7io3zZ0xOs=";
-      }
-    ]
-    ++ lib.optional withQuesta {
-      name = "QuestaSetup-${version}-linux.run";
-      sha256 = "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
-    }
-  );
-  components = map (
-    id:
-    download {
-      name = "${id}-${version}.qdz";
-      sha256 = lib.getAttr id componentHashes;
-    }
-  ) (lib.attrValues supportedDeviceIds);
-
-in
-stdenv.mkDerivation {
-  inherit version;
+stdenv.mkDerivation (finalAttrs: {
   pname = "quartus-prime-lite-unwrapped";
+  version = "25.1std.0.1129";
 
   nativeBuildInputs = [ unstick ];
 
-  buildCommand =
+  buildCommand = ''
+    echo "setting up installer..."
+  ''
+  + lib.pipe finalAttrs.finalPackage.passthru.installers [
+    (lib.mapAttrsToList finalAttrs.finalPackage.passthru.download)
+    (map (installer: ''
+      # `$(cat $NIX_CC/nix-support/dynamic-linker) $src[0]` often segfaults, so cp + patchelf
+      cp ${installer} $TEMP/${installer.name}
+      chmod u+w,+x $TEMP/${installer.name}
+      patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $TEMP/${installer.name}
+    ''))
+    (lib.concatStringsSep "\n")
+  ]
+  + (
     let
-      copyInstaller = installer: ''
-        # `$(cat $NIX_CC/nix-support/dynamic-linker) $src[0]` often segfaults, so cp + patchelf
-        cp ${installer} $TEMP/${installer.name}
-        chmod u+w,+x $TEMP/${installer.name}
-        patchelf --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) $TEMP/${installer.name}
-      '';
-      copyComponent = component: "cp ${component} $TEMP/${component.name}";
-      # leaves enabled: quartus, devinfo
-      disabledComponents = [
-        "quartus_help"
-        "quartus_update"
-        "questa_fe"
-      ]
-      ++ (lib.optional (!withQuesta) "questa_fse")
-      ++ (lib.attrValues unsupportedDeviceIds);
+      availableDevices = lib.pipe finalAttrs.finalPackage.passthru.deviceIds [
+        lib.attrNames
+        lib.naturalSort
+      ];
+      unsupportedRequestedDevices = lib.pipe supportedDevices [
+        (lib.subtractLists availableDevices)
+        lib.naturalSort
+      ];
     in
-    ''
-      echo "setting up installer..."
-      ${lib.concatMapStringsSep "\n" copyInstaller installers}
-      ${lib.concatMapStringsSep "\n" copyComponent components}
+    assert lib.assertMsg (unsupportedRequestedDevices == [ ]) ''
+      Unsupported devices requested:
+      ${lib.concatMapStringsSep "\n" (d: " - ${d}") unsupportedRequestedDevices}
+      Supported devices are:
+      ${lib.concatMapStringsSep "\n" (d: " - ${d}") availableDevices}
+    '';
+    lib.pipe supportedDevices [
+      (map (name: finalAttrs.finalPackage.passthru.deviceIds.${name}))
+      (ids: lib.getAttrs ids finalAttrs.finalPackage.passthru.components)
+      (lib.mapAttrsToList (
+        id: hash: finalAttrs.finalPackage.passthru.download "${id}-${finalAttrs.version}.qdz" hash
+      ))
+      (map (component: "cp ${component} $TEMP/${component.name}"))
+      (lib.concatStringsSep "\n")
+    ]
+  )
+  # New line preceding the below bash commands is required for the `echo` below
+  # to be in its own line.
+  + ''
 
-      echo "executing installer..."
-      # "Could not load seccomp program: Invalid argument" might occur if unstick
-      # itself is compiled for x86_64 instead of the non-x86 host. In that case,
-      # override the input.
-      unstick $TEMP/${(builtins.head installers).name} \
-        --disable-components ${lib.concatStringsSep "," disabledComponents} \
-        --mode unattended --installdir $out --accept_eula 1
+    echo "executing installer..."
+    # "Could not load seccomp program: Invalid argument" might occur if unstick
+    # itself is compiled for x86_64 instead of the non-x86 host. In that case,
+    # override the input.
+    unstick $TEMP/${finalAttrs.finalPackage.passthru.mainInstaller} \
+      --disable-components ${
+        lib.concatStringsSep "," (
+          disabledComponents
+          ++ lib.optional (!withQuesta) "questa_fse"
+          ++ lib.attrValues (lib.removeAttrs finalAttrs.finalPackage.passthru.deviceIds supportedDevices)
+        )
+      } \
+      --mode unattended --installdir $out --accept_eula 1
 
-      echo "installer log:"
-      cat "$out/logs/quartus-${version}-linux-install.log"
+    echo "installer log:"
+    cat "$out/logs/quartus-${finalAttrs.version}-linux-install.log"
 
-      echo "cleaning up..."
-      rm -r $out/uninstall $out/logs
+    echo "cleaning up..."
+    rm -r $out/uninstall $out/logs
 
-      # replace /proc pentium check with a true statement. this allows usage under emulation.
-      substituteInPlace $out/quartus/adm/qenv.sh \
-        --replace-fail 'grep sse /proc/cpuinfo > /dev/null 2>&1' ':'
-    '';
+    # replace /proc pentium check with a true statement. this allows usage under emulation.
+    substituteInPlace $out/quartus/adm/qenv.sh \
+      --replace-fail 'grep sse /proc/cpuinfo > /dev/null 2>&1' ':'
+  '';
+
+  passthru = {
+    deviceIds = {
+      "Arria II" = "arria_lite";
+      "Cyclone V" = "cyclonev";
+      "Cyclone IV" = "cyclone";
+      "Cyclone 10 LP" = "cyclone10lp";
+      "MAX II/V" = "max";
+      "MAX 10 FPGA" = "max10";
+    };
+    components = {
+      "arria_lite" = "sha256-Epxvu1z7Z4vQWASIYEJAy5P7Meee114ZNVIAZnmTEH8=";
+      "cyclone" = "sha256-lKOYy61BHxY4OyonxADg6d7IGwckGX8zu0x6dpGB5Lo=";
+      "cyclone10lp" = "sha256-lurSlhCuE6i2ULKNFvlWNtk6rqdvVwREC607HbMSH2I=";
+      "cyclonev" = "sha256-1uSE/RsKR3hbyLzTGOQn1Ml5j5J26e+SmFI1hl9ry28=";
+      "max" = "sha256-jY/b906fJKgJOL3h5nWR5RQdvAJ3U9of6y4VopGo2z0=";
+      "max10" = "sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=";
+    };
+    installers = {
+      "QuartusLiteSetup-${finalAttrs.version}-linux.run" =
+        "sha256-UYQz7H3NYXJVYK9lM1P3pcMgzOnlKLInR7io3zZ0xOs=";
+    }
+    // lib.optionalAttrs withQuesta {
+      "QuestaSetup-${finalAttrs.version}-linux.run" =
+        "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
+    };
+    mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
+    download =
+      name: hash:
+      fetchurl {
+        inherit name hash;
+        # e.g. "23.1std.1.993" -> "23.1std/993"
+        url = "https://downloads.intel.com/akdlm/software/acdsinst/${lib.versions.majorMinor finalAttrs.version}std/${lib.elemAt (lib.splitVersion finalAttrs.version) 4}/ib_installers/${name}";
+      };
+  };
 
   meta = {
     homepage = "https://fpgasoftware.intel.com";
@@ -139,4 +144,4 @@ stdenv.mkDerivation {
       doronbehar
     ];
   };
-}
+})
