From: "Ivan Kirilov Dimitrov" <ivan@idimitrov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages-libre: restore libre kernel
Date: Thu, 30 Oct 2025 01:32:30 +0000
Message-ID: <456867.patch.98daf1f46ed2@nixpkgs.nixlore.dev>
In-Reply-To: <456867@nixpkgs.nixlore.dev>
References: <456867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456867/commits/98daf1f46ed2d67ee2d4b10215ca5a92918b3701
X-GitHub-Login: ivandimitrov8080
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 -
 pkgs/os-specific/linux/kernel/linux-libre.nix | 65 +++++++++++++++++++
 pkgs/os-specific/linux/kernel/update-libre.sh | 33 ++++++++++
 pkgs/os-specific/linux/kernel/update.sh       |  3 +
 pkgs/top-level/aliases.nix                    |  4 --
 pkgs/top-level/all-packages.nix               |  6 ++
 pkgs/top-level/linux-kernels.nix              | 20 ++++--
 7 files changed, 122 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-libre.nix
 create mode 100755 pkgs/os-specific/linux/kernel/update-libre.sh

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 609b2c5d45c8..87492b1f50f6 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -430,8 +430,6 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
 
 - `services.netbird.server` now uses dedicated packages split out due to relicensing of server components to AGPLv3 with version `0.53.0`,
 
-- `linux_libre` & `linux_latest_libre` have been removed due to a lack of maintenance.
-
 - `services.pds` has been renamed to `services.bluesky-pds`.
 
 - `services.xserver.desktopManager.deepin` and associated packages have been removed due to being unmaintained. See issue [#422090](https://github.com/NixOS/nixpkgs/issues/422090) for more details.
diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
new file mode 100644
index 000000000000..ecf235db1fc3
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  fetchsvn,
+  linux,
+  scripts ? fetchsvn {
+    url = "https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/";
+    rev = "19884";
+    hash = "sha256-HoZpRk2bMNcxYF4YkeETjnJVllfRWOC0a7WkKsfw9IY=";
+  },
+  ...
+}@args:
+
+let
+  majorMinor = lib.versions.majorMinor linux.modDirVersion;
+
+  major = lib.versions.major linux.modDirVersion;
+  minor = lib.versions.minor linux.modDirVersion;
+  patch = lib.versions.patch linux.modDirVersion;
+
+  # See http://linux-libre.fsfla.org/pub/linux-libre/releases
+  versionPrefix = if linux.kernelOlder "5.14" then "gnu1" else "gnu";
+in
+linux.override {
+  argsOverride = {
+    modDirVersion = "${linux.modDirVersion}-${versionPrefix}";
+    isLibre = true;
+    pname = "linux-libre";
+
+    src = stdenv.mkDerivation {
+      name = "${linux.name}-libre-src";
+      src = linux.src;
+
+      buildPhase = ''
+        runHook preBuild
+
+        # --force flag to skip empty files after deblobbing
+        ${scripts}/${majorMinor}/deblob-${majorMinor} --force ${major} ${minor} ${patch}
+
+        runHook postBuild
+      '';
+
+      checkPhase = ''
+        runHook preCheck
+
+        ${scripts}/deblob-check
+
+        runHook postCheck
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        cp -r . "$out"
+
+        runHook postInstall
+      '';
+    };
+
+    extraPassthru.updateScript = ./update-libre.sh;
+
+    maintainers = with lib.maintainers; [ ivandimitrov8080 ];
+  };
+}
+// (args.argsOverride or { })
diff --git a/pkgs/os-specific/linux/kernel/update-libre.sh b/pkgs/os-specific/linux/kernel/update-libre.sh
new file mode 100755
index 000000000000..c1b98ee0d7b6
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/update-libre.sh
@@ -0,0 +1,33 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p nix-prefetch-svn git curl
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel)"
+path="$nixpkgs/pkgs/os-specific/linux/kernel/linux-libre.nix"
+
+old_rev="$(grep -o 'rev = ".*"' "$path" | awk -F'"' '{print $2}')"
+
+svn_url=https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/
+rev="$(curl -s "$svn_url" | grep -Em 1 -o 'Revision [0-9]+' | awk '{print $2}')"
+
+if [ "$old_rev" = "$rev" ]; then
+    echo "No updates for linux-libre"
+    exit 0
+fi
+
+old_hash="$(grep -o 'hash = ".*"' "$path" | awk -F'"' '{print $2}')"
+sha256="$(QUIET=1 nix-prefetch-svn "$svn_url" "$rev" | tail -1)"
+new_hash="$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256")"
+
+if [ "$old_hash" = "$new_hash" ]; then
+    echo "No updates for linux-libre"
+    exit 0
+fi
+
+sed -i -e "s,rev = \".*\",rev = \"$rev\",; s,hash = \".*\",hash = \"$new_hash\"," "$path"
+
+if [ -n "${COMMIT-}" ]; then
+    git commit -qm "linux_latest-libre: $old_rev -> $rev" "$path" \
+       $nixpkgs/pkgs/os-specific/linux/kernel/linux-libre.nix
+    echo "Updated linux_latest-libre $old_rev -> $rev"
+fi
diff --git a/pkgs/os-specific/linux/kernel/update.sh b/pkgs/os-specific/linux/kernel/update.sh
index f803e8cb6d20..37e1cc1a5cd4 100755
--- a/pkgs/os-specific/linux/kernel/update.sh
+++ b/pkgs/os-specific/linux/kernel/update.sh
@@ -7,5 +7,8 @@ COMMIT=1 ./update-mainline.py || echo "update-mainline failed with exit code $?"
 echo "Update linux-rt"
 COMMIT=1 ./update-rt.sh || echo "update-rt failed with exit code $?"
 
