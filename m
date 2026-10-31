From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linux_xanmod: move structuredExtraConfig to a seprate file
Date: Sat, 31 Oct 2026 08:07:50 +0000
Message-ID: <581296.patch.d72896341ada@nixpkgs.nixlore.dev>
In-Reply-To: <581296@nixpkgs.nixlore.dev>
References: <581296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581296/commits/d72896341ada03e81a9d2095d12a2dfefcd55faa
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/xanmod/default.nix           | 58 ++---------------
 .../kernel/xanmod/structured-extra-config.nix | 62 +++++++++++++++++++
 2 files changed, 68 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/xanmod/structured-extra-config.nix

diff --git a/pkgs/os-specific/linux/kernel/xanmod/default.nix b/pkgs/os-specific/linux/kernel/xanmod/default.nix
index 4fa7ccae500a..6a8f79de1a7c 100644
--- a/pkgs/os-specific/linux/kernel/xanmod/default.nix
+++ b/pkgs/os-specific/linux/kernel/xanmod/default.nix
@@ -51,58 +51,12 @@ let
           inherit hash;
         };
 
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
+        structuredExtraConfig = import ./structured-extra-config.nix {
+          inherit
+            lib
+            version
+            ;
+        };
 
         extraPassthru.updateScript = {
           command = [
diff --git a/pkgs/os-specific/linux/kernel/xanmod/structured-extra-config.nix b/pkgs/os-specific/linux/kernel/xanmod/structured-extra-config.nix
new file mode 100644
index 000000000000..bc3bb798be95
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/xanmod/structured-extra-config.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  version,
+}:
+let
+  inherit (lib.kernel)
+    freeform
+    module
+    no
+    yes
+    ;
+in
+{
+  # CPUFreq governor Performance
+  CPU_FREQ_DEFAULT_GOV_PERFORMANCE = lib.mkOverride 60 yes;
+  CPU_FREQ_DEFAULT_GOV_SCHEDUTIL = lib.mkOverride 60 no;
+
+  # Preemption
+  PREEMPT = lib.mkOverride 60 yes;
+
+  # Google's BBRv3 TCP congestion Control
+  TCP_CONG_BBR = yes;
+  DEFAULT_BBR = yes;
+
+  # Preemptive tickless idle kernel
+  HZ = freeform "250";
+  HZ_250 = yes;
+  NO_HZ = no;
+  NO_HZ_FULL = lib.mkOverride 60 no;
+  NO_HZ_IDLE = yes;
+
+  # CPU idle governors favored
+  CPU_IDLE_GOV_HALTPOLL = yes; # Already enabled
+  CPU_IDLE_GOV_LADDER = yes;
+  CPU_IDLE_GOV_TEO = yes;
+
+  # RCU_BOOST and RCU_EXP_KTHREAD
+  RCU_EXPERT = yes;
+  RCU_FANOUT = freeform "64";
+  RCU_FANOUT_LEAF = freeform "16";
+  RCU_BOOST = yes;
+  RCU_BOOST_DELAY = freeform "0";
+  RCU_EXP_KTHREAD = yes;
+  RCU_NOCB_CPU = yes;
+  RCU_DOUBLE_CHECK_CB_TIME = yes;
+
+  # x86 features
+  X86_FRED = yes;
+  X86_POSTED_MSI = yes;
+
+  # Canonical's Android Binder IPC driver, built as module
+  ANDROID_BINDER_IPC = lib.mkOverride 60 module;
+  ANDROID_BINDERFS = lib.mkOverride 60 module;
+}
+// lib.optionalAttrs (lib.versionOlder (lib.versions.majorMinor version) "7.0") {
+  PREEMPT_VOLUNTARY = lib.mkOverride 60 no;
+}
+// lib.optionalAttrs (lib.versionAtLeast (lib.versions.majorMinor version) "6.13") {
+  # Lazy preemption
+  PREEMPT = lib.mkOverride 70 no;
+  PREEMPT_LAZY = yes;
+}
