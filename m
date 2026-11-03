From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 7.3-rc7 -> 7.4-rc1
Date: Tue, 03 Nov 2026 23:47:30 +0000
Message-ID: <582894.patch.2524586a6a02@nixpkgs.nixlore.dev>
In-Reply-To: <582894@nixpkgs.nixlore.dev>
References: <582894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582894/commits/2524586a6a020ea39333779a078fc51aec8a8347
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 13 ++++++++-----
 pkgs/os-specific/linux/kernel/kernels-org.json  |  4 ++--
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 97308e82e99d..06daa5200f42 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -605,6 +605,8 @@ let
       # Do not enable Nova drivers, which are still WIP. This is the Kconfig default.
       NOVA_CORE = whenAtLeast "6.15" no;
       DRM_NOVA = whenAtLeast "6.16" no;
+
+      ANDROID_BINDER_IPC_RUST = whenAtLeast "7.4" yes;
     };
 
     sound = {
@@ -1001,7 +1003,7 @@ let
       KVM_ASYNC_PF = lib.mkIf (with stdenv.hostPlatform; isS390 || isx86) yes;
       KVM_GENERIC_DIRTYLOG_READ_PROTECT = yes;
       KVM_GUEST = lib.mkIf (with stdenv.hostPlatform; isPower || isx86) yes;
-      KVM_MMIO = yes;
+      KVM_MMIO = whenOlder "7.4" yes;
       KVM_VFIO = yes;
       KSM = yes;
       VIRT_DRIVERS = yes;
@@ -1441,11 +1443,11 @@ let
 
         FSL_MC_UAPI_SUPPORT = lib.mkIf (stdenv.hostPlatform.system == "aarch64-linux") yes;
 
-        ANDROID_BINDER_IPC = {
+        ANDROID_BINDER_IPC = whenOlder "7.4" {
           optional = true;
           tristate = "y";
         };
-        ANDROID_BINDERFS = {
+        ANDROID_BINDERFS = whenOlder "7.4" {
           optional = true;
           tristate = "y";
         };
@@ -1482,8 +1484,9 @@ let
         WATCH_QUEUE = yes;
 
         # Enable coreboot firmware drivers.
-        # While these are called CONFIG_GOOGLE_*, they apply to coreboot systems in general.
-        GOOGLE_FIRMWARE = yes;
+        # Before 7.4 these were called CONFIG_GOOGLE_*, but they apply to coreboot systems in general.
+        GOOGLE_FIRMWARE = whenOlder "7.4" yes;
+        COREBOOT_FIRMWARE = whenAtLeast "7.4" yes;
 
         # Disabled by default on POWER
         ATA_BMDMA = yes;
diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 80019be8bb8f..7c6c6db2849f 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "7.3-rc7",
-        "hash": "sha256:119ld4v32ydw63yj5jd15i9gmh3h3lbz3mvdrfnz9m6szyzsbm3g",
+        "version": "7.4-rc1",
+        "hash": "sha256:05jlqb9b7risa80zr78y7vxa7avii0pdmmlh1d994vr3vf0a0hrs",
         "lts": false
     },
     "6.1": {
