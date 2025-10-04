From: "Zain Kergaye" <zain4utah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Squash this, removed some bloat
Date: Sat, 04 Oct 2025 22:49:38 +0000
Message-ID: <448668.patch.d5478eda8255@nixpkgs.nixlore.dev>
In-Reply-To: <448668@nixpkgs.nixlore.dev>
References: <448668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448668/commits/d5478eda8255bb5ef102853a2bc71aa74ec50155
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qu/quartus-prime-lite-dark/package.nix    |   2 +-
 .../qu/quartus-prime-lite-dark/quartus.nix    | 137 ------------------
 2 files changed, 1 insertion(+), 138 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix

diff --git a/pkgs/by-name/qu/quartus-prime-lite-dark/package.nix b/pkgs/by-name/qu/quartus-prime-lite-dark/package.nix
index b712fc4f2de9..e527a381c4ca 100644
--- a/pkgs/by-name/qu/quartus-prime-lite-dark/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite-dark/package.nix
@@ -19,7 +19,7 @@
     "MAX II/V"
     "MAX 10 FPGA"
   ],
-  unwrapped ? callPackage ./quartus.nix { inherit unstick supportedDevices withQuesta; },
+  unwrapped ? callPackage ../quartus-prime-lite/quartus.nix { inherit unstick supportedDevices withQuesta; },
   extraProfile ? "",
 }:
 
diff --git a/pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix
deleted file mode 100644
index c6d750ea8d2e..000000000000
--- a/pkgs/by-name/qu/quartus-prime-lite-dark/quartus.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{
-  stdenv,
-  lib,
-  unstick,
-  fetchurl,
-  withQuesta ? true,
-  supportedDevices ? [
-    "Arria II"
-    "Cyclone V"
-    "Cyclone IV"
-    "Cyclone 10 LP"
-    "MAX II/V"
-    "MAX 10 FPGA"
-  ],
-}:
-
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
-  unsupportedDeviceIds = lib.filterAttrs (
-    name: value: !(lib.hasAttr name supportedDeviceIds)
-  ) deviceIds;
-
-  componentHashes = {
-    "arria_lite" = "sha256-ASvi9YX15b4XXabGjkuR5wl9wDwCijl8s750XTR/4XU=";
-    "cyclone" = "sha256-iNA4S5mssffgn29NUhibJk6iKnmJ+vG9LYY3W+nnqcI=";
-    "cyclone10lp" = "sha256-247yR2fm5A3LWRjePJU99z1NBYziV8WkPL05wHJ4Z1Q=";
-    "cyclonev" = "sha256-Fa1PQ3pp9iTPYQljeKGyxHIXHaSolJZR8vXVb3gEN7g=";
-    "max" = "sha256-lAA1CgSfAjfilLDhRzfU2OkzGAChk7TMFckeboMB4mI=";
-    "max10" = "sha256-edycBj0P3qwLN2YS//QpCHQeGOW8WM0RqTIWdGAkEv8=";
-  };
-
-  version = "24.1std.0.1077";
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
-        sha256 = "sha256-NFWT1VWcb3gun7GhpPbHzR3SIYBMpK40jESXS/vC5II=";
-      }
-    ]
-    ++ lib.optional withQuesta {
-      name = "QuestaSetup-${version}-linux.run";
-      sha256 = "sha256-4+Y34UiJwenlIp/XKzMs+2aYZt/Y6XmNmiYyXVmOQkc=";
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
-  pname = "quartus-prime-lite-unwrapped";
-
-  nativeBuildInputs = [ unstick ];
-
-  buildCommand =
-    let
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
-    in
-    ''
-      echo "setting up installer..."
-      ${lib.concatMapStringsSep "\n" copyInstaller installers}
-      ${lib.concatMapStringsSep "\n" copyComponent components}
-
-      echo "executing installer..."
-      # "Could not load seccomp program: Invalid argument" might occur if unstick
-      # itself is compiled for x86_64 instead of the non-x86 host. In that case,
-      # override the input.
-      unstick $TEMP/${(builtins.head installers).name} \
-        --disable-components ${lib.concatStringsSep "," disabledComponents} \
-        --mode unattended --installdir $out --accept_eula 1
-
-      echo "cleaning up..."
-      rm -r $out/uninstall $out/logs
-
-      # replace /proc pentium check with a true statement. this allows usage under emulation.
-      substituteInPlace $out/quartus/adm/qenv.sh \
-        --replace-fail 'grep sse /proc/cpuinfo > /dev/null 2>&1' ':'
-    '';
-
-  meta = with lib; {
-    homepage = "https://fpgasoftware.intel.com";
-    description = "FPGA design and simulation software";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [
-      zainkergaye
-    ];
-  };
-}
