From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/16] linux_libre: remove
Date: Fri, 03 Oct 2025 19:23:21 +0000
Message-ID: <448306.patch.545a975d7e22@nixpkgs.nixlore.dev>
In-Reply-To: <448306@nixpkgs.nixlore.dev>
References: <448306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448306/commits/545a975d7e225d6315080aee7e82cee5a133fb51
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #447657
Closes #447562
Closes #447563

Ignoring a kernel and whenever it breaks having somebody pop up to do
the update is NOT an acceptable approach to maintaining a kernel
package.

Since there's apparently not enough interest (which is understandable
because that's a kernel that... just removes things), I think a full-blown
removal is the only way forward.

Also, to be clear upfront: the only future this should have is
maintenance in a downstream-project by somebody caring enough. To me, a
re-add is out of question since it'd contradict the "no new downstream
kernel rule".
---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 pkgs/os-specific/linux/kernel/linux-libre.nix | 65 -------------------
 pkgs/os-specific/linux/kernel/update-libre.sh | 33 ----------
 pkgs/os-specific/linux/kernel/update.sh       |  3 -
 pkgs/top-level/aliases.nix                    |  5 ++
 pkgs/top-level/all-packages.nix               |  6 --
 pkgs/top-level/linux-kernels.nix              | 20 ++----
 7 files changed, 12 insertions(+), 122 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-libre.nix
 delete mode 100755 pkgs/os-specific/linux/kernel/update-libre.sh

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index e0f097d5a0a6..eb1b1a8ba0d8 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -329,6 +329,8 @@
 
 - `services.netbird.server` now uses dedicated packages split out due to relicensing of server components to AGPLv3 with version `0.53.0`,
 
+- `linux_libre` & `linux_latest_libre` have been removed due to a lack of maintenance.
+
 - `services.pds` has been renamed to `services.bluesky-pds`.
 
 - `services.xserver.desktopManager.deepin` and associated packages have been removed due to being unmaintained. See issue [#422090](https://github.com/NixOS/nixpkgs/issues/422090) for more details.
diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
deleted file mode 100644
index e5e2b8aee674..000000000000
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchsvn,
-  linux,
-  scripts ? fetchsvn {
-    url = "https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/";
-    rev = "19872";
-    hash = "sha256-zbs5iWCaDtwovJLHnBlHfDBZ2DbggToRj3YZ5Nbx/RM=";
-  },
-  ...
-}@args:
-
-let
-  majorMinor = lib.versions.majorMinor linux.modDirVersion;
-
-  major = lib.versions.major linux.modDirVersion;
-  minor = lib.versions.minor linux.modDirVersion;
-  patch = lib.versions.patch linux.modDirVersion;
-
-  # See http://linux-libre.fsfla.org/pub/linux-libre/releases
-  versionPrefix = if linux.kernelOlder "5.14" then "gnu1" else "gnu";
-in
-linux.override {
-  argsOverride = {
-    modDirVersion = "${linux.modDirVersion}-${versionPrefix}";
-    isLibre = true;
-    pname = "linux-libre";
-
-    src = stdenv.mkDerivation {
-      name = "${linux.name}-libre-src";
-      src = linux.src;
-
-      buildPhase = ''
-        runHook preBuild
-
-        # --force flag to skip empty files after deblobbing
-        ${scripts}/${majorMinor}/deblob-${majorMinor} --force ${major} ${minor} ${patch}
-
-        runHook postBuild
-      '';
-
-      checkPhase = ''
-        runHook preCheck
-
-        ${scripts}/deblob-check
-
-        runHook postCheck
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        cp -r . "$out"
-
-        runHook postInstall
-      '';
-    };
-
-    extraPassthru.updateScript = ./update-libre.sh;
-
-    maintainers = with lib.maintainers; [ qyliss ];
-  };
-}
-// (args.argsOverride or { })
diff --git a/pkgs/os-specific/linux/kernel/update-libre.sh b/pkgs/os-specific/linux/kernel/update-libre.sh
deleted file mode 100755
index c1b98ee0d7b6..000000000000
--- a/pkgs/os-specific/linux/kernel/update-libre.sh
+++ /dev/null
@@ -1,33 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash -p nix-prefetch-svn git curl
-set -euo pipefail
-
-nixpkgs="$(git rev-parse --show-toplevel)"
-path="$nixpkgs/pkgs/os-specific/linux/kernel/linux-libre.nix"
-
-old_rev="$(grep -o 'rev = ".*"' "$path" | awk -F'"' '{print $2}')"
-
-svn_url=https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/
-rev="$(curl -s "$svn_url" | grep -Em 1 -o 'Revision [0-9]+' | awk '{print $2}')"
-
-if [ "$old_rev" = "$rev" ]; then
-    echo "No updates for linux-libre"
-    exit 0
-fi
-
-old_hash="$(grep -o 'hash = ".*"' "$path" | awk -F'"' '{print $2}')"
-sha256="$(QUIET=1 nix-prefetch-svn "$svn_url" "$rev" | tail -1)"
-new_hash="$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$sha256")"
-
-if [ "$old_hash" = "$new_hash" ]; then
-    echo "No updates for linux-libre"
-    exit 0
-fi
-
-sed -i -e "s,rev = \".*\",rev = \"$rev\",; s,hash = \".*\",hash = \"$new_hash\"," "$path"
-
-if [ -n "${COMMIT-}" ]; then
-    git commit -qm "linux_latest-libre: $old_rev -> $rev" "$path" \
-       $nixpkgs/pkgs/os-specific/linux/kernel/linux-libre.nix
-    echo "Updated linux_latest-libre $old_rev -> $rev"
-fi
diff --git a/pkgs/os-specific/linux/kernel/update.sh b/pkgs/os-specific/linux/kernel/update.sh
index 37e1cc1a5cd4..f803e8cb6d20 100755
--- a/pkgs/os-specific/linux/kernel/update.sh
+++ b/pkgs/os-specific/linux/kernel/update.sh
@@ -7,8 +7,5 @@ COMMIT=1 ./update-mainline.py || echo "update-mainline failed with exit code $?"
 echo "Update linux-rt"
 COMMIT=1 ./update-rt.sh || echo "update-rt failed with exit code $?"
 
