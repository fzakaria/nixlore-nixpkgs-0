From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux_xanmod_{stable,latest}: rename to linux_xanmod_main
Date: Sat, 31 Oct 2026 08:07:51 +0000
Message-ID: <581296.patch.ad78e6c1ce24@nixpkgs.nixlore.dev>
In-Reply-To: <581296@nixpkgs.nixlore.dev>
References: <581296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581296/commits/ad78e6c1ce24c0358bffb161d99a3d6476c6b326
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/xanmod/default.nix |  2 ++
 pkgs/top-level/aliases.nix                       |  4 ++++
 pkgs/top-level/all-packages.nix                  |  6 ++----
 pkgs/top-level/linux-kernels.nix                 | 16 ++++++----------
 4 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/xanmod/default.nix b/pkgs/os-specific/linux/kernel/xanmod/default.nix
index 6a8f79de1a7c..4e16f2e2e9ca 100644
--- a/pkgs/os-specific/linux/kernel/xanmod/default.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod/default.nix
@@ -58,6 +58,8 @@ let
             ;
         };
 
+        extraPassthru.strictDeps = true; # nixpkgs-vet
+
         extraPassthru.updateScript = {
           command = [
             ./update.sh
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3f0877a2e6d7..73d0880dc28d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1616,6 +1616,8 @@ mapAliases {
   linux_rpi02w = throw "linux-rpi series has been removed, please change to use nixos-hardware"; # Added 2026-09-18
   linux_rpi3 = throw "linux-rpi series has been removed, please change to use nixos-hardware"; # Added 2026-09-18
   linux_rpi4 = throw "linux-rpi series has been removed, please change to use nixos-hardware"; # Added 2026-09-18
+  linux_xanmod_latest = warnAlias "linux_xanmod_latest has been renamed to linux_xanmod_main" linux_xanmod_main; # Added 2026-10-31
+  linux_xanmod_stable = warnAlias "linux_xanmod_stable has been renamed to linux_xanmod_main" linux_xanmod_main; # Added 2026-10-31
   linuxPackages-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
   linuxPackages-rt = throw "linuxPackages-rt has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages-rt_latest = throw "linuxPackages-rt_latest has been removed due to lack of maintenance"; # Added 2026-03-24
@@ -1659,6 +1661,8 @@ mapAliases {
   linuxPackages_rt_5_10 = throw "linuxPackages_rt_5_10 has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages_rt_5_15 = throw "linuxPackages_rt_5_15 has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages_rt_6_1 = throw "linuxPackages_rt_6_1 has been removed due to lack of maintenance"; # Added 2026-03-24
+  linuxPackages_xanmod_latest = warnAlias "linuxPackages_xanmod_latest has been renamed to linuxPackages_xanmod_main" linuxPackages_xanmod_main; # Added 2026-10-31
+  linuxPackages_xanmod_stable = warnAlias "linuxPackages_xanmod_stable has been renamed to linuxPackages_xanmod_main" linuxPackages_xanmod_main; # Added 2026-10-31
   linuxPackages_xen_dom0 = throw "'linuxPackages_xen_dom0' has been renamed to/replaced by 'linuxPackages'"; # Converted to throw 2025-10-27
   linuxPackages_xen_dom0_hardened = throw "'linuxPackages_xen_dom0_hardened' has been renamed to/replaced by 'linuxPackages_hardened'"; # Converted to throw 2025-10-27
   linuxstopmotion = throw "'linuxstopmotion' has been renamed to/replaced by 'stopmotion'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf425cfddd5f..84e649a95184 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7491,10 +7491,8 @@ with pkgs;
   # XanMod kernel
   linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
   linux_xanmod = linuxKernel.kernels.linux_xanmod;
-  linuxPackages_xanmod_stable = linuxKernel.packages.linux_xanmod_stable;
-  linux_xanmod_stable = linuxKernel.kernels.linux_xanmod_stable;
-  linuxPackages_xanmod_latest = linuxKernel.packages.linux_xanmod_latest;
-  linux_xanmod_latest = linuxKernel.kernels.linux_xanmod_latest;
+  linuxPackages_xanmod_main = linuxKernel.packages.linux_xanmod_main;
+  linux_xanmod_main = linuxKernel.kernels.linux_xanmod_main;
 
   cryptodev = linuxPackages.cryptodev;
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 88bce0501be3..944148ec240f 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -128,14 +128,7 @@ in
             kernelPatches.request_key_helper
           ];
         };
-        linux_xanmod_stable = xanmodKernels {
-          variant = "main";
-          kernelPatches = [
-            kernelPatches.bridge_stp_helper
-            kernelPatches.request_key_helper
-          ];
-        };
-        linux_xanmod_latest = xanmodKernels {
+        linux_xanmod_main = xanmodKernels {
           variant = "main";
           kernelPatches = [
             kernelPatches.bridge_stp_helper
@@ -147,6 +140,8 @@ in
         linux_lqx = throw "linux_lqx has been removed due to lack of maintenance";
         linux_libre = throw "linux_libre has been removed due to lack of maintenance";
         linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
+        linux_xanmod_latest = lib.warnOnInstantiate "linux_xanmod_latest has been renamed to linux_xanmod_main" linux_xanmod_main; # 2026-10-31
+        linux_xanmod_stable = lib.warnOnInstantiate "linux_xanmod_stable has been renamed to linux_xanmod_main" linux_xanmod_main; # 2026-10-31
 
         linux_4_19 = throw "linux 4.19 was removed because it will reach its end of life within 24.11";
         linux_5_4 = throw "linux 5.4 was removed because it will reach its end of life within 25.11";
@@ -654,13 +649,14 @@ in
 
       linux_zen = recurseIntoAttrs (packagesFor kernels.linux_zen);
       linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
-      linux_xanmod_stable = recurseIntoAttrs (packagesFor kernels.linux_xanmod_stable);
-      linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
+      linux_xanmod_main = recurseIntoAttrs (packagesFor kernels.linux_xanmod_main);
     }
     // lib.optionalAttrs config.allowAliases {
       linux_lqx = throw "linux_lqx has been removed due to lack of maintenance";
       linux_libre = throw "linux_libre has been removed due to lack of maintenance";
       linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
+      linux_xanmod_latest = lib.warnOnInstantiate "linux_xanmod_latest has been renamed to linux_xanmod_main" packages.linux_xanmod_main; # 2026-10-31
+      linux_xanmod_stable = lib.warnOnInstantiate "linux_xanmod_stable has been renamed to linux_xanmod_main" packages.linux_xanmod_main; # 2026-10-31
 
       linux_5_10_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
       linux_5_15_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
