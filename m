From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] electron_42: fix build w/ glibc-2.44
Date: Wed, 23 Sep 2026 07:02:27 +0000
Message-ID: <566094.patch.85f87c51d67c@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/85f87c51d67caf1c13de83a949801efa6373ee63
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344146127

Electron 43+ have a Chromium codebase that is new enough to contain the
patch in question.
---
 pkgs/development/tools/electron/common.nix    |  3 +-
 .../electron/fix-electron42-glibc-2.43.patch  | 67 +++++++++++++++++++
 2 files changed, 69 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/electron/fix-electron42-glibc-2.43.patch

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 5b72914afc4c..1d63d94bb7c4 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -111,7 +111,8 @@ in
     ++
       # Restore fake libGLESv2.so which is patchelf'd by the chromium derivation
       lib.optional (lib.versionAtLeast info.version "44")
-        ./0001-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch;
+        ./0001-Revert-build-stop-shipping-dummy-ANGLE-libs-in-Linux.patch
+    ++ lib.optional (lib.versionOlder info.version "43") ./fix-electron42-glibc-2.43.patch;
 
   postPatch = ''
     mkdir -p third_party/jdk/current/bin
diff --git a/pkgs/development/tools/electron/fix-electron42-glibc-2.43.patch b/pkgs/development/tools/electron/fix-electron42-glibc-2.43.patch
new file mode 100644
index 000000000000..27ca436c2b52
--- /dev/null
+++ b/pkgs/development/tools/electron/fix-electron42-glibc-2.43.patch
@@ -0,0 +1,67 @@
+From 83a9ccb1265dcdeeb8bf17205e00b751f86641d3 Mon Sep 17 00:00:00 2001
+From: Ho Cheung <hocheung@chromium.org>
+Date: Tue, 21 Apr 2026 08:19:53 -0700
+Subject: [PATCH] [sandbox] Fix SYS_SECCOMP conflict with newer glibc
+
+glibc now exposes SYS_SECCOMP in signal headers, which conflicts with
+Chromium's fallback macro in linux_seccomp.h.
+
+Stop defining SYS_SECCOMP in the public compat header and use a local
+fallback in trap.cc instead.
+
+Test: Tested on an Ubuntu 26.04 container using use_sysroot = false.
+Bug: 456218403
+Change-Id: I73ddfa85453dd9d524b64b4c1bca4f95b82c9f2b
+Reviewed-on: https://chromium-review.googlesource.com/c/chromium/src/+/7781604
+Reviewed-by: Elly <ellyjones@chromium.org>
+Commit-Queue: Aaron Teo <hocheung@chromium.org>
+Cr-Commit-Position: refs/heads/main@{#1618207}
+---
+
+diff --git a/sandbox/linux/seccomp-bpf/trap.cc b/sandbox/linux/seccomp-bpf/trap.cc
+index 1316786d..212e80e 100644
+--- a/sandbox/linux/seccomp-bpf/trap.cc
++++ b/sandbox/linux/seccomp-bpf/trap.cc
+@@ -29,6 +29,12 @@
+ 
+ namespace {
+ 
++#if defined(SYS_SECCOMP)
++constexpr int kSigsysSeccompCode = SYS_SECCOMP;
++#else
++constexpr int kSigsysSeccompCode = 1;
++#endif
++
+ struct arch_sigsys {
+   // RAW_PTR_EXCLUSION: Points to a code address given to us by the kernel.
+   RAW_PTR_EXCLUSION void* ip;
+@@ -151,7 +157,7 @@
+   // Various sanity checks to make sure we actually received a signal
+   // triggered by a BPF filter. If something else triggered SIGSYS
+   // (e.g. kill()), there is really nothing we can do with this signal.
+-  if (nr != LINUX_SIGSYS || info->si_code != SYS_SECCOMP || !ctx ||
++  if (nr != LINUX_SIGSYS || info->si_code != kSigsysSeccompCode || !ctx ||
+       info->si_errno <= 0 ||
+       static_cast<size_t>(info->si_errno) > trap_array_size_) {
+     // ATI drivers seem to send SIGSYS, so this cannot be FATAL.
+@@ -162,7 +168,6 @@
+     return;
+   }
+ 
+-
+   // Obtain the siginfo information that is specific to SIGSYS.
+   struct arch_sigsys sigsys;
+ #if defined(si_call_addr)
+diff --git a/sandbox/linux/system_headers/linux_seccomp.h b/sandbox/linux/system_headers/linux_seccomp.h
+index 8690a96..8ebf4045 100644
+--- a/sandbox/linux/system_headers/linux_seccomp.h
++++ b/sandbox/linux/system_headers/linux_seccomp.h
+@@ -214,8 +214,4 @@
+ #define SECCOMP_RET_INVALID 0x00010000U  // Illegal return value
+ #endif
+ 
+-#ifndef SYS_SECCOMP
+-#define SYS_SECCOMP                   1
+-#endif
+-
+ #endif  // SANDBOX_LINUX_SYSTEM_HEADERS_LINUX_SECCOMP_H_
