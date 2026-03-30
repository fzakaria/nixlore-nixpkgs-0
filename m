From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fwts: remove efi_runtime module
Date: Mon, 30 Mar 2026 17:57:39 +0000
Message-ID: <505060.patch.fb93b8e49543@nixpkgs.nixlore.dev>
In-Reply-To: <505060@nixpkgs.nixlore.dev>
References: <505060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505060/commits/fb93b8e49543a937988109c77a7525cddc08c8e4
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://bugs.launchpad.net/fwts/+bug/2138473
---
 doc/release-notes/rl-2611.section.md   |  2 ++
 pkgs/os-specific/linux/fwts/module.nix | 37 --------------------------
 pkgs/top-level/linux-kernels.nix       |  3 +--
 3 files changed, 3 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/fwts/module.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 3c11e848a37f..63dcd0aee5ee 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -135,6 +135,8 @@
   Maintainers of derivations using the adapted fetchers should rely on the `drv.src.meta.identifiers.v1.purl` default identifier and can enhance their `drv.meta.identifiers.v1.purls` list once they would like to have additional identifiers.
   Maintainers using `fetchurl` for `drv.src` are urged to adapt their `drv.meta.identifiers.purlParts` for proper identification.
 
+- The fwts efi-runtime kernel module was removed.
+
 - Emacs loads the `early-default` library after `early-init.el`.
   Users can add `early-init.el` via `emacs.pkgs.withPackages`
   by packaging `early-init.el` into a library named `early-default`.
diff --git a/pkgs/os-specific/linux/fwts/module.nix b/pkgs/os-specific/linux/fwts/module.nix
deleted file mode 100644
index 884edbd97d6c..000000000000
--- a/pkgs/os-specific/linux/fwts/module.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fwts,
-  kernel,
-  kernelModuleMakeFlags,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fwts-efi-runtime";
-  version = "${fwts.version}-${kernel.version}";
-
-  inherit (fwts) src;
-
-  sourceRoot = "${fwts.sourceRoot}/efi_runtime";
-
-  postPatch = ''
-    substituteInPlace Makefile --replace \
-      '/lib/modules/$(KVER)/build' \
-      '${kernel.dev}/lib/modules/${kernel.modDirVersion}/build'
-  '';
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
-  hardeningDisable = [ "pic" ];
-
-  makeFlags = kernelModuleMakeFlags ++ [
-    "INSTALL_MOD_PATH=${placeholder "out"}"
-  ];
-
-  meta = {
-    inherit (fwts.meta) homepage license;
-    description = fwts.meta.description + "(efi-runtime kernel module)";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index f717a4041ac9..5102092fa6bb 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -341,8 +341,6 @@ in
 
         framework-laptop-kmod = callPackage ../os-specific/linux/framework-laptop-kmod { };
 
-        fwts-efi-runtime = callPackage ../os-specific/linux/fwts/module.nix { };
-
         gasket = callPackage ../os-specific/linux/gasket { };
 
         gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
@@ -654,6 +652,7 @@ in
         prl-tools = throw "Parallel Tools no longer provide any kernel module, please use pkgs.prl-tools instead."; # added 2025-10-04
         nvidia_dc_565 = throw "nvidiaPackages.dc_565 has reached end of life, see https://endoflife.date/nvidia"; # added 2026-02-10
         nvidia_dc_535 = throw "nvidiaPackages.dc_535 removed, soon reaches end of life, see https://endoflife.date/nvidia"; # added 2026-03-08
+        fwts-efi-runtime = throw "fwts-efi-runtime has been replaced by efi_test starting with kernel version 4.8, see https://bugs.launchpad.net/fwts/+bug/2138473"; # added 2026-05-16
       }
     )).extend
       (lib.fixedPoints.composeManyExtensions kernelPackagesExtensions);
