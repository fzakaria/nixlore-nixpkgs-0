From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] linuxPackages.v4l2loopback: Use kernelModuleHook
Date: Thu, 22 Oct 2026 08:09:13 +0000
Message-ID: <577224.patch.5173c5ba2fb0@nixpkgs.nixlore.dev>
In-Reply-To: <577224@nixpkgs.nixlore.dev>
References: <577224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577224/commits/5173c5ba2fb0f3a414e032fc75690bce4673a03c
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/v4l2loopback/default.nix            | 28 ++++---------------
 1 file changed, 5 insertions(+), 23 deletions(-)

diff --git a/pkgs/os-specific/linux/v4l2loopback/default.nix b/pkgs/os-specific/linux/v4l2loopback/default.nix
index 13e1ee4be4ae..1ebe661a3547 100644
--- a/pkgs/os-specific/linux/v4l2loopback/default.nix
+++ b/pkgs/os-specific/linux/v4l2loopback/default.nix
@@ -2,8 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  kernel,
-  kernelModuleMakeFlags,
+  kernelModuleHook,
   nix-update-script,
 }:
 
@@ -13,7 +12,6 @@ stdenv.mkDerivation rec {
 
   __structuredAttrs = true;
   strictDeps = true;
-  enableParallelBuilding = true;
 
   src = fetchFromGitHub {
     owner = "umlaeute";
@@ -27,36 +25,20 @@ stdenv.mkDerivation rec {
     "pic"
   ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = [ kernelModuleHook ];
 
   outputs = [
     "out"
     "bin"
   ];
 
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KERNELRELEASE=${kernel.modDirVersion}"
-  ];
-
-  installFlags = [
-    "DEPMOD=true"
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd) "''${makeFlags[@]}"
-    # Don't use makeFlags for this
+  # Don't use makeFlags for this
+  postBuild = ''
     make utils
-    runHook postBuild
   '';
 
-  installPhase = ''
-    runHook preInstall
-    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build M=$(pwd) modules_install \
-      "''${makeFlags[@]}" "''${installFlags[@]}"
+  postInstall = ''
     make install-utils PREFIX=$bin
-    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { };
