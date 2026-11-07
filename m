From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/90] systemd: restore rootprefix lookup path patch
Date: Sat, 07 Nov 2026 22:42:08 +0000
Message-ID: <584726.patch.861365f02e54@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/861365f02e5435003fe46f9489569d77067da954
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 262 bump dropped this patch, which broke networkd setups.

This reverts commit 7dd02a6f8e185e6fa908e3b9e11c141ede972859.
---
 .../system/boot/systemd-search-path.patch     | 22 -----------
 nixos/modules/system/boot/systemd.nix         | 18 +--------
 ...3-add-rootprefix-to-lookup-dir-paths.patch | 35 +++++++++++++++++
 ...-placeholder-for-DEFAULT_PATH_NORMAL.patch | 31 ---------------
 ...004-core-don-t-taint-on-unmerged-usr.patch | 39 -------------------
 ...-placeholder-for-DEFAULT_PATH_NORMAL.patch | 31 +++++++++++++++
 ...005-core-don-t-taint-on-unmerged-usr.patch | 39 +++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix    |  5 ++-
 8 files changed, 109 insertions(+), 111 deletions(-)
 delete mode 100644 nixos/modules/system/boot/systemd-search-path.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch

diff --git a/nixos/modules/system/boot/systemd-search-path.patch b/nixos/modules/system/boot/systemd-search-path.patch
deleted file mode 100644
index 5ee8bce4f051..000000000000
--- a/nixos/modules/system/boot/systemd-search-path.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/basic/constants.h b/src/basic/constants.h
-index 475d8bf79a..fa11813911 100644
---- a/src/basic/constants.h
-+++ b/src/basic/constants.h
-@@ -40,13 +40,15 @@
-         "/etc/" n "\0"                          \
-         "/run/" n "\0"                          \
-         "/usr/local/lib/" n "\0"                \
--        "/usr/lib/" n "\0"
-+        "/usr/lib/" n "\0"                      \
-+        PREFIX "/lib/" n "\0"
- 
- #define CONF_PATHS(n)                           \
-         "/etc/" n,                              \
-         "/run/" n,                              \
-         "/usr/local/lib/" n,                    \
--        "/usr/lib/" n
-+        "/usr/lib/" n,                          \
-+        PREFIX "/lib/" n
- 
- #define CONF_PATHS_STRV(n)                      \
-         STRV_MAKE(CONF_PATHS(n))
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 5ff5b16a2cf2..158a53fa1179 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -260,23 +260,7 @@ in
 
   options.systemd = {
 
-    package = mkPackageOption pkgs "systemd" { } // {
-      # HORRIBLE HACK
-      # Put back the patch that completely broke most networkd setups.
-      # This needs to be reverted and either reinstated in the package
-      # proper, or fixed within the networkd NixOS module, but right now
-      # we just need things to stop being on fire. -K900
-      #
-      # DO NOT remove this without verifying at least
-      # nixosTests.predictable-interface-names.predictableNetworkdSystemdStage1
-      apply =
-        pkg:
-        pkg.overrideAttrs (prevAttrs: {
-          patches = prevAttrs.patches or [ ] ++ [
-            ./systemd-search-path.patch
-          ];
-        });
-    };
+    package = mkPackageOption pkgs "systemd" { };
 
     enableStrictShellChecks = mkEnableOption "" // {
       description = ''
