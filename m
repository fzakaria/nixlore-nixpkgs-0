From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/58] linuxPackages.gasket: install kernel modules via kernelModuleInstallHook
Date: Fri, 23 Oct 2026 19:22:05 +0000
Message-ID: <578004.patch.bc5e353e99bd@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004/commits/bc5e353e99bd0f85ce45de488495aa88e2b17ba8
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the installFlags/installTargets boilerplate with the new
linuxPackages.kernelModuleInstallHook, which runs the kernel's
`modules_install` so the module is stripped, signed with kmodigest
and compressed, and its certificate is emitted next to it. No
functional change.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/gasket/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/gasket/default.nix b/pkgs/os-specific/linux/gasket/default.nix
index 223fc0e9376b..cc4cc87f907a 100644
--- a/pkgs/os-specific/linux/gasket/default.nix
+++ b/pkgs/os-specific/linux/gasket/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch2,
   kernel,
+  kernelModuleInstallHook,
   kernelModuleMakeFlags,
 }:
 
@@ -46,14 +47,11 @@ stdenv.mkDerivation {
   ];
   buildFlags = [ "modules" ];
 
-  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
-  installTargets = [ "modules_install" ];
-
   hardeningDisable = [
     "pic"
     "format"
   ];
-  nativeBuildInputs = kernel.moduleBuildDependencies;
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [ kernelModuleInstallHook ];
 
   meta = {
     description = "Coral Gasket Driver allows usage of the Coral EdgeTPU on Linux systems";
