From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-rt: remove
Date: Tue, 24 Mar 2026 01:19:41 +0000
Message-ID: <502889.patch.85edc037e4cb@nixpkgs.nixlore.dev>
In-Reply-To: <502889@nixpkgs.nixlore.dev>
References: <502889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502889/commits/85edc037e4cbd774af71681560e44c12a6f7359a
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isn't maintained to the standards people expect of kernels in nixpkgs
---
 .../manual/release-notes/rl-2605.section.md   |  2 +
 nixos/tests/kernel-generic/default.nix        |  4 -
 .../kernel/export-rt-sched-migrate.patch      | 11 ---
 .../linux/kernel/linux-rt-5.10.nix            | 62 --------------
 .../linux/kernel/linux-rt-5.15.nix            | 67 ----------------
 .../os-specific/linux/kernel/linux-rt-6.1.nix | 67 ----------------
 .../os-specific/linux/kernel/linux-rt-6.6.nix | 67 ----------------
 pkgs/os-specific/linux/kernel/patches.nix     |  5 --
 pkgs/os-specific/linux/kernel/update-rt.sh    | 80 -------------------
 pkgs/os-specific/linux/kernel/update.sh       |  3 -
 pkgs/top-level/aliases.nix                    | 16 ++--
 pkgs/top-level/all-packages.nix               |  6 --
 pkgs/top-level/linux-kernels.nix              | 59 +++-----------
 13 files changed, 24 insertions(+), 425 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/export-rt-sched-migrate.patch
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-6.1.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-6.6.nix
 delete mode 100755 pkgs/os-specific/linux/kernel/update-rt.sh

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 8f678afb58d6..e614c829a4b3 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -102,6 +102,8 @@
 
 - `services.tandoor-recipes` now uses a sub-directory for media files by default starting with `26.05`. Existing setups should move media files out of the data directory and adjust `services.tandoor-recipes.extraConfig.MEDIA_ROOT` accordingly. See [Migrating media files for pre 26.05 installations](#module-services-tandoor-recipes-migrating-media).
 
+- `linux-rt` kernel has been removed due to a lack of maintenance.
+
 - `rustic` was upgraded to `0.11.x`, which contains breaking [changes to command-line parameters and configuration file](https://rustic.cli.rs/docs/breaking_changes.html#0110).
 
 - The packages `iw` and `wirelesstools` (`iwconfig`, `iwlist`, etc.) are no longer installed implicitly if wireless networking has been enabled.
diff --git a/nixos/tests/kernel-generic/default.nix b/nixos/tests/kernel-generic/default.nix
index 912c32054381..e2883115b6f2 100644
--- a/nixos/tests/kernel-generic/default.nix
+++ b/nixos/tests/kernel-generic/default.nix
@@ -80,10 +80,6 @@ let
   kernels = patchedPkgs.linuxKernel.vanillaPackages // {
     inherit (patchedPkgs.linuxKernel.packages)
       linux_6_12_hardened
-      linux_rt_5_10
-      linux_rt_5_15
-      linux_rt_6_1
-      linux_rt_6_6
 
       linux_testing
       ;
diff --git a/pkgs/os-specific/linux/kernel/export-rt-sched-migrate.patch b/pkgs/os-specific/linux/kernel/export-rt-sched-migrate.patch
deleted file mode 100644
index 1d8ed6f712cb..000000000000
--- a/pkgs/os-specific/linux/kernel/export-rt-sched-migrate.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-Export linux-rt (PREEMPT_RT) specific symbols needed by ZFS.
-(Regular kernel provides them static inline in linux/preempt.h.)
-
---- a/kernel/sched/core.c
-+++ b/kernel/sched/core.c
-@@ -1812 +1812 @@ void migrate_disable(void)
--EXPORT_SYMBOL_GPL(migrate_disable);
-+EXPORT_SYMBOL(migrate_disable);
-@@ -1843 +1843 @@ void migrate_enable(void)
--EXPORT_SYMBOL_GPL(migrate_enable);
-+EXPORT_SYMBOL(migrate_enable);
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
deleted file mode 100644
index 85fb35f38dbf..000000000000
--- a/pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  buildLinux,
-  fetchurl,
-  kernelPatches ? [ ],
-  structuredExtraConfig ? { },
-  extraMeta ? { },
-  argsOverride ? { },
-  ...
-}@args:
-
-let
-  version = "5.10.245-rt139"; # updated by ./update-rt.sh
-  branch = lib.versions.majorMinor version;
-  kversion = builtins.elemAt (lib.splitString "-" version) 0;
-in
-buildLinux (
-  args
-  // {
-    inherit version;
-    pname = "linux-rt";
-
-    # modDirVersion needs a patch number, change X.Y-rtZ to X.Y.0-rtZ.
-    modDirVersion = lib.versions.pad 3 version;
-
-    src = fetchurl {
-      url = "mirror://kernel/linux/kernel/v5.x/linux-${kversion}.tar.xz";
-      hash = "sha256-Ex516xTab9aDs4grzYVghc/KR8waqJzS3rG0jSLSnZ8=";
-    };
-
-    kernelPatches =
-      let
-        rt-patch = {
-          name = "rt";
-          patch = fetchurl {
-            url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
-            hash = "sha256-0/8We7wtj6Y3oMDdkLzmpuOz0kiY4RlWZeUcxy7UDds=";
-          };
-        };
-      in
-      [ rt-patch ] ++ kernelPatches;
-
-    isLTS = true;
-    structuredExtraConfig =
-      with lib.kernel;
-      {
-        PREEMPT_RT = yes;
-        # Fix error: unused option: PREEMPT_RT.
-        EXPERT = yes; # PREEMPT_RT depends on it (in kernel/Kconfig.preempt)
-        # Fix error: option not set correctly: PREEMPT_VOLUNTARY (wanted 'y', got 'n').
-        PREEMPT_VOLUNTARY = lib.mkForce no; # PREEMPT_RT deselects it.
-        # Fix error: unused option: RT_GROUP_SCHED.
-        RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
-      }
-      // structuredExtraConfig;
-
-    extraMeta = extraMeta // {
-      inherit branch;
-    };
-  }
-  // argsOverride
-)
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix b/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
deleted file mode 100644
index a694cf30d818..000000000000
--- a/pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  buildLinux,
-  fetchurl,
-  kernelPatches ? [ ],
-  structuredExtraConfig ? { },
-  extraMeta ? { },
-  argsOverride ? { },
-  ...
-}@args:
-
-let
-  version = "5.15.195-rt90"; # updated by ./update-rt.sh
-  branch = lib.versions.majorMinor version;
-  kversion = builtins.elemAt (lib.splitString "-" version) 0;
-in
-buildLinux (
-  args
-  // {
-    inherit version;
-    pname = "linux-rt";
-
-    # modDirVersion needs a patch number, change X.Y-rtZ to X.Y.0-rtZ.
-    modDirVersion =
-      if (builtins.match "[^.]*[.][^.]*-.*" version) == null then
-        version
-      else
-        lib.replaceStrings [ "-" ] [ ".0-" ] version;
-
-    src = fetchurl {
-      url = "mirror://kernel/linux/kernel/v5.x/linux-${kversion}.tar.xz";
-      hash = "sha256-I9CA3DL5nTk5w9G9ZaaO2FuPk0+SzBhBpj+Jjc25pEE=";
-    };
-
-    kernelPatches =
-      let
-        rt-patch = {
-          name = "rt";
-          patch = fetchurl {
-            url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
-            hash = "sha256-RdymUTnItL0Vi8Vt5j1lAlX/hxp6+Ka+oPBgD9agwZY=";
-          };
-        };
-      in
-      [ rt-patch ] ++ kernelPatches;
-
-    structuredExtraConfig =
-      with lib.kernel;
-      {
-        PREEMPT_RT = yes;
-        # Fix error: unused option: PREEMPT_RT.
-        EXPERT = yes; # PREEMPT_RT depends on it (in kernel/Kconfig.preempt)
-        # Fix error: option not set correctly: PREEMPT_VOLUNTARY (wanted 'y', got 'n').
-        PREEMPT_VOLUNTARY = lib.mkForce no; # PREEMPT_RT deselects it.
-        # Fix error: unused option: RT_GROUP_SCHED.
-        RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
-      }
-      // structuredExtraConfig;
-
-    isLTS = true;
-
-    extraMeta = extraMeta // {
-      inherit branch;
-    };
-  }
-  // argsOverride
-)
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix b/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix
deleted file mode 100644
index 25ee763a96b2..000000000000
--- a/pkgs/os-specific/linux/kernel/linux-rt-6.1.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  buildLinux,
-  fetchurl,
-  kernelPatches ? [ ],
-  structuredExtraConfig ? { },
-  extraMeta ? { },
-  argsOverride ? { },
-  ...
-}@args:
-
-let
-  version = "6.1.156-rt56"; # updated by ./update-rt.sh
-  branch = lib.versions.majorMinor version;
-  kversion = builtins.elemAt (lib.splitString "-" version) 0;
-in
-buildLinux (
-  args
-  // {
-    inherit version;
-    pname = "linux-rt";
-
-    # modDirVersion needs a patch number, change X.Y-rtZ to X.Y.0-rtZ.
-    modDirVersion =
-      if (builtins.match "[^.]*[.][^.]*-.*" version) == null then
-        version
-      else
-        lib.replaceStrings [ "-" ] [ ".0-" ] version;
-
-    src = fetchurl {
-      url = "mirror://kernel/linux/kernel/v6.x/linux-${kversion}.tar.xz";
-      hash = "sha256-1LsUiyBOWu04aQSJc2lhza+SX+ezXPH1bEetegmgIo4=";
-    };
-
-    kernelPatches =
-      let
-        rt-patch = {
-          name = "rt";
-          patch = fetchurl {
-            url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
-            hash = "sha256-kyTBYH+sQ55AJOzUER7xqnuA5KVFgEhHWC9ToniBquo=";
-          };
-        };
-      in
-      [ rt-patch ] ++ kernelPatches;
-
-    structuredExtraConfig =
-      with lib.kernel;
-      {
-        PREEMPT_RT = yes;
-        # Fix error: unused option: PREEMPT_RT.
-        EXPERT = yes; # PREEMPT_RT depends on it (in kernel/Kconfig.preempt)
-        # Fix error: option not set correctly: PREEMPT_VOLUNTARY (wanted 'y', got 'n').
-        PREEMPT_VOLUNTARY = lib.mkForce no; # PREEMPT_RT deselects it.
-        # Fix error: unused option: RT_GROUP_SCHED.
-        RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
-      }
-      // structuredExtraConfig;
-
-    extraMeta = extraMeta // {
-      inherit branch;
-    };
-
-    isLTS = true;
-  }
-  // argsOverride
-)
diff --git a/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix b/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix
deleted file mode 100644
index d6783e3f3fe4..000000000000
--- a/pkgs/os-specific/linux/kernel/linux-rt-6.6.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  buildLinux,
-  fetchurl,
-  kernelPatches ? [ ],
-  structuredExtraConfig ? { },
-  extraMeta ? { },
-  argsOverride ? { },
-  ...
-}@args:
-
-let
-  version = "6.6.112-rt63"; # updated by ./update-rt.sh
-  branch = lib.versions.majorMinor version;
-  kversion = builtins.elemAt (lib.splitString "-" version) 0;
-in
-buildLinux (
-  args
-  // {
-    inherit version;
-    pname = "linux-rt";
-
-    # modDirVersion needs a patch number, change X.Y-rtZ to X.Y.0-rtZ.
-    modDirVersion =
-      if (builtins.match "[^.]*[.][^.]*-.*" version) == null then
-        version
-      else
-        lib.replaceStrings [ "-" ] [ ".0-" ] version;
-
-    src = fetchurl {
-      url = "mirror://kernel/linux/kernel/v6.x/linux-${kversion}.tar.xz";
-      hash = "sha256-bH2SvzFqVukd5By2DaH2PZSk+Kr672oTBV3wwpETiiI=";
-    };
-
-    kernelPatches =
-      let
-        rt-patch = {
-          name = "rt";
-          patch = fetchurl {
-            url = "mirror://kernel/linux/kernel/projects/rt/${branch}/older/patch-${version}.patch.xz";
-            hash = "sha256-bv3jejZ2fitvGLzlpmUpWojC1TSf1o6Yd9hBUihv4gc=";
-          };
-        };
-      in
-      [ rt-patch ] ++ kernelPatches;
-
-    structuredExtraConfig =
-      with lib.kernel;
-      {
-        PREEMPT_RT = yes;
-        # Fix error: unused option: PREEMPT_RT.
-        EXPERT = yes; # PREEMPT_RT depends on it (in kernel/Kconfig.preempt)
-        # Fix error: option not set correctly: PREEMPT_VOLUNTARY (wanted 'y', got 'n').
-        PREEMPT_VOLUNTARY = lib.mkForce no; # PREEMPT_RT deselects it.
-        # Fix error: unused option: RT_GROUP_SCHED.
-        RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
-      }
-      // structuredExtraConfig;
-
-    extraMeta = extraMeta // {
-      inherit branch;
-    };
-
-    isLTS = true;
-  }
-  // argsOverride
-)
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index b3850d086880..2b20f994eef1 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -49,9 +49,4 @@
       patches = lib.importJSON ./hardened/patches.json;
     in
     lib.mapAttrs mkPatch patches;
