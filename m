From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/58] linuxPackages.amdgpu-i2c: install kernel module via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:21:58 +0000
Message-ID: <578004.patch.137ff845da15@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/137ff845da1561aec4ae7f7ec5909bf2e9292020
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install already ran the kernel's `modules_install`, but without a
`cmd_sign` override the module was left unsigned and without the
per-module certificate that the kmod aggregator expects next to every
external module since PR #571181. Install through the new
linuxPackages.kernelModuleInstallHook, so the kernel's
`modules_install` strips, signs and compresses the module and emits
its certificate.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/amdgpu-i2c/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/amdgpu-i2c/default.nix b/pkgs/os-specific/linux/amdgpu-i2c/default.nix
index f8dff5e02708..cf5d53fb7d08 100644
--- a/pkgs/os-specific/linux/amdgpu-i2c/default.nix
+++ b/pkgs/os-specific/linux/amdgpu-i2c/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   kernel,
+  kernelModuleInstallHook,
 }:
 
 let
@@ -21,12 +22,9 @@ stdenv.mkDerivation {
 
   hardeningDisable = [ "pic" ];
 
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   buildPhase = "make -C ${KDIR} M=/build/source modules";
-  installPhase = ''
-    make -C ${KDIR} M=/build/source INSTALL_MOD_PATH="$out" modules_install
-  '';
 
   meta = {
     homepage = "https://github.com/twifty/amd-gpu-i2c";
