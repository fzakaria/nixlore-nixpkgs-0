From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: reflow patches
Date: Sat, 11 Apr 2026 13:24:02 +0000
Message-ID: <508970.patch.74082163b328@nixpkgs.nixlore.dev>
In-Reply-To: <508970@nixpkgs.nixlore.dev>
References: <508970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508970/commits/74082163b3281d015def8309af1ec535505a6710
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We merged the other PR without reflowing the patches to make reviewing
and rebasing easier. Reflow the patches now so that they are consistent again.
---
 ...on-t-try-to-unmount-nix-or-nix-store.patch |  45 +++++
 ...e-usr-share-zoneinfo-to-etc-zoneinfo.patch | 166 ++++++++++++++++++
 ...on-t-try-to-unmount-nix-or-nix-store.patch |  45 -----
 ...3-add-rootprefix-to-lookup-dir-paths.patch |  35 ++++
 ...-placeholder-for-DEFAULT_PATH_NORMAL.patch |  31 ++++
 ...005-core-don-t-taint-on-unmerged-usr.patch |  37 ++++
 ...e-NSCD-when-DNSSEC-validation-is-dis.patch |  43 +++++
 ...e-usr-share-zoneinfo-to-etc-zoneinfo.patch | 166 ------------------
 ...9-add-rootprefix-to-lookup-dir-paths.patch |  35 ----
 ...-placeholder-for-DEFAULT_PATH_NORMAL.patch |  31 ----
 ...014-core-don-t-taint-on-unmerged-usr.patch |  37 ----
 ...e-NSCD-when-DNSSEC-validation-is-dis.patch |  43 -----
 pkgs/os-specific/linux/systemd/default.nix    |  12 +-
 13 files changed, 363 insertions(+), 363 deletions(-)
 create mode 100644 pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0009-add-rootprefix-to-lookup-dir-paths.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0014-core-don-t-taint-on-unmerged-usr.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch

