From: "yuannan" <brandon@emergence.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kvmfr: signed with .ko.cer
Date: Wed, 21 Oct 2026 15:02:29 +0000
Message-ID: <576883.patch.ad1a5ac9c17b@nixpkgs.nixlore.dev>
In-Reply-To: <576883@nixpkgs.nixlore.dev>
References: <576883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576883/commits/ad1a5ac9c17b90de083701b1616b0d1df9ecfb3e
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kvmfr/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index 2fe5f55a4971..fde931d554e7 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -12,10 +12,12 @@ stdenv.mkDerivation {
 
   src = looking-glass-client.src;
   sourceRoot = "${looking-glass-client.src.name}/module";
+
   hardeningDisable = [
     "pic"
     "format"
   ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
@@ -24,14 +26,22 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
-    install -D kvmfr.ko -t "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/misc/"
+    runHook preInstall
+
+    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
+      M=$PWD \
+      INSTALL_MOD_PATH=$out \
+      ${lib.escapeShellArgs kernelModuleMakeFlags} \
+      modules_install
+
+    runHook postInstall
   '';
 
   meta = {
     description = "Optional kernel module for LookingGlass";
     longDescription = ''
-      This kernel module implements a basic interface to the IVSHMEM device for LookingGlass when using LookingGlass in VM->VM mode
-      Additionally, in VM->host mode, it can be used to generate a shared memory device on the host machine that supports dmabuf
+      This kernel module implements a basic interface to the IVSHMEM device for LookingGlass when using LookingGlass in VM->VM mode.
+      Additionally, in VM->host mode, it can be used to generate a shared memory device on the host machine that supports dmabuf.
     '';
     homepage = "https://github.com/gnif/LookingGlass";
     license = lib.licenses.gpl2Plus;
