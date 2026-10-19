From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] quartus-prime-pro: init at 26.1.0.110
Date: Mon, 19 Oct 2026 13:01:29 +0000
Message-ID: <575988.patch.e26b6bc92c89@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988/commits/e26b6bc92c89b792bc7c0a2a288a9843f76fb109
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/qu/quartus-prime-lite/package.nix |  4 ++
 .../by-name/qu/quartus-prime-lite/quartus.nix | 39 ++++++++++++++++++-
 pkgs/by-name/qu/quartus-prime-pro/package.nix | 26 +++++++++++++
 3 files changed, 68 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/qu/quartus-prime-pro/package.nix

diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index a8b1ca437515..890e1da50375 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -276,6 +276,10 @@ buildFHSEnv (finalAttrs: {
         standard = {
           # quartus-prime-standard requires a license to run synthesis so we can't run tests here :(
         };
+        pro = {
+          # No encrypted models to test in questa_fse/intel/verilog/src
+          # Hangs on the buildSof test (due to issues with faketime?)
+        };
       }
       .${variant};
   };
diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index d7e236338feb..50d2e78dff37 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -107,7 +107,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # replace /proc pentium check with a true statement. this allows usage under emulation.
     substituteInPlace $out/quartus/adm/qenv.sh \
-      --replace-fail 'grep sse /proc/cpuinfo > /dev/null 2>&1' ':'
+      --replace-fail 'grep ${
+        if variant == "pro" then "sse4_2" else "sse"
+      } /proc/cpuinfo > /dev/null 2>&1' ':'
   '';
 
   passthru =
@@ -180,6 +182,41 @@ stdenv.mkDerivation (finalAttrs: {
         installerParts = { };
         mainInstaller = "QuartusSetup-${finalAttrs.version}-linux.run";
       };
+      pro = {
+        # Quartus Prime Pro doesn't provide device files for Cyclone 10 GX or Arria 10 on x.x.1 releases
+        version' = "26.1.0.110";
+        deviceIds = {
+          "Agilex common files" = "agilex_common";
+          "Agilex 3" = "agilex3";
+          "Agilex 5" = "agilex5";
+          "Agilex 7" = "agilex7";
+          "Arria 10" = "arria10";
+          "Cyclone 10 GX" = "cyclone10gx";
+          "Stratix 10" = "stratix10";
+        };
+        components = {
+          agilex_common = "sha256-iP/AwGnSVpUFk3pqp6r920ldHQnmBaZY5SWf8XpPtAM=";
+          agilex3 = "sha256-XSaV+NbeEYh5CMWnUqvz0cW3PaKhdzXAz8GdoA/cgi4=";
+          agilex5 = "sha256-sceVIybyPDQ/KPyQpefPfD15WzwclnesV7nHPN3MgCc=";
+          agilex7 = "sha256-dUF0qDZefP+ssxs2u0n6pssbKr4CTe4KU4A3Uo3UiB0=";
+          arria10 = "sha256-xvAp5Hrd/zukIyNxviaXHZwLjrF6Q+AIneyzk0xKSng=";
+          cyclone10gx = "sha256-bkwkBButejpJpkXSpwHNxk1ko6iqZDnsDwxb85k8Nfs=";
+          stratix10 = "sha256-uBUKcYcN1FcKrzTumzFnyVZ5pR9jT9Y4a94FXC9TWCA=";
+        };
+        installers = {
+          "QuartusProSetup-${finalAttrs.version}-linux.run" =
+            "sha256-hE8qbaRDCvEDlpbz0Stmn9WBPgPuJr0flN3Inx03RjI=";
+        }
+        // lib.optionalAttrs withQuesta {
+          "QuestaSetup-${finalAttrs.version}-linux.run" =
+            "sha256-79ZqW7CRTWqzm+VqKAJbbzJnBKfRA19uzQRIBj19aoo=";
+        };
+        installerParts = {
+          "QuartusProSetup-part2-${finalAttrs.version}.qdz" =
+            "sha256-fQDStWkoq4+CJsWefckZaofm603w217GefFyELMhUrs=";
+        };
+        mainInstaller = "QuartusProSetup-${finalAttrs.version}-linux.run";
+      };
     }
     .${variant}
     // {
diff --git a/pkgs/by-name/qu/quartus-prime-pro/package.nix b/pkgs/by-name/qu/quartus-prime-pro/package.nix
new file mode 100644
index 000000000000..9fb2d00f53f3
--- /dev/null
+++ b/pkgs/by-name/qu/quartus-prime-pro/package.nix
@@ -0,0 +1,26 @@
+{
+  quartus-prime-lite,
+  supportedDevices ? [
+    "Agilex common files"
+    "Agilex 3"
+    "Agilex 5"
+    "Agilex 7"
+    "Arria 10"
+    "Cyclone 10 GX"
+    "Stratix 10"
+  ],
+  ...
+}@args:
+
+quartus-prime-lite.override (
+  (removeAttrs args [
+    "supportedDevices"
+    "quartus-prime-lite"
+  ])
+  // {
+    inherit
+      supportedDevices
+      ;
+    variant = "pro";
+  }
+)