-
-  export-rt-sched-migrate = {
-    name = "export-rt-sched-migrate";
-    patch = ./export-rt-sched-migrate.patch;
-  };
 }
diff --git a/pkgs/os-specific/linux/kernel/update-rt.sh b/pkgs/os-specific/linux/kernel/update-rt.sh
deleted file mode 100755
index 38221e97716f..000000000000
--- a/pkgs/os-specific/linux/kernel/update-rt.sh
+++ /dev/null
@@ -1,80 +0,0 @@
-#!/usr/bin/env bash
-set -euo pipefail
-
-# To update all rt kernels run: ./update-rt.sh
-
-# To update just one ./linux-rt-5.X.nix run: ./update-rt.sh ./linux-rt-5.X.nix
-
-# To add a new kernel branch 5.Y run: ./update-rt.sh ./linux-rt-5.Y.nix
-# (with nonexistent .nix file) and update all-packages.nix.
-
-# To commit run with: env COMMIT=1
-
-mirror=https://kernel.org/pub/linux/kernel
-
-main() {
-    if [ $# -ge 1 ]; then
-        update-if-needed "$1"
-    else
-        update-all-if-needed
-    fi
-}
-
-update-all-if-needed() {
-    for f in "$(dirname "$0")"/linux-rt-*.nix; do
-        update-if-needed "$f"
-    done
-}
-
-file-version() {
-    file="$1" # e.g. ./linux-rt-5.4.nix
-    if [ -e "$file" ]; then
-        grep ' version = ' "$file" | grep -o '[0-9].[^"]*'
-    fi
-}
-
-latest-rt-version() {
-    branch="$1" # e.g. 5.4
-    curl -sL "$mirror/projects/rt/$branch/sha256sums.asc" |
-        sed -ne '/.patch.xz/ { s/.*patch-\(.*\).patch.xz/\1/p}' |
-        grep -v '\-rc' |
-        sort --version-sort |
-        tail -n 1
-}
-
-update-if-needed() {
-    file="$1" # e.g. ./linux-rt-5.4.nix (created if does not exist)
-    branch=$(basename "$file" .nix) # e.g. linux-rt-5.4
-    branch=${branch#linux-rt-} # e.g. 5.4
-    cur=$(file-version "$file") # e.g. 5.4.59-rt36 or empty
-    new=$(latest-rt-version "$branch") # e.g. 5.4.61-rt37
-    kversion=${new%-*} # e.g. 5.4.61
-    major=${branch%.*} # e.g 5
-    nixattr="linux-rt_${branch/./_}"
-    if [ "$new" = "$cur" ]; then
-        echo "$nixattr: $cur (up-to-date)"
-        return
-    fi
-    khash=$(nix-prefetch-url "$mirror/v${major}.x/linux-${kversion}.tar.xz" | nix-hash --type sha256 --to-sri)
-    phash=$(nix-prefetch-url "$mirror/projects/rt/${branch}/older/patch-${new}.patch.xz" | nix-hash --type sha256 --to-sri)
-    if [ "$cur" ]; then
-        msg="$nixattr: $cur -> $new"
-    else
-        msg="$nixattr: init at $new"
-        prev=$(ls -v "$(dirname "$0")"/linux-rt-*.nix | tail -1)
-        cp "$prev" "$file"
-        cur=$(file-version "$file")
-    fi
-    echo "$msg"
-    sed -i "$file" \
-        -e "s/$cur/$new/" \
-        -e "s|kernel/v[0-9]*|kernel/v$major|" \
-        -e "1,/.patch.xz/ s|hash = .*|hash = \"$khash\";|" \
-        -e "1,/.patch.xz/! s|hash = .*|hash = \"$phash\";|"
-    if [ "${COMMIT:-}" ]; then
-        git add "$file"
-        git commit -m "$msg"
-    fi
-}
-
-return 2>/dev/null || main "$@"
diff --git a/pkgs/os-specific/linux/kernel/update.sh b/pkgs/os-specific/linux/kernel/update.sh
index f803e8cb6d20..862c6c74ac5c 100755
--- a/pkgs/os-specific/linux/kernel/update.sh
+++ b/pkgs/os-specific/linux/kernel/update.sh
@@ -4,8 +4,5 @@ cd "$(dirname "$(readlink -f "$0")")" || exit
 echo "Update linux (mainline)"
 COMMIT=1 ./update-mainline.py || echo "update-mainline failed with exit code $?"
 
-echo "Update linux-rt"
-COMMIT=1 ./update-rt.sh || echo "update-rt failed with exit code $?"
-
 echo "Update linux-hardened"
 COMMIT=1 ./hardened/update.py || echo "update-hardened failed with exit code $?"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b9a3e035fd98..b6b98a094d15 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1132,10 +1132,12 @@ mapAliases {
   lincity_ng = warnAlias "lincity_ng has been renamed to lincity-ng" lincity-ng; # Added 2025-10-09
   linphone = linphonePackages.linphone-desktop; # Added 2025-09-20
   linux-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
+  linux-rt = throw "linux-rt has been removed due to lack of maintenance"; # Added 2026-03-24
   linux-rt_5_4 = throw "linux_rt 5.4 has been removed because it will reach its end of life within 25.11"; # Added 2025-10-22
-  linux-rt_5_10 = linuxKernel.kernels.linux_rt_5_10;
-  linux-rt_5_15 = linuxKernel.kernels.linux_rt_5_15;
-  linux-rt_6_1 = linuxKernel.kernels.linux_rt_6_1;
+  linux-rt_5_10 = throw "linux-rt_5_10 has been removed due to lack of maintenance"; # Added 2026-03-24
+  linux-rt_5_15 = throw "linux-rt_5_15 has been removed due to lack of maintenance"; # Added 2026-03-24
+  linux-rt_6_1 = throw "linux_rt_6_1 has been removed due to lack of maintenance"; # Added 2026-03-24
+  linux-rt_latest = throw "linux-rt_latest has been removed due to lack of maintenance"; # Added 2026-03-24
   linux_5_4 = throw "linux 5.4 was removed because it will reach its end of life within 25.11"; # Added 2025-10-26
   linux_5_4_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS"; # Added 2025-08-10
   linux_5_10 = linuxKernel.kernels.linux_5_10;
@@ -1168,6 +1170,8 @@ mapAliases {
   linux_rpi3 = linuxKernel.kernels.linux_rpi3;
   linux_rpi4 = linuxKernel.kernels.linux_rpi4;
   linuxPackages-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
+  linuxPackages-rt = throw "linuxPackages-rt has been removed due to lack of maintenance"; # Added 2026-03-24
+  linuxPackages-rt_latest = throw "linuxPackages-rt_latest has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages_5_4 = throw "linux 5.4 was removed because it will reach its end of life within 25.11"; # Added 2025-10-26
   linuxPackages_5_4_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS"; # Added 2025-08-10
   linuxPackages_5_10 = linuxKernel.packages.linux_5_10;
@@ -1201,9 +1205,9 @@ mapAliases {
   linuxPackages_rpi3 = linuxKernel.packages.linux_rpi3;
   linuxPackages_rpi4 = linuxKernel.packages.linux_rpi4;
   linuxPackages_rt_5_4 = throw "linux_rt 5.4 has been removed because it will reach its end of life within 25.11"; # Added 2025-10-22
-  linuxPackages_rt_5_10 = linuxKernel.packages.linux_rt_5_10;
-  linuxPackages_rt_5_15 = linuxKernel.packages.linux_rt_5_15;
-  linuxPackages_rt_6_1 = linuxKernel.packages.linux_rt_6_1;
+  linuxPackages_rt_5_10 = throw "linuxPackages_rt_5_10 has been removed due to lack of maintenance"; # Added 2026-03-24
+  linuxPackages_rt_5_15 = throw "linuxPackages_rt_5_15 has been removed due to lack of maintenance"; # Added 2026-03-24
+  linuxPackages_rt_6_1 = throw "linuxPackages_rt_6_1 has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages_xen_dom0 = throw "'linuxPackages_xen_dom0' has been renamed to/replaced by 'linuxPackages'"; # Converted to throw 2025-10-27
   linuxPackages_xen_dom0_hardened = throw "'linuxPackages_xen_dom0_hardened' has been renamed to/replaced by 'linuxPackages_hardened'"; # Converted to throw 2025-10-27
   linuxstopmotion = throw "'linuxstopmotion' has been renamed to/replaced by 'stopmotion'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9732092816f4..bcbeb0538cdd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8637,12 +8637,6 @@ with pkgs;
   linuxPackages_testing = linuxKernel.packages.linux_testing;
   linux_testing = linuxKernel.kernels.linux_testing;
 
-  # Realtime kernel
-  linuxPackages-rt = linuxKernel.packageAliases.linux_rt_default;
-  linuxPackages-rt_latest = linuxKernel.packageAliases.linux_rt_latest;
-  linux-rt = linuxPackages-rt.kernel;
-  linux-rt_latest = linuxPackages-rt_latest.kernel;
-
   # zen-kernel
   linuxPackages_zen = linuxKernel.packages.linux_zen;
   linux_zen = linuxPackages_zen.kernel;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 68824bbc5eb8..4528f9525196 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -26,7 +26,6 @@ let
     packagesFor
     packageAliases
     vanillaPackages
-    rtPackages
     rpiPackages
     ;
 
@@ -132,14 +131,6 @@ in
           ];
         };
 
-        linux_rt_5_10 = callPackage ../os-specific/linux/kernel/linux-rt-5.10.nix {
-          kernelPatches = [
-            kernelPatches.bridge_stp_helper
-            kernelPatches.request_key_helper
-            kernelPatches.export-rt-sched-migrate
-          ];
-        };
-
         linux_5_15 = callPackage ../os-specific/linux/kernel/mainline.nix {
           branch = "5.15";
           kernelPatches = [
@@ -148,14 +139,6 @@ in
           ];
         };
 
-        linux_rt_5_15 = callPackage ../os-specific/linux/kernel/linux-rt-5.15.nix {
-          kernelPatches = [
-            kernelPatches.bridge_stp_helper
-            kernelPatches.request_key_helper
-            kernelPatches.export-rt-sched-migrate
-          ];
-        };
-
         linux_6_1 = callPackage ../os-specific/linux/kernel/mainline.nix {
           branch = "6.1";
           kernelPatches = [
@@ -164,14 +147,6 @@ in
           ];
         };
 
-        linux_rt_6_1 = callPackage ../os-specific/linux/kernel/linux-rt-6.1.nix {
-          kernelPatches = [
-            kernelPatches.bridge_stp_helper
-            kernelPatches.request_key_helper
-            kernelPatches.export-rt-sched-migrate
-          ];
-        };
-
         linux_6_6 = callPackage ../os-specific/linux/kernel/mainline.nix {
           branch = "6.6";
           kernelPatches = [
@@ -180,14 +155,6 @@ in
           ];
         };
 
-        linux_rt_6_6 = callPackage ../os-specific/linux/kernel/linux-rt-6.6.nix {
-          kernelPatches = [
-            kernelPatches.bridge_stp_helper
-            kernelPatches.request_key_helper
-            kernelPatches.export-rt-sched-migrate
-          ];
-        };
-
         linux_6_12 = callPackage ../os-specific/linux/kernel/mainline.nix {
           branch = "6.12";
           kernelPatches = [
@@ -298,6 +265,10 @@ in
         linux_6_15_hardened = throw "linux 6.15 was removed because it has reached its end of life upstream";
 
         linux_rt_5_4 = throw "linux_rt 5.4 has been removed because it will reach its end of life within 25.11";
+        linux_rt_5_10 = throw "linux_rt_5_10 has been removed due to lack of maintenance";
+        linux_rt_5_15 = throw "linux_rt_5_15 has been removed due to lack of maintenance";
+        linux_rt_6_1 = throw "linux_rt_6_1 has been removed due to lack of maintenance";
+        linux_rt_6_6 = throw "linux_rt_6_6 has been removed due to lack of maintenance";
 
         linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages";
       }
@@ -740,17 +711,6 @@ in
     linux_6_17 = throw "linux 6.17 was removed because it reached its end of life upstream"; # Added 2025-12-22
   };
 
-  rtPackages = {
-    # realtime kernel packages
-    linux_rt_5_10 = packagesFor kernels.linux_rt_5_10;
-    linux_rt_5_15 = packagesFor kernels.linux_rt_5_15;
-    linux_rt_6_1 = packagesFor kernels.linux_rt_6_1;
-    linux_rt_6_6 = packagesFor kernels.linux_rt_6_6;
-  }
-  // lib.optionalAttrs config.allowAliases {
-    linux_rt_5_4 = throw "linux_rt 5.4 was removed because it will reach its end of life within 25.11"; # Added 2025-10-22
-  };
-
   rpiPackages = {
     linux_rpi1 = packagesFor kernels.linux_rpi1;
     linux_rpi2 = packagesFor kernels.linux_rpi2;
@@ -760,7 +720,6 @@ in
 
   packages = recurseIntoAttrs (
     vanillaPackages
-    // rtPackages
     // rpiPackages
     // {
 
@@ -795,6 +754,12 @@ in
       linux_6_14_hardened = throw "linux 6.14 was removed because it has reached its end of life upstream";
       linux_6_15_hardened = throw "linux 6.15 was removed because it has reached its end of life upstream";
       linux_ham = throw "linux_ham has been removed in favour of the standard kernel packages";
+
+      linux_rt_5_4 = throw "linux_rt 5.4 was removed because it will reach its end of life within 25.11"; # Added 2025-10-22
+      linux_rt_5_10 = throw "linux_rt_5_10 has been removed due to lack of maintenance";
+      linux_rt_5_15 = throw "linux_rt_5_15 has been removed due to lack of maintenance";
+      linux_rt_6_1 = throw "linux_rt_6_1 has been removed due to lack of maintenance";
+      linux_rt_6_6 = throw "linux_rt_6_6 has been removed due to lack of maintenance";
     }
   );
 
@@ -802,11 +767,11 @@ in
     linux_default = packages.linux_6_18;
     # Update this when adding the newest kernel major version!
     linux_latest = packages.linux_6_19;
-    linux_rt_default = packages.linux_rt_5_15;
-    linux_rt_latest = packages.linux_rt_6_6;
   }
   // lib.optionalAttrs config.allowAliases {
     linux_mptcp = throw "'linux_mptcp' has been moved to https://github.com/teto/mptcp-flake";
+    linux_rt_default = throw "linux_rt_default has been removed due to lack of maintenance";
+    linux_rt_latest = throw "linux_rt_latest has been removed due to lack of maintenance";
   };
 
   manualConfig = callPackage ../os-specific/linux/kernel/build.nix { };
