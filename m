From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.asus-ec-sensors: install module through modules_install
Date: Fri, 13 Nov 2026 03:03:56 +0000
Message-ID: <587487.patch.2f95dfa7ae42@nixpkgs.nixlore.dev>
In-Reply-To: <587487@nixpkgs.nixlore.dev>
References: <587487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587487/commits/2f95dfa7ae423b0b8ac180396a59393c15b0132a
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── hwmon
                        └── asus-ec-sensors.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── hwmon
                        ├── asus-ec-sensors.ko.cer
                        └── asus-ec-sensors.ko.xz
```
---
 pkgs/os-specific/linux/asus-ec-sensors/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/asus-ec-sensors/default.nix b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
index 65aad572b638..26b1fe409e24 100644
--- a/pkgs/os-specific/linux/asus-ec-sensors/default.nix
+++ b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
@@ -6,6 +6,9 @@
   kernelModuleMakeFlags,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation rec {
   name = "${pname}-${version}-${kernel.version}";
   pname = "asus-ec-sensors";
@@ -23,13 +26,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "KERNELRELEASE=${kernel.modDirVersion}"
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
+    "KVER=${kernel.modDirVersion}"
+    "KDIR=${KDIR}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "MOD_SUBDIR=kernel/drivers/hwmon"
   ];
 
-  installPhase = ''
-    install asus-ec-sensors.ko -Dm444 -t ${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon
-  '';
+  installTargets = [ "modules_install" ];
 
   meta = {
     description = "Linux HWMON sensors driver for ASUS motherboards to read sensor data from the embedded controller";
