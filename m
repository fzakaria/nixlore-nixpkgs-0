From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: support Linux 7.3
Date: Tue, 27 Oct 2026 14:02:35 +0000
Message-ID: <579666.patch.c86820e13903@nixpkgs.nixlore.dev>
In-Reply-To: <579666@nixpkgs.nixlore.dev>
References: <579666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579666/commits/c86820e13903cea0de1baf251f6bfb99e62b28fc
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the accepted Linux 7.3 API and META changes to 2.4.4. Adapt inode-create probes and taskq context to the stable source layout, and keep both package variants in sync.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/zfs/2_4.nix         | 28 +++++++-
 pkgs/os-specific/linux/zfs/linux-7.3.patch | 84 ++++++++++++++++++++++
 pkgs/os-specific/linux/zfs/unstable.nix    | 28 +++++++-
 3 files changed, 136 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/zfs/linux-7.3.patch

diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
index b3f4ea1291a5..8ed24b99b41c 100644
--- a/pkgs/os-specific/linux/zfs/2_4.nix
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -1,5 +1,6 @@
 {
   callPackage,
+  fetchpatch2,
   lib,
   nixosTests,
   stdenv,
@@ -12,13 +13,36 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_2_4";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.2";
+  kernelMaxSupportedMajorMinor = "7.3";
 
   # this package should point to the latest release.
   version = "2.4.4";
 
   # if adding a patch here, check if it also needs to be applied to zfs_unstable
-  extraPatches = [ ];
+  extraPatches = [
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/d966f3dd8c2e4eb04e52227b7a87f5828924f89c.patch?full_index=1";
+      hash = "sha256-Oe0JPnMaDrh0tO2x+yJZ90kAba/MUnHgLNK02/uMaw4=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/cd3699d308e1b37dcdd0d5a9a8c3624deb5fc3e9.patch?full_index=1";
+      hash = "sha256-3uqkN0KxcZ1SGI7eBOIvglGy5MxZJgXQO3vUPwcv2co=";
+      excludes = [
+        "include/os/linux/Makefile.am"
+        "module/os/linux/spl/spl-taskq.c"
+      ];
+    })
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/a128b8a075b5b13c737e56914cd7043bd3e9ebf8.patch?full_index=1";
+      hash = "sha256-59/TKa+bPAgAfAH9mzJ51npjqO70nBlaEWerMHJcFuM=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/315bc75afc18f548df3b738b69bfaad7cff094ad.patch?full_index=1";
+      hash = "sha256-c/cb6QxdggzeHJx4mggQYc5pshRADMxcZ1hg39JJezQ=";
+      excludes = [ "include/os/linux/kernel/linux/simd_x86.h" ];
+    })
+    ./linux-7.3.patch
+  ];
 
   tests = {
     inherit (nixosTests.zfs) series_2_4;
diff --git a/pkgs/os-specific/linux/zfs/linux-7.3.patch b/pkgs/os-specific/linux/zfs/linux-7.3.patch
new file mode 100644
index 000000000000..4a501fdbceff
--- /dev/null
+++ b/pkgs/os-specific/linux/zfs/linux-7.3.patch
@@ -0,0 +1,84 @@
+Backport Linux 7.3 API changes to the 2.4.4 source layout.
+The remaining compatibility changes are fetched from upstream in the recipes.
+
+https://github.com/openzfs/zfs/commit/6e2fa4bc87c35086ce36a4022cfa2b4212518eab
+https://github.com/openzfs/zfs/commit/cd3699d308e1b37dcdd0d5a9a8c3624deb5fc3e9
+
+https://github.com/openzfs/zfs/commit/315bc75afc18f548df3b738b69bfaad7cff094ad
+
+diff --git a/config/kernel-inode-create.m4 b/config/kernel-inode-create.m4
+--- a/config/kernel-inode-create.m4
++++ b/config/kernel-inode-create.m4
+@@ -2,0 +3,13 @@
++	ZFS_LINUX_TEST_SRC([create_no_flag], [
++		#include <linux/fs.h>
++
++		static int inode_create(struct mnt_idmap *idmap,
++		    struct inode *inode, struct dentry *dentry,
++		    umode_t mode) { return 0; }
++
++		static const struct inode_operations
++		    iops __attribute__((unused)) = {
++			.create = inode_create,
++		};
++	],[])
++
+@@ -77 +90,10 @@
+-				ZFS_LINUX_TEST_ERROR([iops->create()])
++				AC_MSG_CHECKING([whether iops->create() omits flags])
++				ZFS_LINUX_TEST_RESULT([create_no_flag], [
++					AC_MSG_RESULT(yes)
++					AC_DEFINE(HAVE_IOPS_CREATE_IDMAP, 1,
++					    [iops->create() takes struct mnt_idmap*])
++					AC_DEFINE(HAVE_IOPS_CREATE_NO_FLAG_ARG, 1,
++					    [iops->create() omits flags])
++				],[
++					ZFS_LINUX_TEST_ERROR([iops->create()])
++				])
+diff --git a/include/os/linux/Makefile.am b/include/os/linux/Makefile.am
+--- a/include/os/linux/Makefile.am
++++ b/include/os/linux/Makefile.am
+@@ -8,0 +9 @@
++	%D%/kernel/linux/kthread_compat.h \
+diff --git a/module/os/linux/spl/spl-taskq.c b/module/os/linux/spl/spl-taskq.c
+--- a/module/os/linux/spl/spl-taskq.c
++++ b/module/os/linux/spl/spl-taskq.c
+@@ -40,0 +41 @@
++#include <linux/kthread_compat.h>
+@@ -1110 +1111,2 @@
+-			t->tqent_func(t->tqent_arg);
++			scoped_with_init_fs()
++			    t->tqent_func(t->tqent_arg);
+diff --git a/module/os/linux/zfs/zpl_inode.c b/module/os/linux/zfs/zpl_inode.c
+--- a/module/os/linux/zfs/zpl_inode.c
++++ b/module/os/linux/zfs/zpl_inode.c
+@@ -168 +168,4 @@
+-#ifdef HAVE_IOPS_CREATE_USERNS
++#ifdef HAVE_IOPS_CREATE_NO_FLAG_ARG
++zpl_create(struct mnt_idmap *user_ns, struct inode *dir,
++    struct dentry *dentry, umode_t mode)
++#elif defined(HAVE_IOPS_CREATE_USERNS)
+diff --git a/include/os/linux/kernel/linux/simd_x86.h b/include/os/linux/kernel/linux/simd_x86.h
+--- a/include/os/linux/kernel/linux/simd_x86.h
++++ b/include/os/linux/kernel/linux/simd_x86.h
+@@ -318 +318 @@
+-	if (static_cpu_has(X86_FEATURE_XSAVES)) {
++	if (cpu_feature_enabled(X86_FEATURE_XSAVES)) {
+@@ -324 +324 @@
+-	if (static_cpu_has(X86_FEATURE_XSAVEOPT)) {
++	if (cpu_feature_enabled(X86_FEATURE_XSAVEOPT)) {
+@@ -330 +330 @@
+-	if (static_cpu_has(X86_FEATURE_XSAVE)) {
++	if (cpu_feature_enabled(X86_FEATURE_XSAVE)) {
+@@ -335 +335 @@
+-	if (static_cpu_has(X86_FEATURE_FXSR)) {
++	if (cpu_feature_enabled(X86_FEATURE_FXSR)) {
+@@ -383 +383 @@
+-	if (static_cpu_has(X86_FEATURE_XSAVES)) {
++	if (cpu_feature_enabled(X86_FEATURE_XSAVES)) {
+@@ -389 +389 @@
+-	if (static_cpu_has(X86_FEATURE_XSAVE)) {
++	if (cpu_feature_enabled(X86_FEATURE_XSAVE)) {
+@@ -394 +394 @@
+-	if (static_cpu_has(X86_FEATURE_FXSR)) {
++	if (cpu_feature_enabled(X86_FEATURE_FXSR)) {
diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index d599f75359e7..845285029bfa 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -1,5 +1,6 @@
 {
   callPackage,
+  fetchpatch2,
   nixosTests,
   ...
 }@args:
@@ -10,7 +11,7 @@ callPackage ./generic.nix args {
   kernelModuleAttribute = "zfs_unstable";
 
   kernelMinSupportedMajorMinor = "4.18";
-  kernelMaxSupportedMajorMinor = "7.2";
+  kernelMaxSupportedMajorMinor = "7.3";
 
   # this package should point to a version / git revision compatible with the latest kernel release
   # IMPORTANT: Always use a tagged release candidate or commits from the
@@ -20,7 +21,30 @@ callPackage ./generic.nix args {
   # rev = "";
 
   # if adding a patch here, check if it also needs to be applied to the stable branches
-  extraPatches = [ ];
+  extraPatches = [
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/d966f3dd8c2e4eb04e52227b7a87f5828924f89c.patch?full_index=1";
+      hash = "sha256-Oe0JPnMaDrh0tO2x+yJZ90kAba/MUnHgLNK02/uMaw4=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/cd3699d308e1b37dcdd0d5a9a8c3624deb5fc3e9.patch?full_index=1";
+      hash = "sha256-3uqkN0KxcZ1SGI7eBOIvglGy5MxZJgXQO3vUPwcv2co=";
+      excludes = [
+        "include/os/linux/Makefile.am"
+        "module/os/linux/spl/spl-taskq.c"
+      ];
+    })
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/a128b8a075b5b13c737e56914cd7043bd3e9ebf8.patch?full_index=1";
+      hash = "sha256-59/TKa+bPAgAfAH9mzJ51npjqO70nBlaEWerMHJcFuM=";
+    })
+    (fetchpatch2 {
+      url = "https://github.com/openzfs/zfs/commit/315bc75afc18f548df3b738b69bfaad7cff094ad.patch?full_index=1";
+      hash = "sha256-c/cb6QxdggzeHJx4mggQYc5pshRADMxcZ1hg39JJezQ=";
+      excludes = [ "include/os/linux/kernel/linux/simd_x86.h" ];
+    })
+    ./linux-7.3.patch
+  ];
 
   tests = {
     inherit (nixosTests.zfs) unstable;
