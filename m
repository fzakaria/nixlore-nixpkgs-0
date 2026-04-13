From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] util-linux: update patches
Date: Mon, 13 Apr 2026 08:23:54 +0000
Message-ID: <509485.patch.5a6a0c6d7a59@nixpkgs.nixlore.dev>
In-Reply-To: <509485@nixpkgs.nixlore.dev>
References: <509485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509485/commits/5a6a0c6d7a59f356a0a1c060040feb377d3ab45c
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like util-linux had a regression in `script`. Waiting for 2.41.1
to be tagged, but in the meantime, let's apply this patch:

https://lore.kernel.org/util-linux/adi3573O-5gr9m2q@per.namespace.at/T/#t

Since we're causing a mass rebuild anyway, ensure we also apply all the
final upstream versions of the last patches that we applied.
---
 .../ut/util-linux/fix-musl-nsenter.patch      | 25 --------
 ...include-correct-struct-statfs-header.patch | 61 -------------------
 pkgs/by-name/ut/util-linux/package.nix        | 32 +++++++++-
 3 files changed, 29 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/ut/util-linux/fix-musl-nsenter.patch
 delete mode 100644 pkgs/by-name/ut/util-linux/include-correct-struct-statfs-header.patch

diff --git a/pkgs/by-name/ut/util-linux/fix-musl-nsenter.patch b/pkgs/by-name/ut/util-linux/fix-musl-nsenter.patch
deleted file mode 100644
index 73a201bd5b4c..000000000000
--- a/pkgs/by-name/ut/util-linux/fix-musl-nsenter.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 126c850f74cbafd3af55a6f829308d7f63de4c7b Mon Sep 17 00:00:00 2001
-From: Aleksi Hannula <ahannula4+nixgit@gmail.com>
-Date: Tue, 7 Apr 2026 14:52:16 +0300
-Subject: [PATCH] nsenter: Fix AT_HANDLE_FID on musl
-
----
- sys-utils/nsenter.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/sys-utils/nsenter.c b/sys-utils/nsenter.c
-index e10ba9c..340e6b1 100644
---- a/sys-utils/nsenter.c
-+++ b/sys-utils/nsenter.c
-@@ -220,7 +220,7 @@ static int fill_nsfs_file_handle(struct file_handle *fh, uint64_t ns_id)
- 
- 	fh->handle_bytes = sizeof(struct nsfs_file_handle);
- 	if (name_to_handle_at(nsfs_fd, "", fh, &mount_id,
--			      AT_EMPTY_PATH | AT_HANDLE_FID) == -1)
-+			      AT_EMPTY_PATH | 0x200 /* AT_HANDLE_FID */) == -1)
- 		return -errno;
- 	assert(fh->handle_type);
- 	nsfs_fh_tmpl = *fh;
--- 
-2.51.2
-
diff --git a/pkgs/by-name/ut/util-linux/include-correct-struct-statfs-header.patch b/pkgs/by-name/ut/util-linux/include-correct-struct-statfs-header.patch
deleted file mode 100644
index 6787ef311abf..000000000000
--- a/pkgs/by-name/ut/util-linux/include-correct-struct-statfs-header.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From 145b6a66dcc725de3c3161db62db7047eb407214 Mon Sep 17 00:00:00 2001
-From: Morgan Jones <me@numin.it>
-Date: Sun, 5 Apr 2026 18:03:54 -0700
-Subject: [PATCH] pidfd-utils: include correct struct statfs header for darwin
-
-Fixes the build on Darwin since struct statfs is in sys/mount.h
-and sys/vfs.h doesn't even exist. Just conditionally include all the
-headers.
----
- include/statfs_magic.h | 16 ++++++++++++++++
- lib/pidfd-utils.c      |  3 ---
- 2 files changed, 16 insertions(+), 3 deletions(-)
-
-diff --git a/include/statfs_magic.h b/include/statfs_magic.h
-index 6921abaa4..28977f392 100644
---- a/include/statfs_magic.h
-+++ b/include/statfs_magic.h
-@@ -5,10 +5,26 @@
- #ifndef UTIL_LINUX_STATFS_MAGIC_H
- #define UTIL_LINUX_STATFS_MAGIC_H
- 
-+#ifdef HAVE_SYS_TYPES_H
-+# include <sys/types.h>
-+#endif
-+
-+#ifdef HAVE_SYS_STAT_H
-+# include <sys/stat.h>
-+#endif
-+
- #ifdef HAVE_SYS_STATFS_H
- # include <sys/statfs.h>
- #endif
- 
-+#ifdef HAVE_SYS_VFS_H
-+# include <sys/vfs.h>
-+#endif
-+
-+#ifdef HAVE_SYS_MOUNT_H
-+# include <sys/mount.h>
-+#endif
-+
- /*
-  * If possible then don't depend on internal libc __SWORD_TYPE type.
-  */
-diff --git a/lib/pidfd-utils.c b/lib/pidfd-utils.c
-index a83735920..f7c649144 100644
---- a/lib/pidfd-utils.c
-+++ b/lib/pidfd-utils.c
-@@ -5,9 +5,6 @@
-  * Authors: Christian Goeschel Ndjomouo <cgoesc2@wgu.edu> [2025]
-  */
- #include <stdlib.h>
--#include <sys/stat.h>
--#include <sys/vfs.h>
--#include <sys/types.h>
- #include <errno.h>
- #include <err.h>
- 
--- 
-2.50.1
-
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 6c898b45f631..a0e6b445f0ee 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NFKyYLuqd11udJrDuyIRF4UAP8H0RJcAJcjaJt+nWOk=";
   };
 
