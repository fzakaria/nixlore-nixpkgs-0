From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest): init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 15 Dec 2025 18:18:00 +0000
Message-ID: <471091.patch.8e56471c3ce9@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091/commits/8e56471c3ce9f7cde672b9534d25db1440b49a1c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds realtimeKernelFor builder, and updates instructions for kernel additions.

Fixes https://github.com/NixOS/nixpkgs/issues/470782
---
 .../linux/kernel/linux-rt-5.10.nix            |  62 -----------
 .../linux/kernel/linux-rt-5.15.nix            |  67 ------------
 .../os-specific/linux/kernel/linux-rt-6.1.nix |  67 ------------
 .../os-specific/linux/kernel/linux-rt-6.6.nix |  67 ------------
 pkgs/os-specific/linux/kernel/update-rt.sh    |  80 --------------
 pkgs/top-level/linux-kernels.nix              | 101 +++++++++++-------
 6 files changed, 63 insertions(+), 381 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-5.10.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-5.15.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-6.1.nix
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-rt-6.6.nix
 delete mode 100755 pkgs/os-specific/linux/kernel/update-rt.sh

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
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d796a2739c91..f5abf9613210 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -15,6 +15,7 @@
 # When adding a kernel:
 # - Update packageAliases.linux_latest to the latest version
 # - Update linux_latest_hardened when the patches become available
+# - If an LTS kernel, update linux_<version>_hardened and linux_rt_<version> to latest LTS and add throw aliases
 
 let
   inherit (lib) recurseIntoAttrs dontRecurseIntoAttrs;
@@ -75,6 +76,48 @@ let
       ];
       isHardened = true;
     };
+
+  realtimeKernelFor =
+    kernel': overrides:
+    let
+      kernel = kernel'.override overrides;
+      version = kernel.version;
+    in
+    kernel.override {
+      argsOverride = {
+        pname = "linux-rt";
+      };
+      structuredExtraConfig =
+        with lib.kernel;
+        (
+          {
+            # Enable expert mode (required by PREEMPT_RT, see kernel/Kconfig.preempt)
+            EXPERT = yes;
+            # Enable PREEMPT_RT
+            PREEMPT_RT = yes;
+          }
+          // (lib.optionalAttrs (lib.versionAtLeast version "6.12" && lib.versionOlder version "6.13") {
+            # Fix error: option not set correctly: PREEMPT_VOLUNTARY (wanted 'y', got 'n').
+            PREEMPT_VOLUNTARY = lib.mkForce no; # PREEMPT_RT and PREEMPT_VOLUNTARY are incompatible
+          })
+          // (lib.optionalAttrs (lib.versionAtLeast version "6.13") {
+            # Fix error: option not set correctly: PREEMPT (wanted 'n', got 'y').
+            PREEMPT = lib.mkForce yes;
+            # Fix error: error: unused option: PREEMPT_VOLUNTARY
+            PREEMPT_VOLUNTARY = lib.mkForce unset;
+          })
+          // (lib.optionalAttrs (lib.versionAtLeast version "6.12") {
+            # i915 GVT is incompatible with PREEMPT_RT
+            # https://lists.freedesktop.org/archives/intel-gfx/2022-February/289691.html
+            DRM_I915_GVT = lib.mkForce unset;
+            DRM_I915_GVT_KVMGT = lib.mkForce unset;
+          })
+          // (lib.optionalAttrs (lib.versionOlder version "6.12") {
+            # Fix error: unused option: RT_GROUP_SCHED.
+            RT_GROUP_SCHED = lib.mkForce (option no); # Removed by sched-disable-rt-group-sched-on-rt.patch.
+          })
+        );
+    };
 in
 {
   kernelPatches = callPackage ../os-specific/linux/kernel/patches.nix { };
@@ -132,14 +175,6 @@ in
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
@@ -148,14 +183,6 @@ in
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
@@ -164,14 +191,6 @@ in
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
@@ -180,14 +199,6 @@ in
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
@@ -276,6 +287,12 @@ in
           ];
         };
 
+        linux_rt_6_12 = realtimeKernelFor kernels.linux_6_12 { };
+
+        linux_rt = realtimeKernelFor packageAliases.linux_default.kernel { };
+
+        linux_rt_latest = realtimeKernelFor packageAliases.linux_latest.kernel { };
+
         linux_6_12_hardened = hardenedKernelFor kernels.linux_6_12 { };
 
         linux_hardened = hardenedKernelFor packageAliases.linux_default.kernel { };
@@ -299,6 +316,11 @@ in
         linux_6_1_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
         linux_6_6_hardened = throw "linux_hardened on nixpkgs only contains latest stable and latest LTS";
 
+        linux_rt_5_10 = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
+        linux_rt_5_15_hardened = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
+        linux_rt_6_1_hardened = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
+        linux_rt_6_6_hardened = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
+
         linux_4_19_hardened = throw "linux 4.19 was removed because it will reach its end of life within 24.11";
         linux_5_4_hardened = throw "linux_5_4_hardened was removed because it was broken";
         linux_6_9_hardened = throw "linux 6.9 was removed because it has reached its end of life upstream";
@@ -747,10 +769,9 @@ in
 
   rtPackages = {
     # realtime kernel packages
-    linux_rt_5_10 = packagesFor kernels.linux_rt_5_10;
-    linux_rt_5_15 = packagesFor kernels.linux_rt_5_15;
-    linux_rt_6_1 = packagesFor kernels.linux_rt_6_1;
-    linux_rt_6_6 = packagesFor kernels.linux_rt_6_6;
+    linux_rt_6_12 = packagesFor kernels.linux_rt_6_12;
+    linux_rt = packagesFor kernels.linux_rt;
+    linux_rt_latest = packagesFor kernels.linux_rt_latest;
   }
   // lib.optionalAttrs config.allowAliases {
     linux_rt_5_4 = throw "linux_rt 5.4 was removed because it will reach its end of life within 25.11"; # Added 2025-10-22
@@ -807,11 +828,15 @@ in
     linux_default = packages.linux_6_12;
     # Update this when adding the newest kernel major version!
     linux_latest = packages.linux_6_18;
-    linux_rt_default = packages.linux_rt_5_15;
-    linux_rt_latest = packages.linux_rt_6_6;
   }
   // lib.optionalAttrs config.allowAliases {
     linux_mptcp = throw "'linux_mptcp' has been moved to https://github.com/teto/mptcp-flake";
+    linux_rt_default = throw "'packageAliases.linux_rt_default' has been moved to 'packages.linux_rt'";
+    linux_rt_latest = throw "'packageAliases.linux_rt_latest' has been moved to 'packages.linux_rt_latest'";
+    linux_rt_5_10 = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
+    linux_rt_5_15_hardened = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
+    linux_rt_6_1_hardened = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
+    linux_rt_6_6_hardened = throw "linux_rt on nixpkgs only contains latest stable and latest LTS";
   };
 
   manualConfig = callPackage ../os-specific/linux/kernel/build.nix { };