+echo "Update linux-libre"
+COMMIT=1 ./update-libre.sh || echo "update-libre failed with exit code $?"
+
 echo "Update linux-hardened"
 COMMIT=1 ./hardened/update.py || echo "update-hardened failed with exit code $?"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fc47f1566450..3685e98cdc03 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -819,7 +819,6 @@ mapAliases {
   lima-bin = lib.warnOnInstantiate "lima-bin has been replaced by lima" lima; # Added 2025-05-13
   lincity_ng = lib.warnOnInstantiate "lincity_ng has been renamed to lincity-ng" lincity-ng; # Added 2025-10-09
   linphone = linphonePackages.linphone-desktop; # Added 2025-09-20
-  linux-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
   linux-rt_5_4 = throw "linux_rt 5.4 has been removed because it will reach its end of life within 25.11"; # Added 2025-10-22
   linux-rt_5_10 = linuxKernel.kernels.linux_rt_5_10;
   linux-rt_5_15 = linuxKernel.kernels.linux_rt_5_15;
@@ -845,14 +844,12 @@ mapAliases {
   linux_6_17 = linuxKernel.kernels.linux_6_17;
   linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages"; # Added 2025-06-24
   linux_hardened = linuxPackages_hardened.kernel; # Added 2025-08-10
-  linux_latest-libre = throw "linux_latest_libre has been removed due to lack of maintenance"; # Added 2025-10-01
   linux_rpi0 = linuxKernel.kernels.linux_rpi1;
   linux_rpi1 = linuxKernel.kernels.linux_rpi1;
   linux_rpi2 = linuxKernel.kernels.linux_rpi2;
   linux_rpi02w = linuxKernel.kernels.linux_rpi3;
   linux_rpi3 = linuxKernel.kernels.linux_rpi3;
   linux_rpi4 = linuxKernel.kernels.linux_rpi4;
-  linuxPackages-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
   linuxPackages_5_4 = throw "linux 5.4 was removed because it will reach its end of life within 25.11"; # Added 2025-10-26
   linuxPackages_5_4_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS"; # Added 2025-08-10
   linuxPackages_5_10 = linuxKernel.packages.linux_5_10;
@@ -874,7 +871,6 @@ mapAliases {
   linuxPackages_6_17 = linuxKernel.packages.linux_6_17;
   linuxPackages_ham = throw "linux_ham has been removed in favour of the standard kernel packages"; # Added 2025-06-24
   linuxPackages_hardened = linuxKernel.packages.linux_hardened; # Added 2025-08-10
-  linuxPackages_latest-libre = throw "linux_latest_libre has been removed due to lack of maintenance"; # Added 2025-10-01
   linuxPackages_latest_xen_dom0 = throw "'linuxPackages_latest_xen_dom0' has been renamed to/replaced by 'linuxPackages_latest'"; # Converted to throw 2025-10-27
   linuxPackages_rpi0 = linuxKernel.packages.linux_rpi1;
   linuxPackages_rpi1 = linuxKernel.packages.linux_rpi1;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f38323f85cb8..1eecad1595b1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10049,6 +10049,12 @@ with pkgs;
   linux-rt = linuxPackages-rt.kernel;
   linux-rt_latest = linuxPackages-rt_latest.kernel;
 
+  # GNU Linux-libre kernels
+  linuxPackages-libre = linuxKernel.packages.linux_libre;
+  linux-libre = linuxPackages-libre.kernel;
+  linuxPackages_latest-libre = linuxKernel.packages.linux_latest_libre;
+  linux_latest-libre = linuxPackages_latest-libre.kernel;
+
   # zen-kernel
   linuxPackages_zen = linuxKernel.packages.linux_zen;
   linux_zen = linuxPackages_zen.kernel;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 4e00998806b0..5d654711300f 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -17,11 +17,18 @@
 
 # When adding a kernel:
 # - Update packageAliases.linux_latest to the latest version
+# - Update the rev in ../os-specific/linux/kernel/linux-libre.nix to the latest one.
 # - Update linux_latest_hardened when the patches become available
 
 with linuxKernel;
 
 let
+  deblobKernel =
+    kernel:
+    callPackage ../os-specific/linux/kernel/linux-libre.nix {
+      linux = kernel;
+    };
+
   markBroken =
     drv:
     drv.overrideAttrs (
@@ -260,14 +267,15 @@ in
           ];
         };
 
+        linux_libre = deblobKernel packageAliases.linux_default.kernel;
+
+        linux_latest_libre = deblobKernel packageAliases.linux_latest.kernel;
+
         linux_6_12_hardened = hardenedKernelFor kernels.linux_6_12 { };
 
         linux_hardened = hardenedKernelFor packageAliases.linux_default.kernel { };
       }
       // lib.optionalAttrs config.allowAliases {
-        linux_libre = throw "linux_libre has been removed due to lack of maintenance";
-        linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
-
         linux_4_19 = throw "linux 4.19 was removed because it will reach its end of life within 24.11";
         linux_5_4 = throw "linux 5.4 was removed because it will reach its end of life within 25.11";
         linux_6_9 = throw "linux 6.9 was removed because it has reached its end of life upstream";
@@ -764,10 +772,12 @@ in
       linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
       linux_xanmod_stable = recurseIntoAttrs (packagesFor kernels.linux_xanmod_stable);
       linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
+
+      linux_libre = recurseIntoAttrs (packagesFor kernels.linux_libre);
+
+      linux_latest_libre = recurseIntoAttrs (packagesFor kernels.linux_latest_libre);
     }
     // lib.optionalAttrs config.allowAliases {
-      linux_libre = throw "linux_libre has been removed due to lack of maintenance";
-      linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
 
       linux_5_10_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
       linux_5_15_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
