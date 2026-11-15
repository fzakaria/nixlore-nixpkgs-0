From: "Victor Payno" <vpayno.oss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.qc71_laptop: install module through modules_install
Date: Sun, 15 Nov 2026 02:21:56 +0000
Message-ID: <588440.patch.c462aaccb1e7@nixpkgs.nixlore.dev>
In-Reply-To: <588440@nixpkgs.nixlore.dev>
References: <588440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588440/commits/c462aaccb1e7d96ddfbb105c71c5f4a68883481a
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── extra
                └── qc71_laptop.ko
```

```text
./result
└── lib
    └── modules
        └── 6.18.63
            └── extra
                ├── qc71_laptop.ko.cer
                └── qc71_laptop.ko.xz
```
---
 .../os-specific/linux/qc71_laptop/default.nix | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/qc71_laptop/default.nix b/pkgs/os-specific/linux/qc71_laptop/default.nix
index f326f7763ba7..9f893842e900 100644
--- a/pkgs/os-specific/linux/qc71_laptop/default.nix
+++ b/pkgs/os-specific/linux/qc71_laptop/default.nix
@@ -7,6 +7,9 @@
   nix-update-script,
 }:
 
+let
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+in
 stdenv.mkDerivation rec {
   pname = "qc71_laptop";
   version = "0-unstable-2025-01-07";
@@ -22,14 +25,18 @@ stdenv.mkDerivation rec {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "VERSION=${version}"
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KDIR=${KDIR}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=extra"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -D qc71_laptop.ko -t $out/lib/modules/${kernel.modDirVersion}/extra
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "-C"
+    "${KDIR}"
+    "M=$(PWD)"
+  ];
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version=branch" ];
@@ -44,5 +51,6 @@ stdenv.mkDerivation rec {
       lucasfa
     ];
     platforms = [ "x86_64-linux" ];
+    broken = kernel.kernelOlder "6.6";
   };
 }
