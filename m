From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_zen: remove
Date: Thu, 10 Sep 2026 22:54:07 +0000
Message-ID: <562012.patch.a6e188bbd632@nixpkgs.nixlore.dev>
In-Reply-To: <562012@nixpkgs.nixlore.dev>
References: <562012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562012/commits/a6e188bbd632a468e146233fcd8f1eab6192f03d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isn't maintained to the standards people expect of kernels in nixpkgs
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 pkgs/os-specific/linux/kernel/build.nix       |   4 -
 pkgs/os-specific/linux/kernel/generic.nix     |   2 -
 pkgs/os-specific/linux/kernel/update-zen.py   | 117 ------------------
 pkgs/os-specific/linux/kernel/zen-kernels.nix | 102 ---------------
 pkgs/os-specific/linux/sysdig/default.nix     |   2 +-
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   4 -
 pkgs/top-level/linux-kernels.nix              |  11 +-
 9 files changed, 7 insertions(+), 239 deletions(-)
 delete mode 100755 pkgs/os-specific/linux/kernel/update-zen.py
 delete mode 100644 pkgs/os-specific/linux/kernel/zen-kernels.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0b5a1510dd29..098b85f929f0 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -183,6 +183,8 @@
 
 - A number of options for `services.llama-cpp` have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
 
+- `linux_zen` kernel has been removed due to a lack of maintenance.
+
 - The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in `xdg.portal` module.
   Instead the `XDG_DATA_DIRS` environment variable is used to find xdg-portals.
 
diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 0e1b774515d7..dcf43eab4488 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -87,9 +87,6 @@ lib.makeOverridable (
     # Extra meta attributes
     extraMeta ? { },
 
-    # for module compatibility
-    isZen ? false,
-
     # Whether to utilize the controversial import-from-derivation feature to parse the config
     allowImportFromDerivation ? false,
     features ? { },
@@ -511,7 +508,6 @@ lib.makeOverridable (
         commonMakeFlags
         ;
       inherit
-        isZen
         withRust
         # Forwarded into passthru so features survive kernel.override() call chains
         # used by the NixOS module system (see boot.kernelPackages apply in kernel.nix).
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 284f3f1e1820..361b65a3587a 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -83,7 +83,6 @@ lib.makeOverridable (
     buildDTBs ? null,
 
     isLTS ? false,
-    isZen ? false,
 
     autoModules ? true,
     # TODO: Remove this default?
@@ -330,7 +329,6 @@ lib.makeOverridable (
             structuredExtraConfig
             extraMakeFlags
             isLTS
-            isZen
             ;
 
           # Adds dependencies needed to edit the config:
diff --git a/pkgs/os-specific/linux/kernel/update-zen.py b/pkgs/os-specific/linux/kernel/update-zen.py
deleted file mode 100755
index cf33df902057..000000000000
--- a/pkgs/os-specific/linux/kernel/update-zen.py
+++ /dev/null
@@ -1,117 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i python3 -p python3 nix nix-prefetch-git
-
-import fileinput
-import json
-import os
-import sys
-import re
-import subprocess
-
-from datetime import datetime
-from urllib.request import urlopen, Request
-
-
-def panic(exc):
-    raise Exception(exc)
-
-
-DIR = os.path.dirname(os.path.abspath(__file__))
-HEADERS = {'Accept': 'application/vnd.github.v3+json'}
-
-
-def github_api_request(endpoint):
-    base_url = 'https://api.github.com/'
-    request = Request(base_url + endpoint, headers=HEADERS)
-    with urlopen(request) as http_response:
-        return json.loads(http_response.read().decode('utf-8'))
-
-
-def get_commit_date(repo, sha):
-    url = f'https://api.github.com/repos/{repo}/commits/{sha}'
-    request = Request(url, headers=HEADERS)
-    with urlopen(request) as http_response:
-        commit = json.loads(http_response.read().decode())
-        date = commit['commit']['committer']['date'].rstrip('Z')
-        date = datetime.fromisoformat(date).date().isoformat()
-        return 'unstable-' + date
-
-
-def nix_prefetch_git(url, rev):
-    """Prefetches the requested Git revision (incl. submodules) of the given repository URL."""
-    print(f'nix-prefetch-git {url} {rev}')
-    out = subprocess.check_output([
-        'nix-prefetch-git', '--quiet',
-        '--url', url,
-        '--rev', rev,
-        '--fetch-submodules'])
-    return json.loads(out)['sha256']
-
-
-def nix_prefetch_url(url, unpack=False):
-    """Prefetches the content of the given URL."""
-    print(f'nix-prefetch-url {url}')
-    options = ['--type', 'sha256']
-    if unpack:
-        options += ['--unpack']
-    out = subprocess.check_output(['nix-prefetch-url'] + options + [url])
-    return out.decode('utf-8').rstrip()
-
-
-def update_file(relpath, version, suffix, sha256):
-    file_path = os.path.join(DIR, relpath)
-    with fileinput.FileInput(file_path, inplace=True) as f:
-        for line in f:
-            result = line
-            result = re.sub(
-                r'^(\s*)version = ".+";',
-                fr'\1version = "{version}";',
-                result)
-            result = re.sub(
-                r'^(\s*)suffix = ".+";',
-                fr'\1suffix = "{suffix}";',
-                result)
-            result = re.sub(
-                r'^(\s*)sha256 = ".+";',
-                fr'\1sha256 = "{sha256}";',
-                result)
-            print(result, end='')
-
-
-def read_file(relpath):
-    file_path = os.path.join(DIR, relpath)
-    re_version = re.compile(r'^\s*version = "(.+)";')
-    re_suffix = re.compile(r'^\s*suffix = "(.+)";')
-    version = None
-    suffix = None
-    with fileinput.FileInput(file_path, mode='r') as f:
-        for line in f:
-            version_match = re_version.match(line)
-            if version_match:
-                version = version_match.group(1)
-                continue
-
-            suffix_match = re_suffix.match(line)
-            if suffix_match:
-                suffix = suffix_match.group(1)
-                continue
-
-            if version and suffix:
-                break
-    return version, suffix
-
-
-if __name__ == "__main__":
-    pattern = re.compile(fr"v(\d+\.\d+\.?\d*)-(zen\d+)")
-    zen_tags = github_api_request('repos/zen-kernel/zen-kernel/releases')
-    for tag in zen_tags:
-        zen_match = pattern.match(tag['tag_name'])
-        if zen_match:
-            zen_tag = zen_match.group(0)
-            zen_version = zen_match.group(1)
-            zen_suffix = zen_match.group(2)
-            break
-    old_version, old_suffix = read_file('zen-kernels.nix')
-    if old_version != zen_version or old_suffix != zen_suffix:
-        zen_hash = nix_prefetch_git('https://github.com/zen-kernel/zen-kernel.git', zen_tag)
-        update_file('zen-kernels.nix', zen_version, zen_suffix, zen_hash)
diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
deleted file mode 100644
index 97936934c1be..000000000000
--- a/pkgs/os-specific/linux/kernel/zen-kernels.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  buildLinux,
-  ...
-}@args:
-
-let
-  # Default priority is 100 for common kernel options (see common-config.nix
-  # file), we need something lower to override them, but we still want users to
-  # override options if they need using lib.mkForce (that has 50 priority)
-  mkKernelOverride = lib.mkOverride 90;
-
-  suffix = "zen2";
-in
-
-buildLinux (
-  args
-  // rec {
-    version = "7.2.4";
-    pname = "linux-zen";
-    modDirVersion = lib.versions.pad 3 "${version}-${suffix}";
-    isZen = true;
-
-    src = fetchFromGitHub {
-      owner = "zen-kernel";
-      repo = "zen-kernel";
-      rev = "v${version}-${suffix}";
-      sha256 = "1n8597gzym8fm9d18k4wczmngjg9id7dqgi8y8ak53iy6q0pwlsv";
-    };
-
-    # This is based on the following source:
-    # https://gitlab.archlinux.org/archlinux/packaging/packages/linux-zen/-/blob/main/config
-    # The list below is not exhaustive, so the kernel probably doesn't match
-    # the upstream, but should bring most of the improvements that will be
-    # expected by users
-    structuredExtraConfig = with lib.kernel; {
-      # Zen Interactive tuning
-      ZEN_INTERACTIVE = yes;
-
-      # FQ-Codel Packet Scheduling
-      NET_SCH_DEFAULT = yes;
-      DEFAULT_FQ_CODEL = yes;
-
-      # Preempt (low-latency)
-      PREEMPT = mkKernelOverride yes;
-      PREEMPT_LAZY = mkKernelOverride no;
-
-      # Preemptible tree-based hierarchical RCU
-      TREE_RCU = yes;
-      PREEMPT_RCU = yes;
-      RCU_EXPERT = yes;
-      TREE_SRCU = yes;
-      TASKS_RCU_GENERIC = yes;
-      TASKS_RCU = yes;
-      TASKS_RUDE_RCU = yes;
-      TASKS_TRACE_RCU = yes;
-      RCU_STALL_COMMON = yes;
-      RCU_NEED_SEGCBLIST = yes;
-      RCU_FANOUT = freeform "64";
-      RCU_FANOUT_LEAF = freeform "16";
-      RCU_BOOST = yes;
-      RCU_BOOST_DELAY = option (freeform "500");
-      RCU_NOCB_CPU = yes;
-      RCU_LAZY = yes;
-      RCU_DOUBLE_CHECK_CB_TIME = yes;
-
-      # BFQ I/O scheduler
-      IOSCHED_BFQ = mkKernelOverride yes;
-
-      # Futex WAIT_MULTIPLE implementation for Wine / Proton Fsync.
-      FUTEX = yes;
-      FUTEX_PI = yes;
-
-      # NT synchronization primitive emulation
-      NTSYNC = yes;
-
-      # Preemptive Full Tickless Kernel at 1000Hz
-      HZ = freeform "1000";
-      HZ_1000 = yes;
-    };
-
-    extraPassthru.updateScript = [
-      ./update-zen.py
-    ];
-
-    extraMeta = {
-      branch = lib.versions.majorMinor version + "/master";
-      maintainers = with lib.maintainers; [
-        thiagokokada
-        jerrysm64
-        axertheaxe
-      ];
-      teams = [ ];
-      description = "Built using the best configuration and kernel sources for desktop, multimedia, and gaming workloads.";
-      broken = stdenv.hostPlatform.isAarch64;
-    };
-
-  }
-  // (args.argsOverride or { })
-)
diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index bbf03f18e69c..d6d243898669 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -187,7 +187,7 @@ stdenv.mkDerivation {
     ];
     maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    broken = kernel != null && ((lib.versionOlder kernel.version "4.14") || kernel.isZen);
+    broken = kernel != null && (lib.versionOlder kernel.version "4.14");
     homepage = "https://sysdig.com/opensource/";
     downloadPage = "https://github.com/draios/sysdig/releases";
   };
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3d10b5887563..8c73687205a9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1499,6 +1499,7 @@ mapAliases {
   linux_rpi02w = linuxKernel.kernels.linux_rpi3;
   linux_rpi3 = linuxKernel.kernels.linux_rpi3;
   linux_rpi4 = linuxKernel.kernels.linux_rpi4;
+  linux_zen = throw "linux_zen has been removed due to lack of maintenance"; # Added 2026-09-10
   linuxPackages-libre = throw "linux_libre has been removed due to lack of maintenance"; # Added 2025-10-01
   linuxPackages-rt = throw "linuxPackages-rt has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages-rt_latest = throw "linuxPackages-rt_latest has been removed due to lack of maintenance"; # Added 2026-03-24
@@ -1543,6 +1544,7 @@ mapAliases {
   linuxPackages_rt_6_1 = throw "linuxPackages_rt_6_1 has been removed due to lack of maintenance"; # Added 2026-03-24
   linuxPackages_xen_dom0 = throw "'linuxPackages_xen_dom0' has been renamed to/replaced by 'linuxPackages'"; # Converted to throw 2025-10-27
   linuxPackages_xen_dom0_hardened = throw "'linuxPackages_xen_dom0_hardened' has been renamed to/replaced by 'linuxPackages_hardened'"; # Converted to throw 2025-10-27
+  linuxPackages_zen = throw "linuxPackages_zen has been removed due to lack of maintenance"; # Added 2026-09-10
   linuxstopmotion = throw "'linuxstopmotion' has been renamed to/replaced by 'stopmotion'"; # Converted to throw 2025-10-27
   liquidfun = throw "liquidfun has been removed, as it has failed to build (and so presumed unused) for 10 years"; # Added 2025-12-19
   Literate = throw "'Literate' has been renamed to/replaced by 'literate'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6aa45df9de36..adaef5b9cbf6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7739,10 +7739,6 @@ with pkgs;
   linuxPackages_testing = linuxKernel.packages.linux_testing;
   linux_testing = linuxKernel.kernels.linux_testing;
 
-  # zen-kernel
-  linuxPackages_zen = linuxKernel.packages.linux_zen;
-  linux_zen = linuxPackages_zen.kernel;
-
   # XanMod kernel
   linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
   linux_xanmod = linuxKernel.kernels.linux_xanmod;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d3fa965d9516..3c391b6ca3b2 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -119,13 +119,6 @@ in
 
         linux_latest = packageAliases.linux_latest.kernel;
 
-        linux_zen = callPackage ../os-specific/linux/kernel/zen-kernels.nix {
-          kernelPatches = [
-            kernelPatches.bridge_stp_helper
-            kernelPatches.request_key_helper
-          ];
-        };
-
         # This contains the variants of the XanMod kernel
         xanmodKernels = callPackage ../os-specific/linux/kernel/xanmod-kernels.nix;
 
@@ -153,6 +146,7 @@ in
       }
       // lib.optionalAttrs config.allowAliases {
         linux_lqx = throw "linux_lqx has been removed due to lack of maintenance";
+        linux_zen = throw "linux_zen has been removed due to lack of maintenance";
         linux_libre = throw "linux_libre has been removed due to lack of maintenance";
         linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
 
@@ -270,7 +264,6 @@ in
         # to help determine module compatibility
         inherit (kernel)
           isLTS
-          isZen
           ;
         inherit (kernel) kernelOlder kernelAtLeast;
         kernelModuleMakeFlags = self.kernel.commonMakeFlags ++ [
@@ -691,13 +684,13 @@ in
       # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
       linux_testing = packagesFor kernels.linux_testing;
 
-      linux_zen = recurseIntoAttrs (packagesFor kernels.linux_zen);
       linux_xanmod = recurseIntoAttrs (packagesFor kernels.linux_xanmod);
       linux_xanmod_stable = recurseIntoAttrs (packagesFor kernels.linux_xanmod_stable);
       linux_xanmod_latest = recurseIntoAttrs (packagesFor kernels.linux_xanmod_latest);
     }
     // lib.optionalAttrs config.allowAliases {
       linux_lqx = throw "linux_lqx has been removed due to lack of maintenance";
+      linux_zen = throw "linux_zen has been removed due to lack of maintenance";
       linux_libre = throw "linux_libre has been removed due to lack of maintenance";
       linux_latest_libre = throw "linux_latest_libre has been removed due to lack of maintenance";
 
