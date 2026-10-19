From: "svistoi" <svistoi@zohomailcloud.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.framework-laptop-kmod: install module through modules_install
Date: Mon, 19 Oct 2026 01:57:18 +0000
Message-ID: <575818.patch.e81ffa28fd66@nixpkgs.nixlore.dev>
In-Reply-To: <575818@nixpkgs.nixlore.dev>
References: <575818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575818/commits/e81ffa28fd6639477befaa7fd2a925a5943e130c
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing the module by hand bypasses Kbuild's module installation
flow, which since #571181 is what signs each module with kmodigest and
installs its per-module certificate. The package therefore only
produced `framework_laptop.ko`, and building `system.modulesTree`
failed while concatenating the certificates of external modules:

    cat: extra/framework_laptop.ko.cer: No such file or directory

Install via `modules_install` so the module is signed and its
certificate is installed alongside it, matching the other kernel
module packages fixed in this way.

See #575192.
---
 pkgs/os-specific/linux/framework-laptop-kmod/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
index e7580c388fec..531b85a1e88d 100644
--- a/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
+++ b/pkgs/os-specific/linux/framework-laptop-kmod/default.nix
@@ -22,13 +22,12 @@ stdenv.mkDerivation {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=extra"
+    "DEPMOD=true"
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -D framework_laptop.ko -t $out/lib/modules/${kernel.modDirVersion}/extra
-    runHook postInstall
-  '';
+  installTargets = [ "modules_install" ];
 
   passthru.updateScript = unstableGitUpdater { };
 
