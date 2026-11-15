From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.r8168: install module through modules_install
Date: Sun, 15 Nov 2026 02:56:35 +0000
Message-ID: <588453.patch.916f88ee84f4@nixpkgs.nixlore.dev>
In-Reply-To: <588453@nixpkgs.nixlore.dev>
References: <588453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588453/commits/916f88ee84f48cafe24dbd565e7c4f827b19ec64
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
                    └── net
                        └── wireless
                            └── realtek
                                └── r8168
                                    └── src
                                        └── r8168.ko.xz
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── kernel
                └── drivers
                    └── net
                        └── wireless
                            └── realtek
                                └── r8168
                                    ├── r8168.ko.cer
                                    └── r8168.ko.xz
```
---
 pkgs/os-specific/linux/r8168/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/r8168/default.nix b/pkgs/os-specific/linux/r8168/default.nix
index 64a87ffe2e43..acee20067b65 100644
--- a/pkgs/os-specific/linux/r8168/default.nix
+++ b/pkgs/os-specific/linux/r8168/default.nix
@@ -6,10 +6,6 @@
   kernelModuleMakeFlags,
 }:
 
-let
-  modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wireless/realtek/r8168";
-
-in
 stdenv.mkDerivation rec {
   name = "${pname}-${version}-${kernel.version}";
   pname = "r8168";
@@ -38,7 +34,10 @@ stdenv.mkDerivation rec {
   makeFlags = kernelModuleMakeFlags ++ [
     "-C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
     "modules"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/net/wireless/realtek/r8168"
   ];
+
   preBuild = ''
     absSrc=$(realpath src)
     makeFlagsArray+=("M=$absSrc")
@@ -47,11 +46,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  installPhase = ''
-    mkdir -p ${modDestDir}
-    find . -name '*.ko' -exec cp --parents '{}' ${modDestDir} \;
-    find ${modDestDir} -name '*.ko' -exec xz -f '{}' \;
-  '';
+  installTargets = [ "modules_install" ];
 
   meta = {
     description = "Realtek r8168 driver";
