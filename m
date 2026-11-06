From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 7.3-rc7 -> 7.4-rc1
Date: Fri, 06 Nov 2026 21:50:13 +0000
Message-ID: <584171.patch.8c7f5ee8bf09@nixpkgs.nixlore.dev>
In-Reply-To: <584171@nixpkgs.nixlore.dev>
References: <584171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584171/commits/8c7f5ee8bf0925a3b50fd9a93144a686447fcf51
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2524586a6a020ea39333779a078fc51aec8a8347)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 13 ++++++++-----
 pkgs/os-specific/linux/kernel/kernels-org.json  |  4 ++--
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index a65e5839af5a..2eea3d604a41 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -612,6 +612,8 @@ let
       # Do not enable Nova drivers, which are still WIP. This is the Kconfig default.
       NOVA_CORE = whenAtLeast "6.15" no;
       DRM_NOVA = whenAtLeast "6.16" no;
+
+      ANDROID_BINDER_IPC_RUST = whenAtLeast "7.4" yes;
     };
 
     sound = {
@@ -990,7 +992,7 @@ let
       KVM_ASYNC_PF = lib.mkIf (with stdenv.hostPlatform; isS390 || isx86) yes;
       KVM_GENERIC_DIRTYLOG_READ_PROTECT = yes;
       KVM_GUEST = lib.mkIf (with stdenv.hostPlatform; isPower || isx86) yes;
-      KVM_MMIO = yes;
+      KVM_MMIO = whenOlder "7.4" yes;
       KVM_VFIO = yes;
       KSM = yes;
       VIRT_DRIVERS = yes;
@@ -1444,11 +1446,11 @@ let
           optional = true;
           tristate = whenBetween "5.0" "5.19" "y";
         };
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
index 9d82a7d994f0..a6bae9b60608 100644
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
