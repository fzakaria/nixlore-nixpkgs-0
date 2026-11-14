From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.it87: install module through modules_install
Date: Sat, 14 Nov 2026 06:03:58 +0000
Message-ID: <587980.patch.e90f2212be2e@nixpkgs.nixlore.dev>
In-Reply-To: <587980@nixpkgs.nixlore.dev>
References: <587980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587980/commits/e90f2212be2e0bf987f7297a68f2976e3c8464c6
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
                        └── it87.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── hwmon
                        ├── it87.ko.cer
                        └── it87.ko.xz
```
---
 pkgs/os-specific/linux/it87/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index f4c1e83d6441..93fefa9a4cd8 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -6,6 +6,9 @@
   kernelModuleMakeFlags,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation rec {
   name = "${pname}-${version}-${kernel.version}";
   pname = "it87";
@@ -30,8 +33,18 @@ stdenv.mkDerivation rec {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "TARGET=${kernel.modDirVersion}"
-    "KERNEL_MODULES=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
+    "KERNEL_MODULES=${KDIR}"
     "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/hwmon"
+  ];
+
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
   ];
 
   meta = {
