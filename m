From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.bcachefs: apply patches for compatibility with latest kernel batch
Date: Mon, 23 Nov 2026 12:50:17 +0000
Message-ID: <592109.patch.b1553ce39d66@nixpkgs.nixlore.dev>
In-Reply-To: <592109@nixpkgs.nixlore.dev>
References: <592109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592109/commits/b1553ce39d66617f7add8d9b156b65a05f115dd4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch | 11 +++++++++++
 pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch   | 11 +++++++++++
 pkgs/by-name/bc/bcachefs-tools/kernel-module.nix    |  8 ++++++++
 3 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
 create mode 100644 pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch

diff --git a/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch b/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
new file mode 100644
index 000000000000..4d26b395aa56
--- /dev/null
+++ b/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
@@ -0,0 +1,11 @@
+--- a/src/fs/bcachefs/vfs/fs.h
++++ b/src/fs/bcachefs/vfs/fs.h
+@@ -13,7 +13,7 @@
+ #include <linux/stat.h>
+ #include <linux/version.h>
+ 
+-#if !defined(__KERNEL__) || LINUX_VERSION_CODE < KERNEL_VERSION(6,19,0)
++#if !defined(__KERNEL__) || LINUX_VERSION_CODE < KERNEL_VERSION(6,18,64)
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
index f38fa3e88da4..5ec781471c61 100644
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
