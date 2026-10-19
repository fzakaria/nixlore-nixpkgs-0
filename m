From: "Quinn Unger" <quinn.unger@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] quartus-prime-standard: init at 25.1std.0.1129
Date: Mon, 19 Oct 2026 13:01:28 +0000
Message-ID: <575988.patch.d0c8bbcd7f17@nixpkgs.nixlore.dev>
In-Reply-To: <575988@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988/commits/d0c8bbcd7f17a2a03525ea53bf20e01e74fba501
X-GitHub-Login: Mop-u
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/qu/quartus-prime-lite/package.nix |  3 ++
 .../by-name/qu/quartus-prime-lite/quartus.nix | 39 +++++++++++++++++++
 .../qu/quartus-prime-standard/package.nix     | 30 ++++++++++++++
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/qu/quartus-prime-standard/package.nix

diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 249c0d92a902..a8b1ca437515 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -273,6 +273,9 @@ buildFHSEnv (finalAttrs: {
                 touch "$out"
               '';
         };
+        standard = {
+          # quartus-prime-standard requires a license to run synthesis so we can't run tests here :(
+        };
       }
       .${variant};
   };
diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
index ab214aeccb28..d7e236338feb 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
@@ -141,6 +141,45 @@ stdenv.mkDerivation (finalAttrs: {
         installerParts = { };
         mainInstaller = "QuartusLiteSetup-${finalAttrs.version}-linux.run";
       };
+      standard = {
+        version' = "25.1std.0.1129";
+        deviceIds = {
+          "Arria II" = "arria";
+          "Arria V" = "arriav";
+          "Arria V GZ" = "arriavgz";
+          "Arria 10" = "arria10";
+          "Cyclone V" = "cyclonev";
+          "Cyclone IV" = "cyclone";
+          "Cyclone 10 LP" = "cyclone10lp";
+          "MAX II/V" = "max";
+          "MAX 10 FPGA" = "max10";
+          "Stratix IV" = "stratixiv";
+          "Stratix V" = "stratixv";
+        };
+        components = {
+          arria = "sha256-BNfOuJ7e4s3hVNx6J6+UEh4NWW+5z0Muz6Ty7NfVkf0=";
+          arria10 = "sha256-v3cfAu7qX4uerHH0uJWsi4uK+sSMfdyprqXyWThrYzY=";
+          arriav = "sha256-WpQAJE6OrGcQhxINkLYJt6KP1zn/LmU6KkDklCl8vSU=";
+          arriavgz = "sha256-1jgeM3u/tdjwh5k38UblHq2a/Y/iwT8qI3pOA12RIPg=";
+          cyclone = "sha256-lKOYy61BHxY4OyonxADg6d7IGwckGX8zu0x6dpGB5Lo=";
+          cyclone10lp = "sha256-lurSlhCuE6i2ULKNFvlWNtk6rqdvVwREC607HbMSH2I=";
+          cyclonev = "sha256-1uSE/RsKR3hbyLzTGOQn1Ml5j5J26e+SmFI1hl9ry28=";
+          max = "sha256-jY/b906fJKgJOL3h5nWR5RQdvAJ3U9of6y4VopGo2z0=";
+          max10 = "sha256-gFeESwuRwrp+8rN7GYbRmOxPGDHMm+ClLRjl/rTBnOk=";
+          stratixiv = "sha256-DalqBhE/97sAt015o4hUmo93NBKGSFJPPZO49YcoSMM=";
+          stratixv = "sha256-UJbBk6UQ/DKm1Uvl5o3FUPYDvai95t8Obb/c1It0fjg=";
+        };
+        installers = {
+          "QuartusSetup-${finalAttrs.version}-linux.run" =
+            "sha256-b++VtYqGBXW+yYEMddMjk8bwH0oiLmjb143Of6QDoog=";
+        }
+        // lib.optionalAttrs withQuesta {
+          "QuestaSetup-${finalAttrs.version}-linux.run" =
+            "sha256-0F7psE+jTimCoy+UVJRgxNC6GEVdY/PJu49hf+D7T3U=";
+        };
+        installerParts = { };
+        mainInstaller = "QuartusSetup-${finalAttrs.version}-linux.run";
+      };
     }
     .${variant}
     // {
diff --git a/pkgs/by-name/qu/quartus-prime-standard/package.nix b/pkgs/by-name/qu/quartus-prime-standard/package.nix
new file mode 100644
index 000000000000..0a935109a7cc
--- /dev/null
+++ b/pkgs/by-name/qu/quartus-prime-standard/package.nix
@@ -0,0 +1,30 @@
+{
+  quartus-prime-lite,
+  supportedDevices ? [
+    "Arria II"
+    "Arria V"
+    "Arria V GZ"
+    "Arria 10"
+    "Cyclone V"
+    "Cyclone IV"
+    "Cyclone 10 LP"
+    "MAX II/V"
+    "MAX 10 FPGA"
+    "Stratix IV"
+    "Stratix V"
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
+    variant = "standard";
+  }
+)
