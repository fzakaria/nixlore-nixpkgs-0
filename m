From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] quartus-prime-lite: use `variant` override for future lite/standard/pro
Date: Mon, 19 Oct 2026 13:01:27 +0000
Message-ID: <575988.patch.f07731105f23@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988/commits/f07731105f23a52bb946e11121d9d470a5ceaad8
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/qu/quartus-prime-lite/package.nix |  92 +++++++-------
 .../by-name/qu/quartus-prime-lite/quartus.nix | 118 ++++++++++--------
 2 files changed, 112 insertions(+), 98 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 215edcb0d39b..249c0d92a902 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -10,6 +10,7 @@
   unstick,
   libfaketime,
   pkgsi686Linux,
+  variant ? "lite",
   withQuesta ? true,
   supportedDevices ? [
     "Arria II"
@@ -23,6 +24,7 @@
     inherit
       unstick
       supportedDevices
+      variant
       withQuesta
       ;
   },
@@ -31,7 +33,7 @@
 
 let
   desktopItem = makeDesktopItem {
-    name = "quartus-prime-lite";
+    name = "quartus-prime-${variant}";
     exec = "quartus";
     icon = "quartus";
     desktopName = "Quartus";
@@ -55,7 +57,7 @@ let
 in
 # I think questa_fse/linux/vlm checksums itself, so use FHSUserEnv instead of `patchelf`
 buildFHSEnv (finalAttrs: {
-  pname = "quartus-prime-lite"; # wrapped
+  pname = "quartus-prime-${variant}"; # wrapped
   inherit (unwrapped) version;
 
   targetPkgs =
@@ -141,7 +143,7 @@ buildFHSEnv (finalAttrs: {
       "${unwrapped}"/questa_fse/linux_x86_64/lmutil
     )
 
-    wrapper=$out/bin/quartus-prime-lite
+    wrapper=$out/bin/quartus-prime-${variant}
     progs_wrapped=()
     for prog in ''${progs_to_wrap[@]}; do
         relname="''${prog#"${unwrapped}/"}"
@@ -224,51 +226,55 @@ buildFHSEnv (finalAttrs: {
 
   passthru = {
     inherit unwrapped;
-    tests = {
-      buildSof =
-        runCommand "quartus-prime-lite-test-build-sof"
-          {
-            nativeBuildInputs = [ finalAttrs.finalPackage ];
-            env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
-          }
-          ''
-            cat >mydesign.vhd <<EOF
-            library ieee;
-            use ieee.std_logic_1164.all;
+    tests =
+      {
+        lite = {
+          buildSof =
+            runCommand "quartus-prime-lite-test-build-sof"
+              {
+                nativeBuildInputs = [ finalAttrs.finalPackage ];
+                env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
+              }
+              ''
+                cat >mydesign.vhd <<EOF
+                library ieee;
+                use ieee.std_logic_1164.all;
 
-            entity mydesign is
-            port (
-                in_0: in std_logic;
-                in_1: in std_logic;
-                out_1: out std_logic
-            );
-            end mydesign;
+                entity mydesign is
+                port (
+                    in_0: in std_logic;
+                    in_1: in std_logic;
+                    out_1: out std_logic
+                );
+                end mydesign;
 
-            architecture dataflow of mydesign is
-            begin
-                out_1 <= in_0 and in_1;
-            end dataflow;
-            EOF
+                architecture dataflow of mydesign is
+                begin
+                    out_1 <= in_0 and in_1;
+                end dataflow;
+                EOF
 
-            quartus_sh --flow compile mydesign
+                quartus_sh --flow compile mydesign
 
-            if ! [ -f mydesign.sof ]; then
-                echo "error: failed to produce mydesign.sof" >&2
-                exit 1
-            fi
+                if ! [ -f mydesign.sof ]; then
+                    echo "error: failed to produce mydesign.sof" >&2
+                    exit 1
+                fi
 
-            sha1sum mydesign.sof > "$out"
-          '';
-      questaEncryptedModel =
-        runCommand "quartus-prime-lite-test-questa-encrypted-model"
-          {
-            env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
-          }
-          ''
-            "${finalAttrs.finalPackage}/bin/vlog" "${finalAttrs.passthru.unwrapped}/questa_fse/intel/verilog/src/arriav_atoms_ncrypt.v"
-            touch "$out"
-          '';
-    };
+                sha1sum mydesign.sof > "$out"
+              '';
+          questaEncryptedModel =
+            runCommand "quartus-prime-lite-test-questa-encrypted-model"
+              {
+                env.NIXPKGS_QUARTUS_REPRODUCIBLE_BUILD = "1";
+              }
+              ''
+                "${finalAttrs.finalPackage}/bin/vlog" "${finalAttrs.passthru.unwrapped}/questa_fse/intel/verilog/src/arriav_atoms_ncrypt.v"
+                touch "$out"
+              '';
+        };
+      }
+      .${variant};
   };
 
   inherit (unwrapped) meta;
diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index ccc52a0283d3..ab214aeccb28 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -4,6 +4,7 @@
   unstick,
   unzip,
   fetchurl,
+  variant,
   withQuesta ? true,
   supportedDevices ? [
     "Arria II"
@@ -22,8 +23,8 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "quartus-prime-lite-unwrapped";
-  version = "25.1std.0.1129";
+  pname = "quartus-prime-${variant}-unwrapped";
+  version = finalAttrs.passthru.version';
 
   nativeBuildInputs = [
     unstick
@@ -109,63 +110,70 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'grep sse /proc/cpuinfo > /dev/null 2>&1' ':'
   '';
 
-  passthru = {
-    deviceIds = {
-      "Arria II" = "arria_lite";
-      "Cyclone V" = "cyclonev";
-      "Cyclone IV" = "cyclone";
-      "Cyclone 10 LP" = "cyclone10lp";
-      "MAX II/V" = "max";
-      "MAX 10 FPGA" = "max10";
-    };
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
+  passthru =
+    {
+      lite = {
+        version' = "25.1std.0.1129";
+        deviceIds = {
+          "Arria II" = "arria_lite";
+          "Cyclone V" = "cyclonev";
+          "Cyclone IV" = "cyclone";
+          "Cyclone 10 LP" = "cyclone10lp";
+          "MAX II/V" = "max";
+          "MAX 10 FPGA" = "max10";
+        };
+        components = {
+          "arria_lite" = "sha256-Epxvu1z7Z4vQWASIYEJAy5P7Meee114ZNVIAZnmTEH8=";
+          "cyclone" = "sha256-lKOYy61BHxY4OyonxADg6d7IGwckGX8zu0x6dpGB5Lo=";
+          "cyclone10lp" = "sha256-lurSlhCuE6i2ULKNFvlWNtk6rqdvVwREC607HbMSH2I=";
+          "cyclonev" = "sha256-1uSE/RsKR3hbyLzTGOQn1Ml5j5J26e+SmFI1hl9ry28=";
+          "max" = "sha256-jY/b906fJKgJOL3h5nWR5RQdvAJ3U9of6y4VopGo2z0=";
+          "max10" = "sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=";
+        };
+        installers = {
+          "QuartusLiteSetup-${finalAttrs.version}-linux.run" =
+            "sha256-UYQz7H3NYXJVYK9lM1P3pcMgzOnlKLInR7io3zZ0xOs=";
+        }
+        // lib.optionalAttrs withQuesta {
+          "QuestaSetup-${finalAttrs.version}-linux.run" =
+            "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
+        };
+        installerParts = { };
+        mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
+      };
     }
-    // lib.optionalAttrs withQuesta {
-      "QuestaSetup-${finalAttrs.version}-linux.run" =
-        "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
+    .${variant}
+    // {
+      # Make it a bit easier to override the download URL schema.
+      baseURL = "https://download.altera.com/akdlm/software/acdsinst";
+      # e.g.
+      # "23.1std.1.993" -> "23.1std.1/993"
+      # "24.1std.0.1077" -> "24.1std/1077"
+      # "26.1.1.130" -> "26.1.1/130"
+      # "26.1.0.110" -> "26.1/110"
+      URLdir =
+        let
+          split = lib.splitString "." finalAttrs.version;
+          patch = builtins.elemAt split 2;
+          shortVer = builtins.concatStringsSep "." (
+            (lib.take 2 split) ++ (lib.optional (patch != "0") patch)
+          );
+        in
+        "${shortVer}/${builtins.elemAt split 3}/ib_installers";
+      download =
+        name: hash:
+        fetchurl {
+          inherit name hash;
+          url = "${finalAttrs.finalPackage.baseURL}/${finalAttrs.finalPackage.URLdir}/${name}";
+          curlOptsList = [
+            "--user-agent"
+            "Alterabot/1.0"
+          ];
+        };
     };
-    installerParts = { };
-    mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
-    # Make it a bit easier to override the download URL schema.
-    baseURL = "https://download.altera.com/akdlm/software/acdsinst";
-    # e.g.
-    # "23.1std.1.993" -> "23.1std.1/993"
-    # "24.1std.0.1077" -> "24.1std/1077"
-    # "26.1.1.130" -> "26.1.1/130"
-    # "26.1.0.110" -> "26.1/110"
-    URLdir =
-      let
-        split = lib.splitString "." finalAttrs.version;
-        patch = builtins.elemAt split 2;
-        shortVer = builtins.concatStringsSep "." (
-          (lib.take 2 split) ++ (lib.optional (patch != "0") patch)
-        );
-      in
-      "${shortVer}/${builtins.elemAt split 3}/ib_installers";
-    download =
-      name: hash:
-      fetchurl {
-        inherit name hash;
-        url = "${finalAttrs.finalPackage.baseURL}/${finalAttrs.finalPackage.URLdir}/${name}";
-        curlOptsList = [
-          "--user-agent"
-          "Alterabot/1.0"
-        ];
-      };
-  };
 
   meta = {
-    homepage = "https://www.altera.com/downloads/fpga-development-tools/quartus-prime-lite-current";
+    homepage = "https://www.altera.com/downloads/fpga-development-tools/quartus-prime-${variant}-current";
     description = "FPGA design and simulation software";
     mainProgram = "quartus";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
