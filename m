From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.liquidtux: install module through modules_install
Date: Sat, 14 Nov 2026 16:55:12 +0000
Message-ID: <588270.patch.47dbe0acb424@nixpkgs.nixlore.dev>
In-Reply-To: <588270@nixpkgs.nixlore.dev>
References: <588270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588270/commits/47dbe0acb42439d2a58aaf587a54f7adecf5de09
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
                        ├── nzxt-grid3.ko
                        ├── nzxt-kraken2.ko
                        ├── nzxt-kraken3.ko
                        └── nzxt-smart2.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── hwmon
                        ├── nzxt-grid3.ko.cer
                        ├── nzxt-grid3.ko.xz
                        ├── nzxt-kraken2.ko.cer
                        ├── nzxt-kraken2.ko.xz
                        ├── nzxt-kraken3.ko.cer
                        ├── nzxt-kraken3.ko.xz
                        ├── nzxt-smart2.ko.cer
                        └── nzxt-smart2.ko.xz
```
---
 pkgs/os-specific/linux/liquidtux/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/liquidtux/default.nix b/pkgs/os-specific/linux/liquidtux/default.nix
index 5d017286e45b..ee21255b0969 100644
--- a/pkgs/os-specific/linux/liquidtux/default.nix
+++ b/pkgs/os-specific/linux/liquidtux/default.nix
@@ -27,14 +27,11 @@ stdenv.mkDerivation rec {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/hwmon"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    cd drivers/hwmon
-    install nzxt-grid3.ko nzxt-kraken2.ko nzxt-kraken3.ko nzxt-smart2.ko -Dm444 -t ${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
 
   meta = {
     description = "Linux kernel hwmon drivers for AIO liquid coolers and other devices";
