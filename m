From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ajantv2: install module through modules_install
Date: Fri, 13 Nov 2026 02:09:19 +0000
Message-ID: <587470.patch.36651e1a540c@nixpkgs.nixlore.dev>
In-Reply-To: <587470@nixpkgs.nixlore.dev>
References: <587470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587470/commits/36651e1a540c02e3d631c049b18f037873d295b6
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install directory moved from `misc` to `updates`.

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── misc
                ├── ajantv2.ko
                └── ajardma.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── updates
                ├── ajantv2.ko.cer
                ├── ajantv2.ko.xz
                ├── ajardma.ko.cer
                └── ajardma.ko.xz
```
---
 pkgs/os-specific/linux/ajantv2/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index f25c675a95d8..db4b75464188 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -4,6 +4,7 @@
   kernelModuleMakeFlags,
   libajantv2,
 }:
+
 stdenv.mkDerivation (finalAttrs: {
   name = "${finalAttrs.version}-${finalAttrs.version}-${kernel.version}";
   pname = "ajantv2-module";
@@ -21,7 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  makeFlags = kernelModuleMakeFlags;
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KVER=${kernel.modDirVersion}"
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=updates"
+  ];
 
   preBuild = ''
     chmod -R +w ../../
@@ -29,14 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  buildFlags = [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-  ];
-
-  installPhase = ''
-    install -D ajantv2.ko $out/lib/modules/${kernel.modDirVersion}/misc/ajantv2.ko
-    install -D ajardma.ko $out/lib/modules/${kernel.modDirVersion}/misc/ajardma.ko
-  '';
+  installTargets = [ "modules_install" ];
 
   meta = {
     inherit (libajantv2.meta) license homepage maintainers;