+  # Note: fetchpatch/fetchpatch2 cause infinite recursion with util-linuxMinimal.
+  # Prefer fetchurl for the below instead of vendoring patches; it will work.
   patches = [
     # Search $PATH for the shutdown binary instead of hard-coding /sbin/shutdown,
     # which isn't valid on NixOS (and a compatibility link on most other modern
@@ -58,11 +60,35 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Fix compile of 2.42+ on Darwin.
     # https://lore.kernel.org/util-linux/CAEUYr6ZjVX1bd-xcBGtFN_ZYwQnXDYsw7d1-7sTpF2BbgfrR+g@mail.gmail.com/T/#u
-    ./include-correct-struct-statfs-header.patch
+    # Different fix than originally proposed; we just don't compile that file on Darwin now and the previous patch was able to be reverted.
+    # See: https://github.com/util-linux/util-linux/commit/6ccf20d2fd8e45eed70bd1b915c0d16f646bf133
+    (fetchurl {
+      name = "pidfd-utils-linux-only.patch";
+      url = "https://github.com/util-linux/util-linux/commit/afdade4a3d8e4e6070343c5576470c575719b81f.patch";
+      hash = "sha256-EnHsIhU6jaS4Qm+kQMP2an7Ay08nKbIO0MbU7Y2pwkU=";
+    })
 
-    # Musl does not define AT_HANDLE_FID, hard-code it.
+    # Musl does not define AT_HANDLE_FID, hard-code it if left undefined.
     # https://github.com/util-linux/util-linux/pull/4203
-    ./fix-musl-nsenter.patch
+    (fetchurl {
+      name = "fix-musl-nsenter.patch";
+      url = "https://github.com/util-linux/util-linux/commit/000aff333e5c3a23967280cb0d6451fbbfc9c91b.patch";
+      hash = "sha256-6K3jRr2RsAfHnweBOlMn2F0h8hD3xjZobJ1pSlCQHw8=";
+    })
+
+    # `script` is broken with options after non-option args and has new memory leaks
+    # https://lore.kernel.org/util-linux/adi3573O-5gr9m2q@per.namespace.at/T/#t
+    # https://github.com/util-linux/util-linux/pull/4201
+    (fetchurl {
+      name = "script-fix-backwards-compat.patch";
+      url = "https://github.com/util-linux/util-linux/commit/70507ab9eaed10b8dd77b77d4ea25c11ee726bed.patch";
+      hash = "sha256-PpFtv8XOK36npCVSvdgKcxGQmkJtgdyMmlN+4yQuWS8=";
+    })
+    (fetchurl {
+      name = "script-fix-memory-leaks.patch";
+      url = "https://github.com/util-linux/util-linux/commit/2f1c12a49500ca7ed9c3d5e80664c1622925456b.patch";
+      hash = "sha256-9ZwA6sZwM1rQDoxV5x1KHLWxsFpI5CGWJqubtdEHj/I=";
+    })
   ];
 
   # We separate some of the utilities into their own outputs. This
