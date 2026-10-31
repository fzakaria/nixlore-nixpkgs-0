From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux_xanmod: move files to a new sub-directory
Date: Sat, 31 Oct 2026 08:07:49 +0000
Message-ID: <581296.patch.1e203eb37921@nixpkgs.nixlore.dev>
In-Reply-To: <581296@nixpkgs.nixlore.dev>
References: <581296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581296/commits/1e203eb3792102f61c42f112c57f170936dc316e
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/kernel/update-xanmod.sh | 103 -------------
 .../linux/kernel/xanmod-kernels.nix           | 136 ------------------
 .../linux/kernel/xanmod/default.nix           | 136 ++++++++++++++++++
 .../os-specific/linux/kernel/xanmod/update.sh | 103 +++++++++++++
 pkgs/top-level/linux-kernels.nix              |   2 +-
 5 files changed, 240 insertions(+), 240 deletions(-)
 delete mode 100755 pkgs/os-specific/linux/kernel/update-xanmod.sh
 delete mode 100644 pkgs/os-specific/linux/kernel/xanmod-kernels.nix
 create mode 100644 pkgs/os-specific/linux/kernel/xanmod/default.nix
 create mode 100755 pkgs/os-specific/linux/kernel/xanmod/update.sh

diff --git a/pkgs/os-specific/linux/kernel/update-xanmod.sh b/pkgs/os-specific/linux/kernel/update-xanmod.sh
deleted file mode 100755
index aa749bc227d0..000000000000
--- a/pkgs/os-specific/linux/kernel/update-xanmod.sh
+++ /dev/null
@@ -1,103 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p bash nix curl jq gawk gnused nixfmt
-
-set -euo pipefail
-
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-FILE_PATH="$SCRIPT_DIR/xanmod-kernels.nix"
-
-get_old_version() {
-    local file_path="$1"
-    local variant="$2"
-
-    grep -A 2 "$variant = {" "$file_path" | grep "version =" | cut -d '"' -f 2
-}
-
-VARIANT="${1:-lts}"
-OLD_VERSION=${UPDATE_NIX_OLD_VERSION:-$(get_old_version "$FILE_PATH" "$VARIANT")}
-
-RELEASES=$(curl --silent https://gitlab.com/api/v4/projects/xanmod%2Flinux/releases)
-
-# list of URLs. latest first, oldest last
-RELEASE_URLS=$(echo "$RELEASES" | jq '.[].assets.links.[0].name')
-
-while IFS= read -r url; do
-    # Remove trailing slash
-    url="${url%/}"
-
-    # Get variant, version and suffix from url fields:
-    #                 8         9       NF
-    #                 |         |       |
-    # https://.../<variant>/<version>-<suffix>
-    release_variant=$(echo "$url" | awk -F'[/-]' '{print $8}')
-    release_version=$(echo "$url" | awk -F'[/-]' '{print $9}')
-
-    # either xanmod1 or xanmod2
-    suffix=$(echo "$url" | awk -F'[/-]' '{print $NF}')
-
-    if [[ "$release_variant" == "$VARIANT" ]]; then
-        if [[ "$release_version" == "$OLD_VERSION" ]]; then
-            echo "Xanmod $VARIANT is up-to-date: ${OLD_VERSION}"
-            exit 0
-        else
-            NEW_VERSION="$release_version"
-            SUFFIX="$suffix"
-            break
-        fi
-    fi
-done < <(echo "$RELEASE_URLS" | jq -r)
-
->&2 echo "Updating Xanmod \"$VARIANT\" from $OLD_VERSION to $NEW_VERSION ($SUFFIX)"
-
-prefetchURL() {
-    result=$(nix-build -E "with import ./. {}; fetchzip { url=\"$1\"; hash=\"\"; }" 2>&1)
-    echo "$result" | awk '/got:/ {print $NF}'
-}
-
-URL="https://gitlab.com/api/v4/projects/xanmod%2Flinux/repository/archive.tar.gz?sha=$NEW_VERSION-$SUFFIX"
-HASH="$(prefetchURL "$URL")"
-
-update_variant() {
-    local file_path="$1"
-    local variant="$2"
-    local new_version="$3"
-    local new_hash="$4"
-    local suffix="$5"
-
-    # ${variant} = {      <- range start
-    #   version = ...
-    #   hash = ...
-    #   suffix = ...
-    # };                  <- range end
-    range_start="^\s*$variant = {"
-    range_end="^\s*};"
-
-    # - Update the version and hash using sed range addresses
-    # - Remove suffix line, if it exists
-    sed -i -e "/$range_start/,/$range_end/ {
-        s|^\s*version = \".*\";|      version = \"$new_version\";|;
-        s|^\s*hash = \".*\";|      hash = \"$new_hash\";|;
-         /^\s*suffix = /d
-    }" "$file_path"
-
-    # Add suffix, if it's different than xanmod1 (the default)
-    if [[ "$suffix" != "xanmod1" ]]; then
-        sed -i -e "/$range_start/,/$range_end/ {
-            s|$range_end|      suffix = \"$suffix\";\n    };|;
-        }" "$file_path"
-    fi
-
-    # Apply proper formatting
-    nixfmt "$file_path"
-}
-
-update_variant "$FILE_PATH" "$VARIANT" "$NEW_VERSION" "$HASH" "$SUFFIX"
-
-# Customize commit
-# https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#supported-features
-COMMIT_BODY="
-- Changelog: https://dl.xanmod.org/changelog/${NEW_VERSION%.*}/ChangeLog-$NEW_VERSION-xanmod1.gz
-- Diff: https://gitlab.com/xanmod/linux/-/compare/$OLD_VERSION-xanmod1..$NEW_VERSION-xanmod1?from_project_id=51590166
-"
-
-jq -n --arg commitBody "$COMMIT_BODY" '[$ARGS.named]'
diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
deleted file mode 100644
index 4b8ba1cd7e90..000000000000
--- a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
+++ /dev/null
@@ -1,136 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  buildLinux,
-  variant,
-  ...
-}@args:
-
-let
-  # These names are how they are designated in https://xanmod.org.
-
-  # NOTE: When updating these, please also take a look at the changes done to
-  # kernel config in the xanmod version commit at
-  # https://gitlab.com/xanmod/linux/-/blob/${version}/CONFIGS/x86_64/config
-  # where version is majorMinor, e.g. 6.18 or 7.2
-  variants = {
-    # ./update-xanmod.sh lts
-    lts = {
-      version = "6.18.60";
-      hash = "sha256-Cr00tBcTVqTccLQ3Ptxx0AvxGs7vvfFT70syY+u+uUc=";
-      isLTS = true;
-    };
-    # ./update-xanmod.sh main
-    main = {
-      version = "7.2.14";
-      hash = "sha256-G1c+7IOkTr+TiMdLo3eIRboiSaWDij0dVb61clH40vY=";
-    };
-  };
-
-  # nixpkgs-update: no auto update
-
-  xanmodKernelFor =
-    {
-      version,
-      suffix ? "xanmod1",
-      hash,
-      isLTS ? false,
-    }:
-    buildLinux (
-      args
-      // rec {
-        inherit version;
-        pname = "linux-xanmod";
-        modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
-
-        src = fetchFromGitLab {
-          owner = "xanmod";
-          repo = "linux";
-          rev = modDirVersion;
-          inherit hash;
-        };
-
-        structuredExtraConfig =
-          with lib.kernel;
-          {
-            # CPUFreq governor Performance
-            CPU_FREQ_DEFAULT_GOV_PERFORMANCE = lib.mkOverride 60 yes;
-            CPU_FREQ_DEFAULT_GOV_SCHEDUTIL = lib.mkOverride 60 no;
-
-            # Preemption
-            PREEMPT = lib.mkOverride 60 yes;
-
-            # Google's BBRv3 TCP congestion Control
-            TCP_CONG_BBR = yes;
-            DEFAULT_BBR = yes;
-
-            # Preemptive tickless idle kernel
-            HZ = freeform "250";
-            HZ_250 = yes;
-            NO_HZ = no;
-            NO_HZ_FULL = lib.mkOverride 60 no;
-            NO_HZ_IDLE = yes;
-
-            # CPU idle governors favored
-            CPU_IDLE_GOV_HALTPOLL = yes; # Already enabled
-            CPU_IDLE_GOV_LADDER = yes;
-            CPU_IDLE_GOV_TEO = yes;
-
-            # RCU_BOOST and RCU_EXP_KTHREAD
-            RCU_EXPERT = yes;
-            RCU_FANOUT = freeform "64";
-            RCU_FANOUT_LEAF = freeform "16";
-            RCU_BOOST = yes;
-            RCU_BOOST_DELAY = freeform "0";
-            RCU_EXP_KTHREAD = yes;
-            RCU_NOCB_CPU = yes;
-            RCU_DOUBLE_CHECK_CB_TIME = yes;
-
-            # x86 features
-            X86_FRED = yes;
-            X86_POSTED_MSI = yes;
-
-            # Canonical's Android Binder IPC driver, built as module
-            ANDROID_BINDER_IPC = lib.mkOverride 60 module;
-            ANDROID_BINDERFS = lib.mkOverride 60 module;
-          }
-          // lib.optionalAttrs (lib.versionOlder (lib.versions.majorMinor version) "7.0") {
-            PREEMPT_VOLUNTARY = lib.mkOverride 60 no;
-          }
-          // lib.optionalAttrs (lib.versionAtLeast (lib.versions.majorMinor version) "6.13") {
-            # Lazy preemption
-            PREEMPT = lib.mkOverride 70 no;
-            PREEMPT_LAZY = yes;
-          };
-
-        extraPassthru.updateScript = {
-          command = [
-            ./update-xanmod.sh
-            variant
-          ];
-          supportedFeatures = [
-            "commit"
-          ];
-        };
-
-        inherit isLTS;
-
-        extraMeta = {
-          branch = lib.versions.majorMinor version;
-          maintainers = with lib.maintainers; [
-            moni
-            lovesegfault
-            atemu
-            zzzsy
-            eljamm
-          ];
-          teams = [ ];
-          description = "Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
-          broken = stdenv.hostPlatform.isAarch64;
-        };
-      }
-      // (args.argsOverride or { })
-    );
-in
-xanmodKernelFor variants.${variant}
diff --git a/pkgs/os-specific/linux/kernel/xanmod/default.nix b/pkgs/os-specific/linux/kernel/xanmod/default.nix
new file mode 100644
index 000000000000..4fa7ccae500a
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/xanmod/default.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  buildLinux,
+  variant,
+  ...
+}@args:
+
+let
+  # These names are how they are designated in https://xanmod.org.
+
+  # NOTE: When updating these, please also take a look at the changes done to
+  # kernel config in the xanmod version commit at
+  # https://gitlab.com/xanmod/linux/-/blob/${version}/CONFIGS/x86_64/config
+  # where version is majorMinor, e.g. 6.18 or 7.2
+  variants = {
+    # ./update-xanmod.sh lts
+    lts = {
+      version = "6.18.60";
+      hash = "sha256-Cr00tBcTVqTccLQ3Ptxx0AvxGs7vvfFT70syY+u+uUc=";
+      isLTS = true;
+    };
+    # ./update-xanmod.sh main
+    main = {
+      version = "7.2.14";
+      hash = "sha256-G1c+7IOkTr+TiMdLo3eIRboiSaWDij0dVb61clH40vY=";
+    };
+  };
+
+  # nixpkgs-update: no auto update
+
+  xanmodKernelFor =
+    {
+      version,
+      suffix ? "xanmod1",
+      hash,
+      isLTS ? false,
+    }:
+    buildLinux (
+      args
+      // rec {
+        inherit version;
+        pname = "linux-xanmod";
+        modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
+
+        src = fetchFromGitLab {
+          owner = "xanmod";
+          repo = "linux";
+          rev = modDirVersion;
+          inherit hash;
+        };
+
+        structuredExtraConfig =
+          with lib.kernel;
+          {
+            # CPUFreq governor Performance
+            CPU_FREQ_DEFAULT_GOV_PERFORMANCE = lib.mkOverride 60 yes;
+            CPU_FREQ_DEFAULT_GOV_SCHEDUTIL = lib.mkOverride 60 no;
+
+            # Preemption
+            PREEMPT = lib.mkOverride 60 yes;
+
+            # Google's BBRv3 TCP congestion Control
+            TCP_CONG_BBR = yes;
+            DEFAULT_BBR = yes;
+
+            # Preemptive tickless idle kernel
+            HZ = freeform "250";
+            HZ_250 = yes;
+            NO_HZ = no;
+            NO_HZ_FULL = lib.mkOverride 60 no;
+            NO_HZ_IDLE = yes;
+
+            # CPU idle governors favored
+            CPU_IDLE_GOV_HALTPOLL = yes; # Already enabled
+            CPU_IDLE_GOV_LADDER = yes;
+            CPU_IDLE_GOV_TEO = yes;
+
+            # RCU_BOOST and RCU_EXP_KTHREAD
+            RCU_EXPERT = yes;
+            RCU_FANOUT = freeform "64";
+            RCU_FANOUT_LEAF = freeform "16";
+            RCU_BOOST = yes;
+            RCU_BOOST_DELAY = freeform "0";
+            RCU_EXP_KTHREAD = yes;
+            RCU_NOCB_CPU = yes;
+            RCU_DOUBLE_CHECK_CB_TIME = yes;
+
+            # x86 features
+            X86_FRED = yes;
+            X86_POSTED_MSI = yes;
+
+            # Canonical's Android Binder IPC driver, built as module
+            ANDROID_BINDER_IPC = lib.mkOverride 60 module;
+            ANDROID_BINDERFS = lib.mkOverride 60 module;
+          }
+          // lib.optionalAttrs (lib.versionOlder (lib.versions.majorMinor version) "7.0") {
+            PREEMPT_VOLUNTARY = lib.mkOverride 60 no;
+          }
+          // lib.optionalAttrs (lib.versionAtLeast (lib.versions.majorMinor version) "6.13") {
+            # Lazy preemption
+            PREEMPT = lib.mkOverride 70 no;
+            PREEMPT_LAZY = yes;
+          };
+
+        extraPassthru.updateScript = {
+          command = [
+            ./update.sh
+            variant
+          ];
+          supportedFeatures = [
+            "commit"
+          ];
+        };
+
+        inherit isLTS;
+
+        extraMeta = {
+          branch = lib.versions.majorMinor version;
+          maintainers = with lib.maintainers; [
+            moni
+            lovesegfault
+            atemu
+            zzzsy
+            eljamm
+          ];
+          teams = [ ];
+          description = "Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
+          broken = stdenv.hostPlatform.isAarch64;
+        };
+      }
+      // (args.argsOverride or { })
+    );
+in
+xanmodKernelFor variants.${variant}
diff --git a/pkgs/os-specific/linux/kernel/xanmod/update.sh b/pkgs/os-specific/linux/kernel/xanmod/update.sh
new file mode 100755
index 000000000000..aa749bc227d0
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/xanmod/update.sh
@@ -0,0 +1,103 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p bash nix curl jq gawk gnused nixfmt
+
+set -euo pipefail
+
+SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+FILE_PATH="$SCRIPT_DIR/xanmod-kernels.nix"
+
+get_old_version() {
+    local file_path="$1"
+    local variant="$2"
+
+    grep -A 2 "$variant = {" "$file_path" | grep "version =" | cut -d '"' -f 2
+}
+
+VARIANT="${1:-lts}"
+OLD_VERSION=${UPDATE_NIX_OLD_VERSION:-$(get_old_version "$FILE_PATH" "$VARIANT")}
+
+RELEASES=$(curl --silent https://gitlab.com/api/v4/projects/xanmod%2Flinux/releases)
+
+# list of URLs. latest first, oldest last
+RELEASE_URLS=$(echo "$RELEASES" | jq '.[].assets.links.[0].name')
+
+while IFS= read -r url; do
+    # Remove trailing slash
+    url="${url%/}"
+
+    # Get variant, version and suffix from url fields:
+    #                 8         9       NF
+    #                 |         |       |
+    # https://.../<variant>/<version>-<suffix>
+    release_variant=$(echo "$url" | awk -F'[/-]' '{print $8}')
+    release_version=$(echo "$url" | awk -F'[/-]' '{print $9}')
+
+    # either xanmod1 or xanmod2
+    suffix=$(echo "$url" | awk -F'[/-]' '{print $NF}')
+
+    if [[ "$release_variant" == "$VARIANT" ]]; then
+        if [[ "$release_version" == "$OLD_VERSION" ]]; then
+            echo "Xanmod $VARIANT is up-to-date: ${OLD_VERSION}"
+            exit 0
+        else
+            NEW_VERSION="$release_version"
+            SUFFIX="$suffix"
+            break
+        fi
+    fi
+done < <(echo "$RELEASE_URLS" | jq -r)
+
+>&2 echo "Updating Xanmod \"$VARIANT\" from $OLD_VERSION to $NEW_VERSION ($SUFFIX)"
+
+prefetchURL() {
+    result=$(nix-build -E "with import ./. {}; fetchzip { url=\"$1\"; hash=\"\"; }" 2>&1)
+    echo "$result" | awk '/got:/ {print $NF}'
+}
+
+URL="https://gitlab.com/api/v4/projects/xanmod%2Flinux/repository/archive.tar.gz?sha=$NEW_VERSION-$SUFFIX"
+HASH="$(prefetchURL "$URL")"
+
+update_variant() {
+    local file_path="$1"
+    local variant="$2"
+    local new_version="$3"
+    local new_hash="$4"
+    local suffix="$5"
+
+    # ${variant} = {      <- range start
+    #   version = ...
+    #   hash = ...
+    #   suffix = ...
+    # };                  <- range end
+    range_start="^\s*$variant = {"
+    range_end="^\s*};"
+
+    # - Update the version and hash using sed range addresses
+    # - Remove suffix line, if it exists
+    sed -i -e "/$range_start/,/$range_end/ {
+        s|^\s*version = \".*\";|      version = \"$new_version\";|;
+        s|^\s*hash = \".*\";|      hash = \"$new_hash\";|;
+         /^\s*suffix = /d
+    }" "$file_path"
+
+    # Add suffix, if it's different than xanmod1 (the default)
+    if [[ "$suffix" != "xanmod1" ]]; then
+        sed -i -e "/$range_start/,/$range_end/ {
+            s|$range_end|      suffix = \"$suffix\";\n    };|;
+        }" "$file_path"
+    fi
+
+    # Apply proper formatting
+    nixfmt "$file_path"
+}
+
+update_variant "$FILE_PATH" "$VARIANT" "$NEW_VERSION" "$HASH" "$SUFFIX"
+
+# Customize commit
+# https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#supported-features
+COMMIT_BODY="
+- Changelog: https://dl.xanmod.org/changelog/${NEW_VERSION%.*}/ChangeLog-$NEW_VERSION-xanmod1.gz
+- Diff: https://gitlab.com/xanmod/linux/-/compare/$OLD_VERSION-xanmod1..$NEW_VERSION-xanmod1?from_project_id=51590166
+"
+
+jq -n --arg commitBody "$COMMIT_BODY" '[$ARGS.named]'
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a91b74e41b09..88bce0501be3 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -119,7 +119,7 @@ in
         };
 
         # This contains the variants of the XanMod kernel
-        xanmodKernels = callPackage ../os-specific/linux/kernel/xanmod-kernels.nix;
+        xanmodKernels = callPackage ../os-specific/linux/kernel/xanmod;
 
         linux_xanmod = xanmodKernels {
           variant = "lts";