diff --git a/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch b/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
new file mode 100644
index 000000000000..5052db614f19
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
@@ -0,0 +1,35 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Andreas Rammhold <andreas@rammhold.de>
+Date: Thu, 9 May 2019 11:15:22 +0200
+Subject: [PATCH] add rootprefix to lookup dir paths
+
+systemd does not longer use the UDEVLIBEXEC directory as root for
+discovery default udev rules. By adding `$out/lib` to the lookup paths
+we should again be able to discover the udev rules amongst other default
+files that I might have missed.
+---
+ src/basic/constants.h | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/src/basic/constants.h b/src/basic/constants.h
+index 475d8bf..fa11813 100644
+--- a/src/basic/constants.h
++++ b/src/basic/constants.h
+@@ -40,13 +40,15 @@
+         "/etc/" n "\0"                          \
+         "/run/" n "\0"                          \
+         "/usr/local/lib/" n "\0"                \
+-        "/usr/lib/" n "\0"
++        "/usr/lib/" n "\0"                      \
++        PREFIX "/lib/" n "\0"
+ 
+ #define CONF_PATHS(n)                           \
+         "/etc/" n,                              \
+         "/run/" n,                              \
+         "/usr/local/lib/" n,                    \
+-        "/usr/lib/" n
++        "/usr/lib/" n,                          \
++        PREFIX "/lib/" n
+ 
+ #define CONF_PATHS_STRV(n)                      \
+         STRV_MAKE(CONF_PATHS(n))
diff --git a/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
deleted file mode 100644
index d05e6d26ea3e..000000000000
--- a/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Florian Klink <flokli@flokli.de>
-Date: Sun, 8 Mar 2020 01:05:54 +0100
-Subject: [PATCH] path-util.h: add placeholder for DEFAULT_PATH_NORMAL
-
-This will be the $PATH used to lookup ExecStart= etc. options, which
-systemd itself uses extensively.
----
- src/basic/path-util.h | 8 ++++----
- 1 file changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/src/basic/path-util.h b/src/basic/path-util.h
-index 7865906..c41b42a 100644
---- a/src/basic/path-util.h
-+++ b/src/basic/path-util.h
-@@ -9,11 +9,11 @@
- #define PATH_MERGED_BIN(x) x "bin"
- #define PATH_MERGED_BIN_NULSTR(x) x "bin\0"
- 
--#define DEFAULT_PATH_WITH_FULL_SBIN PATH_SPLIT_BIN("/usr/local/") ":" PATH_SPLIT_BIN("/usr/")
--#define DEFAULT_PATH_WITH_LOCAL_SBIN PATH_SPLIT_BIN("/usr/local/") ":" PATH_MERGED_BIN("/usr/")
--#define DEFAULT_PATH_WITHOUT_SBIN PATH_MERGED_BIN("/usr/local/") ":" PATH_MERGED_BIN("/usr/")
-+#define DEFAULT_PATH_WITH_FULL_SBIN "@defaultPathNormal@"
-+#define DEFAULT_PATH_WITH_LOCAL_SBIN DEFAULT_PATH_WITH_FULL_SBIN
-+#define DEFAULT_PATH_WITHOUT_SBIN DEFAULT_PATH_WITH_FULL_SBIN
- 
--#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN ":" PATH_SPLIT_BIN("/")
-+#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN
- 
- const char* default_PATH(void);
- 
diff --git a/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
deleted file mode 100644
index 9268d1baed09..000000000000
--- a/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: oxalica <oxalicc@pm.me>
-Date: Tue, 4 Oct 2022 09:18:07 +0800
-Subject: [PATCH] core: don't taint on unmerged /usr
-
-NixOS has very different approach towards /bin and /sbin - they don't
-really exist (except for /bin/sh and /usr/bin/env, because these are used
-heavily in shebangs around the world). The concept of merged or unmerged
-usr doesn't really apply here at all, it's neither of the two.
-Users don't execute things from /bin or /sbin, there's nothing else in
-there. In all cases, systemd doesn't look things up from /usr/bin or /bin,
-so showing the taint isn't really helpful.
-
-See also: https://github.com/systemd/systemd/issues/24191
----
- src/core/taint.c | 10 ----------
- 1 file changed, 10 deletions(-)
-
-diff --git a/src/core/taint.c b/src/core/taint.c
-index 06a31e0..e42b537 100644
---- a/src/core/taint.c
-+++ b/src/core/taint.c
-@@ -43,16 +43,6 @@ char** taint_strv(void) {
- 
-         _cleanup_free_ char *bin = NULL, *usr_sbin = NULL, *var_run = NULL;
- 
--        r = readlink_malloc("/bin", &bin);
--        if (r != -ENOENT && (r < 0 || !PATH_IN_SET(bin, "usr/bin", "/usr/bin")))
--                stage[n++] = "unmerged-usr";
--
--        /* Note that the check is different from default_PATH(), as we want to taint on uncanonical symlinks
--         * too. */
--        r = readlink_malloc("/usr/sbin", &usr_sbin);
--        if (r != -ENOENT && (r < 0 || !PATH_IN_SET(usr_sbin, "bin", "/usr/bin")))
--                stage[n++] = "unmerged-bin";
--
-         r = readlink_malloc("/var/run", &var_run);
-         if (r != -ENOENT && (r < 0 || !PATH_IN_SET(var_run, "../run", "/run")))
-                 stage[n++] = "var-run-bad";
diff --git a/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
new file mode 100644
index 000000000000..d05e6d26ea3e
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
@@ -0,0 +1,31 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Florian Klink <flokli@flokli.de>
+Date: Sun, 8 Mar 2020 01:05:54 +0100
+Subject: [PATCH] path-util.h: add placeholder for DEFAULT_PATH_NORMAL
+
+This will be the $PATH used to lookup ExecStart= etc. options, which
+systemd itself uses extensively.
+---
+ src/basic/path-util.h | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/src/basic/path-util.h b/src/basic/path-util.h
+index 7865906..c41b42a 100644
+--- a/src/basic/path-util.h
++++ b/src/basic/path-util.h
+@@ -9,11 +9,11 @@
+ #define PATH_MERGED_BIN(x) x "bin"
+ #define PATH_MERGED_BIN_NULSTR(x) x "bin\0"
+ 
+-#define DEFAULT_PATH_WITH_FULL_SBIN PATH_SPLIT_BIN("/usr/local/") ":" PATH_SPLIT_BIN("/usr/")
+-#define DEFAULT_PATH_WITH_LOCAL_SBIN PATH_SPLIT_BIN("/usr/local/") ":" PATH_MERGED_BIN("/usr/")
+-#define DEFAULT_PATH_WITHOUT_SBIN PATH_MERGED_BIN("/usr/local/") ":" PATH_MERGED_BIN("/usr/")
++#define DEFAULT_PATH_WITH_FULL_SBIN "@defaultPathNormal@"
++#define DEFAULT_PATH_WITH_LOCAL_SBIN DEFAULT_PATH_WITH_FULL_SBIN
++#define DEFAULT_PATH_WITHOUT_SBIN DEFAULT_PATH_WITH_FULL_SBIN
+ 
+-#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN ":" PATH_SPLIT_BIN("/")
++#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN
+ 
+ const char* default_PATH(void);
+ 
diff --git a/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
new file mode 100644
index 000000000000..9268d1baed09
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
@@ -0,0 +1,39 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: oxalica <oxalicc@pm.me>
+Date: Tue, 4 Oct 2022 09:18:07 +0800
+Subject: [PATCH] core: don't taint on unmerged /usr
+
+NixOS has very different approach towards /bin and /sbin - they don't
+really exist (except for /bin/sh and /usr/bin/env, because these are used
+heavily in shebangs around the world). The concept of merged or unmerged
+usr doesn't really apply here at all, it's neither of the two.
+Users don't execute things from /bin or /sbin, there's nothing else in
+there. In all cases, systemd doesn't look things up from /usr/bin or /bin,
+so showing the taint isn't really helpful.
+
+See also: https://github.com/systemd/systemd/issues/24191
+---
+ src/core/taint.c | 10 ----------
+ 1 file changed, 10 deletions(-)
+
+diff --git a/src/core/taint.c b/src/core/taint.c
+index 06a31e0..e42b537 100644
+--- a/src/core/taint.c
++++ b/src/core/taint.c
+@@ -43,16 +43,6 @@ char** taint_strv(void) {
+ 
+         _cleanup_free_ char *bin = NULL, *usr_sbin = NULL, *var_run = NULL;
+ 
+-        r = readlink_malloc("/bin", &bin);
+-        if (r != -ENOENT && (r < 0 || !PATH_IN_SET(bin, "usr/bin", "/usr/bin")))
+-                stage[n++] = "unmerged-usr";
+-
+-        /* Note that the check is different from default_PATH(), as we want to taint on uncanonical symlinks
+-         * too. */
+-        r = readlink_malloc("/usr/sbin", &usr_sbin);
+-        if (r != -ENOENT && (r < 0 || !PATH_IN_SET(usr_sbin, "bin", "/usr/bin")))
+-                stage[n++] = "unmerged-bin";
+-
+         r = readlink_malloc("/var/run", &var_run);
+         if (r != -ENOENT && (r < 0 || !PATH_IN_SET(var_run, "../run", "/run")))
+                 stage[n++] = "var-run-bad";
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 7620186feb2f..b021e5651477 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -244,8 +244,9 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./0001-Don-t-try-to-unmount-nix-or-nix-store.patch
     ./0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
-    ./0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
-    ./0004-core-don-t-taint-on-unmerged-usr.patch
+    ./0003-add-rootprefix-to-lookup-dir-paths.patch
+    ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+    ./0005-core-don-t-taint-on-unmerged-usr.patch
   ];
 
   postPatch = ''
