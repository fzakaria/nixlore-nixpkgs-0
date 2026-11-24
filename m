From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bcachefs: apply patches for compatibility with latest kernel batch
Date: Tue, 24 Nov 2026 06:15:27 +0000
Message-ID: <592440.patch.b92f4c5d4961@nixpkgs.nixlore.dev>
In-Reply-To: <592440@nixpkgs.nixlore.dev>
References: <592440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592440/commits/b92f4c5d4961efdc7900f463d944704fd61f14b6
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b1553ce39d66617f7add8d9b156b65a05f115dd4)
---
 pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch | 11 +++++++++++
 pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch   | 11 +++++++++++
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix    |  8 ++++++++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
 create mode 100644 pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch

diff --git a/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch b/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
new file mode 100644
index 000000000000..9725ff469dac
--- /dev/null
+++ b/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
@@ -0,0 +1,11 @@
+--- a/src/fs/bcachefs/vfs/fs.h
++++ b/src/fs/bcachefs/vfs/fs.h
+@@ -13,7 +13,7 @@
+ #include <linux/stat.h>
+ #include <linux/version.h>
+ 
+-#if LINUX_VERSION_CODE < KERNEL_VERSION(6,19,0)
++#if LINUX_VERSION_CODE < KERNEL_VERSION(6,18,64)
+ static inline unsigned inode_state_read(struct inode *inode)
+ {
+ 	return inode->i_state;
diff --git a/pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch b/pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch
new file mode 100644
index 000000000000..7bbd0b1e1c1e
--- /dev/null
+++ b/pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch
@@ -0,0 +1,11 @@
+--- a/src/fs/bcachefs/util/async_exec.rs
++++ b/src/fs/bcachefs/util/async_exec.rs
+@@ -185,7 +185,7 @@ pub fn system_unbound() -> &'static Queue {
+ 
+ #[cfg(kernel)]
+ pub fn system_unbound() -> &'static Queue {
+-    kernel::workqueue::system_unbound()
++    kernel::workqueue::system_dfl()
+ }
+ 
+ // ---- WaitGroup: an async fork-join barrier ----
diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index 6edee5d4f8bb..5d0572a5d207 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -16,6 +16,14 @@ stdenv.mkDerivation {
 
   src = bcachefs-tools.dkms;
 
+  patches = [
+    ./compat-6.18.64.patch
+  ]
+  ++ lib.optionals (lib.versionAtLeast kernel.version "7.3.6") [
+    # needs a version gate because the new API doesn't exist in older versions
+    ./compat-7.3.6.patch
+  ];
+
   postPatch = ''
     substituteInPlace src/fs/bcachefs/Makefile \
       --replace-fail '$(objtree)/vmlinux' '${kernel.dev}/vmlinux'
