From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: RANDOMIZE_KSTACK_OFFSET_DEFAULT=y
Date: Tue, 28 Apr 2026 19:46:23 +0000
Message-ID: <514525.patch.d453d9fc6105@nixpkgs.nixlore.dev>
In-Reply-To: <514525@nixpkgs.nixlore.dev>
References: <514525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514525/commits/d453d9fc61058c4b4bfc4f8a24cae98a9263316c
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Harden against attacks that depend on kernel stack offset by randomizing
it on syscall entry by default

Conditional on 7.1 for AArch64 due to significant perf impact on earlier
versions
---
 pkgs/os-specific/linux/kernel/common-config.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 4761cdda962c..884b15c5ecd3 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -866,6 +866,14 @@ let
 
       INIT_ON_ALLOC_DEFAULT_ON = yes;
 
+      # Randomize kernel stack offset on syscall entry to make stack address dependent
+      # attacks harder, supported since 5.13.
+      # Only default enabled on AArch64 from 7.1 due to perf issues prior to that release
+      # that were resolved in "randomize_kstack: Maintain kstack_offset per task"
+      RANDOMIZE_KSTACK_OFFSET_DEFAULT = whenAtLeast (
+        if stdenv.hostPlatform.isAarch64 then "7.1" else "5.13"
+      ) yes;
+
       # Enable stack smashing protections in schedule()
       # See: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?h=v4.8&id=0d9e26329b0c9263d4d9e0422d80a0e73268c52f
       SCHED_STACK_END_CHECK = yes;