-echo "Update linux-libre"
-COMMIT=1 ./update-libre.sh || echo "update-libre failed with exit code $?"
-
 echo "Update linux-hardened"
 COMMIT=1 ./hardened/update.py || echo "update-hardened failed with exit code $?"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1911c58b7e7c..02b549958ea9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1490,6 +1490,11 @@ mapAliases {
   linuxPackages_testing_bcachefs = throw "'linuxPackages_testing_bcachefs' has been removed, please use 'linuxPackages_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support"; # Converted to throw 2024-01-09
   linux_testing_bcachefs = throw "'linux_testing_bcachefs' has been removed, please use 'linux_latest', any kernel version at least 6.7, or any other linux kernel with bcachefs support"; # Converted to throw 2024-01-09
 
+  linuxPackages-libre = linuxKernel.packages.linux_libre;
+  linux-libre = linuxPackages-libre.kernel;
+  linuxPackages_latest-libre = linuxKernel.packages.linux_latest_libre;
+  linux_latest-libre = linuxPackages_latest-libre.kernel;
+
   linuxstopmotion = stopmotion; # Added 2024-11-01
 
   lixVersions = lixPackageSets.renamedDeprecatedLixVersions; # Added 2025-03-20, warning in ../tools/package-management/lix/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3e707ca473c..f46210b310e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10312,12 +10312,6 @@ with pkgs;
   linux-rt = linuxPackages-rt.kernel;
   linux-rt_latest = linuxPackages-rt_latest.kernel;
 
-  # GNU Linux-libre kernels
-  linuxPackages-libre = linuxKernel.packages.linux_libre;
-  linux-libre = linuxPackages-libre.kernel;
-  linuxPackages_latest-libre = linuxKernel.packages.linux_latest_libre;
-  linux_latest-libre = linuxPackages_latest-libre.kernel;
-
   # zen-kernel
   linuxPackages_zen = linuxKernel.packages.linux_zen;
   linux_zen = linuxPackages_zen.kernel;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 1faba9a7f1b5..91968c8db095 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -16,18 +16,11 @@
 
 # When adding a kernel:
 # - Update packageAliases.linux_latest to the latest version
-# - Update the rev in ../os-specific/linux/kernel/linux-libre.nix to the latest one.
 # - Update linux_latest_hardened when the patches become available
 
 with linuxKernel;
 
 let
-  deblobKernel =
-    kernel:
-    callPackage ../os-specific/linux/kernel/linux-libre.nix {
-      linux = kernel;
-    };
-
   markBroken =
     drv:
     drv.overrideAttrs (
@@ -282,15 +275,14 @@ in
           ];
         };
 
-        linux_libre = deblobKernel packageAliases.linux_default.kernel;
-
-        linux_latest_libre = deblobKernel packageAliases.linux_latest.kernel;
-
         linux_6_12_hardened = hardenedKernelFor kernels.linux_6_12 { };
 
         linux_hardened = hardenedKernelFor packageAliases.linux_default.kernel { };
       }
       // lib.optionalAttrs config.allowAliases {
+        linux_libre = throw "linux_libre has been removed due to lack of maintenance";
+        linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
+
         linux_4_19 = throw "linux 4.19 was removed because it will reach its end of life within 24.11";
         linux_6_9 = throw "linux 6.9 was removed because it has reached its end of life upstream";
         linux_6_10 = throw "linux 6.10 was removed because it has reached its end of life upstream";
@@ -782,12 +774,10 @@ in
       linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
       linux_xanmod_stable = recurseIntoAttrs (packagesFor kernels.linux_xanmod_stable);
       linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
-
-      linux_libre = recurseIntoAttrs (packagesFor kernels.linux_libre);
-
-      linux_latest_libre = recurseIntoAttrs (packagesFor kernels.linux_latest_libre);
     }
     // lib.optionalAttrs config.allowAliases {
+      linux_libre = throw "linux_libre has been removed due to lack of maintenance";
+      linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
 
       linux_5_10_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
       linux_5_15_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