diff --git a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
new file mode 100644
index 000000000000..138b8c92dba2
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
@@ -0,0 +1,45 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Raito Bezarius <masterancpp@gmail.com>
+Date: Mon, 19 Jun 2023 02:11:35 +0200
+Subject: [PATCH] Don't try to unmount /nix or /nix/store
+
+They'll still be remounted read-only.
+
+https://github.com/NixOS/nixos/issues/126
+
+Original-Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
+---
+ src/shared/fstab-util.c | 2 ++
+ src/shutdown/umount.c   | 6 ++++--
+ 2 files changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/src/shared/fstab-util.c b/src/shared/fstab-util.c
+index 25e229bf3e..b9af1c3b13 100644
+--- a/src/shared/fstab-util.c
++++ b/src/shared/fstab-util.c
+@@ -76,6 +76,8 @@ bool fstab_is_extrinsic(const char *mount, const char *opts) {
+         /* Don't bother with the OS data itself */
+         if (PATH_IN_SET(mount,
+                         "/",
++                        "/nix",
++                        "/nix/store",
+                         "/usr",
+                         "/etc"))
+                 return true;
+diff --git a/src/shutdown/umount.c b/src/shutdown/umount.c
+index 7729a1d415..744abeee23 100644
+--- a/src/shutdown/umount.c
++++ b/src/shutdown/umount.c
+@@ -178,8 +178,10 @@ int mount_points_list_get(FILE *f, MountPoint **head) {
+ static bool nonunmountable_path(const char *path) {
+         assert(path);
+ 
+-        return PATH_IN_SET(path, "/", "/usr") ||
+-                path_startswith(path, "/run/initramfs");
++        return PATH_IN_SET(path, "/", "/usr")
++                || path_equal(path, "/nix")
++                || path_equal(path, "/nix/store")
++                || path_startswith(path, "/run/initramfs");
+ }
+ 
+ static void log_umount_blockers(const char *mnt) {
diff --git a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
new file mode 100644
index 000000000000..a9ec66f9dd3d
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
@@ -0,0 +1,166 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Nikolay Amiantov <ab@fmap.me>
+Date: Tue, 11 Oct 2016 13:12:08 +0300
+Subject: [PATCH] Change /usr/share/zoneinfo to /etc/zoneinfo
+
+NixOS uses this path.
+---
+ man/localtime.xml         |  4 ++--
+ src/basic/time-util.c     |  8 ++++----
+ src/firstboot/firstboot.c |  9 +++------
+ src/nspawn/nspawn.c       |  4 ++--
+ src/timedate/timedated.c  | 15 +++++++++------
+ 5 files changed, 20 insertions(+), 20 deletions(-)
+
+diff --git a/man/localtime.xml b/man/localtime.xml
+index 3a13e04a27..4fd58068a1 100644
+--- a/man/localtime.xml
++++ b/man/localtime.xml
+@@ -20,7 +20,7 @@
+   </refnamediv>
+ 
+   <refsynopsisdiv>
+-    <para><filename>/etc/localtime</filename> -&gt; <filename>../usr/share/zoneinfo/…</filename></para>
++    <para><filename>/etc/localtime</filename> -&gt; <filename>zoneinfo/…</filename></para>
+   </refsynopsisdiv>
+ 
+   <refsect1>
+@@ -30,7 +30,7 @@
+     system-wide timezone of the local system that is used by
+     applications for presentation to the user. It should be an
+     absolute or relative symbolic link pointing to
+-    <filename>/usr/share/zoneinfo/</filename>, followed by a timezone
++    <filename>/etc/zoneinfo/</filename>, followed by a timezone
+     identifier such as <literal>Europe/Berlin</literal> or
+     <literal>Etc/UTC</literal>. The resulting link should lead to the
+     corresponding binary
+diff --git a/src/basic/time-util.c b/src/basic/time-util.c
+index 5dd00af952..b97a41f6ac 100644
+--- a/src/basic/time-util.c
++++ b/src/basic/time-util.c
+@@ -1443,7 +1443,7 @@ static int get_timezones_from_zone1970_tab(char ***ret) {
+ 
+         assert(ret);
+ 
+-        f = fopen("/usr/share/zoneinfo/zone1970.tab", "re");
++        f = fopen("/etc/zoneinfo/zone1970.tab", "re");
+         if (!f)
+                 return -errno;
+ 
+@@ -1488,7 +1488,7 @@ static int get_timezones_from_tzdata_zi(char ***ret) {
+ 
+         assert(ret);
+ 
+-        f = fopen("/usr/share/zoneinfo/tzdata.zi", "re");
++        f = fopen("/etc/zoneinfo/tzdata.zi", "re");
+         if (!f)
+                 return -errno;
+ 
+@@ -1603,7 +1603,7 @@ int verify_timezone(const char *name, int log_level) {
+         if (p - name >= PATH_MAX)
+                 return -ENAMETOOLONG;
+ 
+-        t = strjoina("/usr/share/zoneinfo/", name);
++        t = strjoina("/etc/zoneinfo/", name);
+ 
+         fd = open(t, O_RDONLY|O_CLOEXEC);
+         if (fd < 0)
+@@ -1675,7 +1675,7 @@ int get_timezone(char **ret) {
+         if (r < 0)
+                 return r; /* Return EINVAL if not a symlink */
+ 
+-        const char *e = PATH_STARTSWITH_SET(t, "/usr/share/zoneinfo/", "../usr/share/zoneinfo/");
++        const char *e = PATH_STARTSWITH_SET(t, "/etc/zoneinfo/", "../etc/zoneinfo/");
+         if (!e)
+                 return -EINVAL;
+         if (!timezone_is_valid(e, LOG_DEBUG))
+diff --git a/src/firstboot/firstboot.c b/src/firstboot/firstboot.c
+index ae1899593c..20d3071114 100644
+--- a/src/firstboot/firstboot.c
++++ b/src/firstboot/firstboot.c
+@@ -584,7 +584,7 @@ static int prompt_timezone(int rfd, sd_varlink **mute_console_link) {
+ 
+ static int process_timezone(int rfd, sd_varlink **mute_console_link) {
+         _cleanup_close_ int pfd = -EBADF;
+-        _cleanup_free_ char *f = NULL, *relpath = NULL;
++        _cleanup_free_ char *f = NULL;
+         const char *e;
+         int r;
+ 
+@@ -630,12 +630,9 @@ static int process_timezone(int rfd, sd_varlink **mute_console_link) {
+         if (isempty(arg_timezone))
+                 return 0;
+ 
+-        e = strjoina("/usr/share/zoneinfo/", arg_timezone);
+-        r = path_make_relative_parent(etc_localtime(), e, &relpath);
+-        if (r < 0)
+-                return r;
++        e = strjoina("zoneinfo/", arg_timezone);
+ 
+-        r = symlinkat_atomic_full(relpath, pfd, f, SYMLINK_LABEL);
++        r = symlinkat_atomic_full(e, pfd, f, SYMLINK_LABEL);
+         if (r < 0)
+                 return log_error_errno(r, "Failed to create /etc/localtime symlink: %m");
+ 
+diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
+index 84e94e845a..8e1f1a6ea2 100644
+--- a/src/nspawn/nspawn.c
++++ b/src/nspawn/nspawn.c
+@@ -1856,8 +1856,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
+ static const char *timezone_from_path(const char *path) {
+         return PATH_STARTSWITH_SET(
+                         path,
+-                        "../usr/share/zoneinfo/",
+-                        "/usr/share/zoneinfo/");
++                        "../etc/zoneinfo/",
++                        "/etc/zoneinfo/");
+ }
+ 
+ static bool etc_writable(void) {
+diff --git a/src/timedate/timedated.c b/src/timedate/timedated.c
+index 43cf3fddb9..dc23550500 100644
+--- a/src/timedate/timedated.c
++++ b/src/timedate/timedated.c
+@@ -268,7 +268,7 @@ static int context_read_data(Context *c) {
+ 
+         r = get_timezone(&t);
+         if (r == -EINVAL)
+-                log_warning_errno(r, "/etc/localtime should be a symbolic link to a time zone data file in /usr/share/zoneinfo/.");
++                log_warning_errno(r, "/etc/localtime should be a symbolic link to a time zone data file in /etc/zoneinfo/.");
+         else if (r < 0)
+                 log_warning_errno(r, "Failed to get target of /etc/localtime: %m");
+ 
+@@ -292,7 +292,7 @@ static int context_write_data_timezone(Context *c) {
+ 
+         if (isempty(c->zone) || streq(c->zone, "UTC")) {
+ 
+-                if (access("/usr/share/zoneinfo/UTC", F_OK) < 0) {
++                if (access("/etc/zoneinfo/UTC", F_OK) < 0) {
+ 
+                         if (unlink(etc_localtime()) < 0 && errno != ENOENT)
+                                 return -errno;
+@@ -300,17 +300,20 @@ static int context_write_data_timezone(Context *c) {
+                         return 0;
+                 }
+ 
+-                source = "/usr/share/zoneinfo/UTC";
++                source = "/etc/zoneinfo/UTC";
+         } else {
+-                p = path_join("/usr/share/zoneinfo", c->zone);
++                p = path_join("/etc/zoneinfo", c->zone);
+                 if (!p)
+                         return -ENOMEM;
+ 
+                 source = p;
+         }
+ 
+-        return symlinkat_atomic_full(source, AT_FDCWD, etc_localtime(),
+-                                     !secure_getenv("SYSTEMD_ETC_LOCALTIME"));
++        /* With zoneinfo being at /etc/zoneinfo instead of /usr/share/zoneinfo on NixOS, and etc_localtime() left untouched
++         * at /etc/localtime, a relative symlink would look like zoneinfo/UTC instead of ../usr/share/zoneinfo/UTC. This is
++         * an issue because not just systemd itself (src/basic/time-util.c @@ get_timezone), but also others like icu::TimeZone
++         * reject such symlinks. Forcing the symlink to be absolute (/etc/zoneinfo/UTC) takes care of at least both of them. */
++        return symlinkat_atomic_full(source, AT_FDCWD, etc_localtime(), /* flags */ 0);
+ }
+ 
+ static const char* etc_adjtime(void) {
diff --git a/pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch b/pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch
deleted file mode 100644
index 138b8c92dba2..000000000000
--- a/pkgs/os-specific/linux/systemd/0002-Don-t-try-to-unmount-nix-or-nix-store.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Raito Bezarius <masterancpp@gmail.com>
-Date: Mon, 19 Jun 2023 02:11:35 +0200
-Subject: [PATCH] Don't try to unmount /nix or /nix/store
-
-They'll still be remounted read-only.
-
-https://github.com/NixOS/nixos/issues/126
-
-Original-Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
----
- src/shared/fstab-util.c | 2 ++
- src/shutdown/umount.c   | 6 ++++--
- 2 files changed, 6 insertions(+), 2 deletions(-)
-
-diff --git a/src/shared/fstab-util.c b/src/shared/fstab-util.c
-index 25e229bf3e..b9af1c3b13 100644
---- a/src/shared/fstab-util.c
-+++ b/src/shared/fstab-util.c
-@@ -76,6 +76,8 @@ bool fstab_is_extrinsic(const char *mount, const char *opts) {
-         /* Don't bother with the OS data itself */
-         if (PATH_IN_SET(mount,
-                         "/",
-+                        "/nix",
-+                        "/nix/store",
-                         "/usr",
-                         "/etc"))
-                 return true;
-diff --git a/src/shutdown/umount.c b/src/shutdown/umount.c
-index 7729a1d415..744abeee23 100644
---- a/src/shutdown/umount.c
-+++ b/src/shutdown/umount.c
-@@ -178,8 +178,10 @@ int mount_points_list_get(FILE *f, MountPoint **head) {
- static bool nonunmountable_path(const char *path) {
-         assert(path);
- 
--        return PATH_IN_SET(path, "/", "/usr") ||
--                path_startswith(path, "/run/initramfs");
-+        return PATH_IN_SET(path, "/", "/usr")
-+                || path_equal(path, "/nix")
-+                || path_equal(path, "/nix/store")
-+                || path_startswith(path, "/run/initramfs");
- }
- 
- static void log_umount_blockers(const char *mnt) {
diff --git a/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch b/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
new file mode 100644
index 000000000000..813a6317dfd5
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
+index 3dbffdee26..d3c3a1b067 100644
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
diff --git a/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
new file mode 100644
index 000000000000..b0b2c5384b9b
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
+index e2e80ae91f..9f856490a3 100644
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
index 000000000000..445b08d2289f
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
@@ -0,0 +1,37 @@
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
+ src/core/taint.c | 8 --------
+ 1 file changed, 8 deletions(-)
+
+diff --git a/src/core/taint.c b/src/core/taint.c
+index 8872a224b2..bc736e2ef8 100644
+--- a/src/core/taint.c
++++ b/src/core/taint.c
+@@ -42,14 +42,6 @@ char** taint_strv(void) {
+ 
+         _cleanup_free_ char *bin = NULL, *usr_sbin = NULL, *var_run = NULL;
+ 
+-        if (readlink_malloc("/bin", &bin) < 0 || !PATH_IN_SET(bin, "usr/bin", "/usr/bin"))
+-                stage[n++] = "unmerged-usr";
+-
+-        /* Note that the check is different from default_PATH(), as we want to taint on uncanonical symlinks
+-         * too. */
+-        if (readlink_malloc("/usr/sbin", &usr_sbin) < 0 || !PATH_IN_SET(usr_sbin, "bin", "/usr/bin"))
+-                stage[n++] = "unmerged-bin";
+-
+         if (readlink_malloc("/var/run", &var_run) < 0 || !PATH_IN_SET(var_run, "../run", "/run"))
+                 stage[n++] = "var-run-bad";
+ 
diff --git a/pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch b/pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
new file mode 100644
index 000000000000..bf6ebeebe59a
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
@@ -0,0 +1,43 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yuri Nesterov <yuriy.nesterov@unikie.com>
+Date: Wed, 21 Jun 2023 17:17:38 +0300
+Subject: [PATCH] timesyncd: disable NSCD when DNSSEC validation is disabled
+
+Systemd-timesyncd sets SYSTEMD_NSS_RESOLVE_VALIDATE=0 in the unit file
+to disable DNSSEC validation but it doesn't work when NSCD is used in
+the system. This patch disabes NSCD in systemd-timesyncd when
+SYSTEMD_NSS_RESOLVE_VALIDATE is set to 0 so that it uses NSS libraries
+directly.
+---
+ src/timesync/timesyncd.c | 11 +++++++++++
+ 1 file changed, 11 insertions(+)
+
+diff --git a/src/timesync/timesyncd.c b/src/timesync/timesyncd.c
+index 96d0dd5c2b..ee7cc4bd17 100644
+--- a/src/timesync/timesyncd.c
++++ b/src/timesync/timesyncd.c
+@@ -25,6 +25,11 @@
+ #include "timesyncd-conf.h"
+ #include "timesyncd-manager.h"
+ #include "user-util.h"
++#include "env-util.h"
++
++struct traced_file;
++extern void __nss_disable_nscd(void (*)(size_t, struct traced_file *));
++static void register_traced_file(size_t dbidx, struct traced_file *finfo) {}
+ 
+ static int advance_tstamp(int fd, usec_t epoch) {
+         assert(fd >= 0);
+@@ -204,6 +209,12 @@ static int run(int argc, char *argv[]) {
+         if (r < 0)
+                 return log_error_errno(r, "Failed to parse fallback server strings: %m");
+ 
++        r = secure_getenv_bool("SYSTEMD_NSS_RESOLVE_VALIDATE");
++        if (r == 0) {
++                log_info("Disabling NSCD because DNSSEC validation is turned off");
++                __nss_disable_nscd(register_traced_file);
++        }
++
+         log_debug("systemd-timesyncd running as pid " PID_FMT, getpid_cached());
+ 
+         notify_message = notify_start("READY=1\n"
diff --git a/pkgs/os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch b/pkgs/os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
deleted file mode 100644
index 71c25227d4dc..000000000000
--- a/pkgs/os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+++ /dev/null
@@ -1,166 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nikolay Amiantov <ab@fmap.me>
-Date: Tue, 11 Oct 2016 13:12:08 +0300
-Subject: [PATCH] Change /usr/share/zoneinfo to /etc/zoneinfo
-
-NixOS uses this path.
----
- man/localtime.xml         |  4 ++--
- src/basic/time-util.c     |  8 ++++----
- src/firstboot/firstboot.c |  9 +++------
- src/nspawn/nspawn.c       |  4 ++--
- src/timedate/timedated.c  | 15 +++++++++------
- 5 files changed, 20 insertions(+), 20 deletions(-)
-
-diff --git a/man/localtime.xml b/man/localtime.xml
-index 3a13e04a27..4fd58068a1 100644
---- a/man/localtime.xml
-+++ b/man/localtime.xml
-@@ -20,7 +20,7 @@
-   </refnamediv>
- 
-   <refsynopsisdiv>
--    <para><filename>/etc/localtime</filename> -&gt; <filename>../usr/share/zoneinfo/…</filename></para>
-+    <para><filename>/etc/localtime</filename> -&gt; <filename>zoneinfo/…</filename></para>
-   </refsynopsisdiv>
- 
-   <refsect1>
-@@ -30,7 +30,7 @@
-     system-wide timezone of the local system that is used by
-     applications for presentation to the user. It should be an
-     absolute or relative symbolic link pointing to
--    <filename>/usr/share/zoneinfo/</filename>, followed by a timezone
-+    <filename>/etc/zoneinfo/</filename>, followed by a timezone
-     identifier such as <literal>Europe/Berlin</literal> or
-     <literal>Etc/UTC</literal>. The resulting link should lead to the
-     corresponding binary
-diff --git a/src/basic/time-util.c b/src/basic/time-util.c
-index 5dd00af952..b97a41f6ac 100644
---- a/src/basic/time-util.c
-+++ b/src/basic/time-util.c
-@@ -1443,7 +1443,7 @@ static int get_timezones_from_zone1970_tab(char ***ret) {
- 
-         assert(ret);
- 
--        f = fopen("/usr/share/zoneinfo/zone1970.tab", "re");
-+        f = fopen("/etc/zoneinfo/zone1970.tab", "re");
-         if (!f)
-                 return -errno;
- 
-@@ -1488,7 +1488,7 @@ static int get_timezones_from_tzdata_zi(char ***ret) {
- 
-         assert(ret);
- 
--        f = fopen("/usr/share/zoneinfo/tzdata.zi", "re");
-+        f = fopen("/etc/zoneinfo/tzdata.zi", "re");
-         if (!f)
-                 return -errno;
- 
-@@ -1603,7 +1603,7 @@ int verify_timezone(const char *name, int log_level) {
-         if (p - name >= PATH_MAX)
-                 return -ENAMETOOLONG;
- 
--        t = strjoina("/usr/share/zoneinfo/", name);
-+        t = strjoina("/etc/zoneinfo/", name);
- 
-         fd = open(t, O_RDONLY|O_CLOEXEC);
-         if (fd < 0)
-@@ -1675,7 +1675,7 @@ int get_timezone(char **ret) {
-         if (r < 0)
-                 return r; /* Return EINVAL if not a symlink */
- 
--        const char *e = PATH_STARTSWITH_SET(t, "/usr/share/zoneinfo/", "../usr/share/zoneinfo/");
-+        const char *e = PATH_STARTSWITH_SET(t, "/etc/zoneinfo/", "../etc/zoneinfo/");
-         if (!e)
-                 return -EINVAL;
-         if (!timezone_is_valid(e, LOG_DEBUG))
-diff --git a/src/firstboot/firstboot.c b/src/firstboot/firstboot.c
-index ae1899593c..20d3071114 100644
---- a/src/firstboot/firstboot.c
-+++ b/src/firstboot/firstboot.c
-@@ -584,7 +584,7 @@ static int prompt_timezone(int rfd, sd_varlink **mute_console_link) {
- 
- static int process_timezone(int rfd, sd_varlink **mute_console_link) {
-         _cleanup_close_ int pfd = -EBADF;
--        _cleanup_free_ char *f = NULL, *relpath = NULL;
-+        _cleanup_free_ char *f = NULL;
-         const char *e;
-         int r;
- 
-@@ -630,12 +630,9 @@ static int process_timezone(int rfd, sd_varlink **mute_console_link) {
-         if (isempty(arg_timezone))
-                 return 0;
- 
--        e = strjoina("/usr/share/zoneinfo/", arg_timezone);
--        r = path_make_relative_parent(etc_localtime(), e, &relpath);
--        if (r < 0)
--                return r;
-+        e = strjoina("zoneinfo/", arg_timezone);
- 
--        r = symlinkat_atomic_full(relpath, pfd, f, SYMLINK_LABEL);
-+        r = symlinkat_atomic_full(e, pfd, f, SYMLINK_LABEL);
-         if (r < 0)
-                 return log_error_errno(r, "Failed to create /etc/localtime symlink: %m");
- 
-diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
-index a0052c1c88..cd4a48c9ef 100644
---- a/src/nspawn/nspawn.c
-+++ b/src/nspawn/nspawn.c
-@@ -1856,8 +1856,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
- static const char *timezone_from_path(const char *path) {
-         return PATH_STARTSWITH_SET(
-                         path,
--                        "../usr/share/zoneinfo/",
--                        "/usr/share/zoneinfo/");
-+                        "../etc/zoneinfo/",
-+                        "/etc/zoneinfo/");
- }
- 
- static bool etc_writable(void) {
-diff --git a/src/timedate/timedated.c b/src/timedate/timedated.c
-index 1455830cba..6849ada033 100644
---- a/src/timedate/timedated.c
-+++ b/src/timedate/timedated.c
-@@ -268,7 +268,7 @@ static int context_read_data(Context *c) {
- 
-         r = get_timezone(&t);
-         if (r == -EINVAL)
--                log_warning_errno(r, "/etc/localtime should be a symbolic link to a time zone data file in /usr/share/zoneinfo/.");
-+                log_warning_errno(r, "/etc/localtime should be a symbolic link to a time zone data file in /etc/zoneinfo/.");
-         else if (r < 0)
-                 log_warning_errno(r, "Failed to get target of /etc/localtime: %m");
- 
-@@ -292,7 +292,7 @@ static int context_write_data_timezone(Context *c) {
- 
-         if (isempty(c->zone) || streq(c->zone, "UTC")) {
- 
--                if (access("/usr/share/zoneinfo/UTC", F_OK) < 0) {
-+                if (access("/etc/zoneinfo/UTC", F_OK) < 0) {
- 
-                         if (unlink(etc_localtime()) < 0 && errno != ENOENT)
-                                 return -errno;
-@@ -300,17 +300,20 @@ static int context_write_data_timezone(Context *c) {
-                         return 0;
-                 }
- 
--                source = "/usr/share/zoneinfo/UTC";
-+                source = "/etc/zoneinfo/UTC";
-         } else {
--                p = path_join("/usr/share/zoneinfo", c->zone);
-+                p = path_join("/etc/zoneinfo", c->zone);
-                 if (!p)
-                         return -ENOMEM;
- 
-                 source = p;
-         }
- 
--        return symlinkat_atomic_full(source, AT_FDCWD, etc_localtime(),
--                                     !secure_getenv("SYSTEMD_ETC_LOCALTIME"));
-+        /* With zoneinfo being at /etc/zoneinfo instead of /usr/share/zoneinfo on NixOS, and etc_localtime() left untouched
-+         * at /etc/localtime, a relative symlink would look like zoneinfo/UTC instead of ../usr/share/zoneinfo/UTC. This is
-+         * an issue because not just systemd itself (src/basic/time-util.c @@ get_timezone), but also others like icu::TimeZone
-+         * reject such symlinks. Forcing the symlink to be absolute (/etc/zoneinfo/UTC) takes care of at least both of them. */
-+        return symlinkat_atomic_full(source, AT_FDCWD, etc_localtime(), /* flags */ 0);
- }
- 
- static const char* etc_adjtime(void) {
diff --git a/pkgs/os-specific/linux/systemd/0009-add-rootprefix-to-lookup-dir-paths.patch b/pkgs/os-specific/linux/systemd/0009-add-rootprefix-to-lookup-dir-paths.patch
deleted file mode 100644
index 813a6317dfd5..000000000000
--- a/pkgs/os-specific/linux/systemd/0009-add-rootprefix-to-lookup-dir-paths.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Andreas Rammhold <andreas@rammhold.de>
-Date: Thu, 9 May 2019 11:15:22 +0200
-Subject: [PATCH] add rootprefix to lookup dir paths
-
-systemd does not longer use the UDEVLIBEXEC directory as root for
-discovery default udev rules. By adding `$out/lib` to the lookup paths
-we should again be able to discover the udev rules amongst other default
-files that I might have missed.
----
- src/basic/constants.h | 6 ++++--
- 1 file changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/src/basic/constants.h b/src/basic/constants.h
-index 3dbffdee26..d3c3a1b067 100644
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
diff --git a/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
deleted file mode 100644
index b0b2c5384b9b..000000000000
--- a/pkgs/os-specific/linux/systemd/0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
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
-index e2e80ae91f..9f856490a3 100644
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
diff --git a/pkgs/os-specific/linux/systemd/0014-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0014-core-don-t-taint-on-unmerged-usr.patch
deleted file mode 100644
index 445b08d2289f..000000000000
--- a/pkgs/os-specific/linux/systemd/0014-core-don-t-taint-on-unmerged-usr.patch
+++ /dev/null
@@ -1,37 +0,0 @@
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
- src/core/taint.c | 8 --------
- 1 file changed, 8 deletions(-)
-
-diff --git a/src/core/taint.c b/src/core/taint.c
-index 8872a224b2..bc736e2ef8 100644
---- a/src/core/taint.c
-+++ b/src/core/taint.c
-@@ -42,14 +42,6 @@ char** taint_strv(void) {
- 
-         _cleanup_free_ char *bin = NULL, *usr_sbin = NULL, *var_run = NULL;
- 
--        if (readlink_malloc("/bin", &bin) < 0 || !PATH_IN_SET(bin, "usr/bin", "/usr/bin"))
--                stage[n++] = "unmerged-usr";
--
--        /* Note that the check is different from default_PATH(), as we want to taint on uncanonical symlinks
--         * too. */
--        if (readlink_malloc("/usr/sbin", &usr_sbin) < 0 || !PATH_IN_SET(usr_sbin, "bin", "/usr/bin"))
--                stage[n++] = "unmerged-bin";
--
-         if (readlink_malloc("/var/run", &var_run) < 0 || !PATH_IN_SET(var_run, "../run", "/run"))
-                 stage[n++] = "var-run-bad";
- 
diff --git a/pkgs/os-specific/linux/systemd/0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch b/pkgs/os-specific/linux/systemd/0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
deleted file mode 100644
index bf6ebeebe59a..000000000000
--- a/pkgs/os-specific/linux/systemd/0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Yuri Nesterov <yuriy.nesterov@unikie.com>
-Date: Wed, 21 Jun 2023 17:17:38 +0300
-Subject: [PATCH] timesyncd: disable NSCD when DNSSEC validation is disabled
-
-Systemd-timesyncd sets SYSTEMD_NSS_RESOLVE_VALIDATE=0 in the unit file
-to disable DNSSEC validation but it doesn't work when NSCD is used in
-the system. This patch disabes NSCD in systemd-timesyncd when
-SYSTEMD_NSS_RESOLVE_VALIDATE is set to 0 so that it uses NSS libraries
-directly.
----
- src/timesync/timesyncd.c | 11 +++++++++++
- 1 file changed, 11 insertions(+)
-
-diff --git a/src/timesync/timesyncd.c b/src/timesync/timesyncd.c
-index 96d0dd5c2b..ee7cc4bd17 100644
---- a/src/timesync/timesyncd.c
-+++ b/src/timesync/timesyncd.c
-@@ -25,6 +25,11 @@
- #include "timesyncd-conf.h"
- #include "timesyncd-manager.h"
- #include "user-util.h"
-+#include "env-util.h"
-+
-+struct traced_file;
-+extern void __nss_disable_nscd(void (*)(size_t, struct traced_file *));
-+static void register_traced_file(size_t dbidx, struct traced_file *finfo) {}
- 
- static int advance_tstamp(int fd, usec_t epoch) {
-         assert(fd >= 0);
-@@ -204,6 +209,12 @@ static int run(int argc, char *argv[]) {
-         if (r < 0)
-                 return log_error_errno(r, "Failed to parse fallback server strings: %m");
- 
-+        r = secure_getenv_bool("SYSTEMD_NSS_RESOLVE_VALIDATE");
-+        if (r == 0) {
-+                log_info("Disabling NSCD because DNSSEC validation is turned off");
-+                __nss_disable_nscd(register_traced_file);
-+        }
-+
-         log_debug("systemd-timesyncd running as pid " PID_FMT, getpid_cached());
- 
-         notify_message = notify_start("READY=1\n"
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 4fa721d41b3f..4291432ebffc 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -237,14 +237,14 @@ stdenv.mkDerivation (finalAttrs: {
   # Use `find . -name "*.patch" | sort` to get an up-to-date listing of all
   # patches
   patches = [
-    ./0002-Don-t-try-to-unmount-nix-or-nix-store.patch
-    ./0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
-    ./0009-add-rootprefix-to-lookup-dir-paths.patch
-    ./0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
-    ./0014-core-don-t-taint-on-unmerged-usr.patch
+    ./0001-Don-t-try-to-unmount-nix-or-nix-store.patch
+    ./0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+    ./0003-add-rootprefix-to-lookup-dir-paths.patch
+    ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+    ./0005-core-don-t-taint-on-unmerged-usr.patch
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
-    ./0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
+    ./0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
   ];
 
   postPatch = ''
