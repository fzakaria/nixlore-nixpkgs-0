From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.veikk-linux-driver: install module through modules_install
Date: Tue, 08 Dec 2026 06:51:21 +0000
Message-ID: <599088.patch.d8830d6e70ca@nixpkgs.nixlore.dev>
In-Reply-To: <599088@nixpkgs.nixlore.dev>
References: <599088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599088/commits/d8830d6e70ca5ff1828967f52e4d488c4f190dc7
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.67
            └── kernel
                └── drivers
                    └── veikk
                        └── veikk.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.67
            └── kernel
                └── drivers
                    └── veikk
                        ├── veikk.ko.cer
                        └── veikk.ko.xz
```
---
 .../linux/veikk-linux-driver/default.nix      | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/veikk-linux-driver/default.nix b/pkgs/os-specific/linux/veikk-linux-driver/default.nix
index 7663707fe662..da98a2d1293c 100644
--- a/pkgs/os-specific/linux/veikk-linux-driver/default.nix
+++ b/pkgs/os-specific/linux/veikk-linux-driver/default.nix
@@ -6,6 +6,9 @@
   kernelModuleMakeFlags,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "veikk-linux-driver";
   version = "2.0";
@@ -24,17 +27,18 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ kernel ];
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "BUILD_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "BUILD_DIR=${KDIR}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/veikk"
   ];
 
-  installPhase = ''
-    runHook preInstall
+  installTargets = [ "modules_install" ];
 
-    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/veikk
-    install -Dm755 veikk.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/veikk
-
-    runHook postInstall
-  '';
+  installFlags = [
+    "-C"
+    "${KDIR}/build"
+    "M=$(PWD)"
+  ];
 
   meta = {
     description = "Linux driver for VEIKK-brand digitizers";
