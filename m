From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-hypervisor: 53.0 -> 54.0
Date: Wed, 14 Oct 2026 21:16:34 +0000
Message-ID: <574147.patch.e1a1cb0b96d1@nixpkgs.nixlore.dev>
In-Reply-To: <574147@nixpkgs.nixlore.dev>
References: <574147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574147/commits/e1a1cb0b96d16dd60ade97b28736fd223808da39
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloud-hypervisor/cloud-hypervisor/compare/v53.0...v54.0

Changelog: https://github.com/cloud-hypervisor/cloud-hypervisor/releases/tag/v54.0
---
 .../cl/cloud-hypervisor/musl-1.2.6.patch      | 50 -------------------
 pkgs/by-name/cl/cloud-hypervisor/package.nix  | 10 ++--
 2 files changed, 3 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/cl/cloud-hypervisor/musl-1.2.6.patch

diff --git a/pkgs/by-name/cl/cloud-hypervisor/musl-1.2.6.patch b/pkgs/by-name/cl/cloud-hypervisor/musl-1.2.6.patch
deleted file mode 100644
index 6cb799ff9ed9..000000000000
--- a/pkgs/by-name/cl/cloud-hypervisor/musl-1.2.6.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From b28ec4cda06af1afe378783bb505e1d9d62a4e4c Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Tue, 4 Aug 2026 01:45:12 +0200
-Subject: [PATCH] seccomp: allow pwritev2
-
-Since the latest release, musl preferentially uses this syscall in its
-pwrite and pwritev implementations.
-
-Signed-off-by: Alyssa Ross <hi@alyssa.is>
-(cherry picked from commit 3e8d2dac6f83ee8e741e88ac5d4298050d17693e)
----
- virtio-devices/src/seccomp_filters.rs | 1 +
- vmm/src/seccomp_filters.rs            | 2 ++
- 2 files changed, 3 insertions(+)
-
-diff --git a/virtio-devices/src/seccomp_filters.rs b/virtio-devices/src/seccomp_filters.rs
-index 75f493448..cbde59ea3 100644
---- a/virtio-devices/src/seccomp_filters.rs
-+++ b/virtio-devices/src/seccomp_filters.rs
-@@ -128,6 +128,7 @@ fn virtio_block_thread_rules() -> Vec<(i64, Vec<SeccompRule>)> {
-         (libc::SYS_pread64, vec![]),
-         (libc::SYS_preadv, vec![]),
-         (libc::SYS_pwritev, vec![]),
-+        (libc::SYS_pwritev2, vec![]),
-         (libc::SYS_pwrite64, vec![]),
-         (libc::SYS_sched_getaffinity, vec![]),
-         (libc::SYS_sched_setaffinity, vec![]),
-diff --git a/vmm/src/seccomp_filters.rs b/vmm/src/seccomp_filters.rs
-index 308cfa6bf..cfbde2866 100644
---- a/vmm/src/seccomp_filters.rs
-+++ b/vmm/src/seccomp_filters.rs
-@@ -725,6 +725,7 @@ fn vmm_thread_rules(
-         (libc::SYS_prlimit64, vec![]),
-         (libc::SYS_pwrite64, vec![]),
-         (libc::SYS_pwritev, vec![]),
-+        (libc::SYS_pwritev2, vec![]),
-         (libc::SYS_read, vec![]),
-         (libc::SYS_readv, vec![]),
-         #[cfg(target_arch = "x86_64")]
-@@ -934,6 +935,7 @@ fn vcpu_thread_rules(
-         (libc::SYS_openat, vec![]),
-         (libc::SYS_pread64, vec![]),
-         (libc::SYS_pwrite64, vec![]),
-+        (libc::SYS_pwritev2, vec![]),
-         (libc::SYS_read, vec![]),
-         #[cfg(target_arch = "x86_64")]
-         (libc::SYS_readlink, vec![]),
--- 
-2.55.0
-
diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index a68d80fd71e0..9578851b6893 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -12,20 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cloud-hypervisor";
-  version = "53.0";
+  version = "54.0";
 
   src = fetchFromGitHub {
     owner = "cloud-hypervisor";
     repo = "cloud-hypervisor";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fPTGf8bAITDA8QwllWbbGXA7tJ6p/SxRDfcBQVRvCTI=";
+    hash = "sha256-fhOFE82d6GWaR1/jeCNKHAcFgEc83+Gn9xF/czQFp0E=";
   };
 
-  cargoHash = "sha256-+RbW/9ap/69MyODUk/bHBlH6ZuqYYIyKaarYSMQ2G7w=";
-
-  patches = [
-    ./musl-1.2.6.patch
-  ];
+  cargoHash = "sha256-1xgpqoJeIXf7WqWYCHNPz5XzgbM8WtydGzT0q1qSYts=";
 
   separateDebugInfo = true;
 
