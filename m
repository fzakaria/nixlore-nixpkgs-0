From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] systemd: 261.3 -> 262
Date: Wed, 02 Sep 2026 19:03:57 +0000
Message-ID: <559244.patch.87c5c533e6b3@nixpkgs.nixlore.dev>
In-Reply-To: <559244@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244/commits/87c5c533e6b37e093c576f9a5da341cfb157fadb
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...on-t-try-to-unmount-nix-or-nix-store.patch |  4 +-
 ...e-usr-share-zoneinfo-to-etc-zoneinfo.patch | 36 ++++++++--------
 ...3-add-rootprefix-to-lookup-dir-paths.patch | 35 ---------------
 ...-placeholder-for-DEFAULT_PATH_NORMAL.patch | 31 +++++++++++++
 ...004-core-don-t-taint-on-unmerged-usr.patch | 37 ++++++++++++++++
 ...-placeholder-for-DEFAULT_PATH_NORMAL.patch | 31 -------------
 ...005-core-don-t-taint-on-unmerged-usr.patch | 37 ----------------
 ...e-NSCD-when-DNSSEC-validation-is-dis.patch | 43 -------------------
 pkgs/os-specific/linux/systemd/default.nix    | 20 +++------
 pkgs/top-level/all-packages.nix               |  1 -
 10 files changed, 93 insertions(+), 182 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
 create mode 100644 pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
 delete mode 100644 pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch

diff --git a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
index 138b8c92dba2..3cd2e16244f1 100644
--- a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
+++ b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
@@ -14,7 +14,7 @@ Original-Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
  2 files changed, 6 insertions(+), 2 deletions(-)
 
 diff --git a/src/shared/fstab-util.c b/src/shared/fstab-util.c
-index 25e229bf3e..b9af1c3b13 100644
+index a4f5e348ab0..d506b5598ed 100644
 --- a/src/shared/fstab-util.c
 +++ b/src/shared/fstab-util.c
 @@ -76,6 +76,8 @@ bool fstab_is_extrinsic(const char *mount, const char *opts) {
@@ -27,7 +27,7 @@ index 25e229bf3e..b9af1c3b13 100644
                          "/etc"))
                  return true;
 diff --git a/src/shutdown/umount.c b/src/shutdown/umount.c
-index 7729a1d415..744abeee23 100644
+index 7729a1d4159..744abeee237 100644
 --- a/src/shutdown/umount.c
 +++ b/src/shutdown/umount.c
 @@ -178,8 +178,10 @@ int mount_points_list_get(FILE *f, MountPoint **head) {
diff --git a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
index 5d993d1493d7..bb287869d7e0 100644
--- a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+++ b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
@@ -13,7 +13,7 @@ NixOS uses this path.
  5 files changed, 20 insertions(+), 20 deletions(-)
 
 diff --git a/man/localtime.xml b/man/localtime.xml
-index 3a13e04a27..4fd58068a1 100644
+index 3a13e04a27f..4fd58068a17 100644
 --- a/man/localtime.xml
 +++ b/man/localtime.xml
 @@ -20,7 +20,7 @@
@@ -35,10 +35,10 @@ index 3a13e04a27..4fd58068a1 100644
      <literal>Etc/UTC</literal>. The resulting link should lead to the
      corresponding binary
 diff --git a/src/basic/time-util.c b/src/basic/time-util.c
-index eb74de32c2..6906462b36 100644
+index 44c53067411..9772d8f331b 100644
 --- a/src/basic/time-util.c
 +++ b/src/basic/time-util.c
-@@ -1456,7 +1456,7 @@ static int get_timezones_from_zone1970_tab(char ***ret) {
+@@ -1459,7 +1459,7 @@ static int get_timezones_from_zone1970_tab(char ***ret) {
  
          assert(ret);
  
@@ -47,7 +47,7 @@ index eb74de32c2..6906462b36 100644
          if (!f)
                  return -errno;
  
-@@ -1501,7 +1501,7 @@ static int get_timezones_from_tzdata_zi(char ***ret) {
+@@ -1504,7 +1504,7 @@ static int get_timezones_from_tzdata_zi(char ***ret) {
  
          assert(ret);
  
@@ -56,7 +56,7 @@ index eb74de32c2..6906462b36 100644
          if (!f)
                  return -errno;
  
-@@ -1616,7 +1616,7 @@ int verify_timezone(const char *name, int log_level) {
+@@ -1619,7 +1619,7 @@ int verify_timezone(const char *name, int log_level) {
          if (p - name >= PATH_MAX)
                  return -ENAMETOOLONG;
  
@@ -65,7 +65,7 @@ index eb74de32c2..6906462b36 100644
  
          fd = open(t, O_RDONLY|O_CLOEXEC);
          if (fd < 0)
-@@ -1688,7 +1688,7 @@ int get_timezone(char **ret) {
+@@ -1691,7 +1691,7 @@ int get_timezone(char **ret) {
          if (r < 0)
                  return r; /* Return EINVAL if not a symlink */
  
@@ -75,10 +75,10 @@ index eb74de32c2..6906462b36 100644
                  return -EINVAL;
          if (!timezone_is_valid(e, LOG_DEBUG))
 diff --git a/src/firstboot/firstboot.c b/src/firstboot/firstboot.c
-index e922abdd63..986a9e25d1 100644
+index 34784999bd0..2e6afbfe394 100644
 --- a/src/firstboot/firstboot.c
 +++ b/src/firstboot/firstboot.c
-@@ -601,7 +601,7 @@ static int prompt_timezone(int rfd, sd_varlink **mute_console_link) {
+@@ -631,7 +631,7 @@ static int prompt_timezone(int rfd, sd_varlink **mute_console_link) {
  
  static int process_timezone(int rfd, sd_varlink **mute_console_link) {
          _cleanup_close_ int pfd = -EBADF;
@@ -87,7 +87,7 @@ index e922abdd63..986a9e25d1 100644
          const char *e;
          int r;
  
-@@ -647,12 +647,9 @@ static int process_timezone(int rfd, sd_varlink **mute_console_link) {
+@@ -677,12 +677,9 @@ static int process_timezone(int rfd, sd_varlink **mute_console_link) {
          if (isempty(arg_timezone))
                  return 0;
  
@@ -97,16 +97,16 @@ index e922abdd63..986a9e25d1 100644
 -                return r;
 +        e = strjoina("zoneinfo/", arg_timezone);
  
--        r = symlinkat_atomic_full(relpath, pfd, f, SYMLINK_LABEL);
-+        r = symlinkat_atomic_full(e, pfd, f, SYMLINK_LABEL);
+-        r = symlinkat_atomic_full_label(relpath, pfd, f, SYMLINK_LABEL, arg_label_context);
++        r = symlinkat_atomic_full_label(e, pfd, f, SYMLINK_LABEL, arg_label_context);
          if (r < 0)
                  return log_error_errno(r, "Failed to create /etc/localtime symlink: %m");
  
 diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
-index 7f7ceac318..5f3faa7bf4 100644
+index 7d2a64527ca..c1d1a4ca65a 100644
 --- a/src/nspawn/nspawn.c
 +++ b/src/nspawn/nspawn.c
-@@ -1757,8 +1757,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
+@@ -1710,8 +1710,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
  static const char *timezone_from_path(const char *path) {
          return PATH_STARTSWITH_SET(
                          path,
@@ -118,10 +118,10 @@ index 7f7ceac318..5f3faa7bf4 100644
  
  static bool etc_writable(void) {
 diff --git a/src/timedate/timedated.c b/src/timedate/timedated.c
-index 43cf3fddb9..dc23550500 100644
+index e9c0c56d3a3..9f5a1b46d1e 100644
 --- a/src/timedate/timedated.c
 +++ b/src/timedate/timedated.c
-@@ -268,7 +268,7 @@ static int context_read_data(Context *c) {
+@@ -270,7 +270,7 @@ static int context_read_data(Context *c) {
  
          r = get_timezone(&t);
          if (r == -EINVAL)
@@ -130,7 +130,7 @@ index 43cf3fddb9..dc23550500 100644
          else if (r < 0)
                  log_warning_errno(r, "Failed to get target of /etc/localtime: %m");
  
-@@ -292,7 +292,7 @@ static int context_write_data_timezone(Context *c) {
+@@ -294,7 +294,7 @@ static int context_write_data_timezone(Context *c) {
  
          if (isempty(c->zone) || streq(c->zone, "UTC")) {
  
@@ -139,7 +139,7 @@ index 43cf3fddb9..dc23550500 100644
  
                          if (unlink(etc_localtime()) < 0 && errno != ENOENT)
                                  return -errno;
-@@ -300,17 +300,20 @@ static int context_write_data_timezone(Context *c) {
+@@ -302,17 +302,20 @@ static int context_write_data_timezone(Context *c) {
                          return 0;
                  }
  
@@ -155,7 +155,7 @@ index 43cf3fddb9..dc23550500 100644
          }
  
 -        return symlinkat_atomic_full(source, AT_FDCWD, etc_localtime(),
--                                     !secure_getenv("SYSTEMD_ETC_LOCALTIME"));
+-                                     !secure_getenv("SYSTEMD_ETC_LOCALTIME") ? SYMLINK_MAKE_RELATIVE : 0);
 +        /* With zoneinfo being at /etc/zoneinfo instead of /usr/share/zoneinfo on NixOS, and etc_localtime() left untouched
 +         * at /etc/localtime, a relative symlink would look like zoneinfo/UTC instead of ../usr/share/zoneinfo/UTC. This is
 +         * an issue because not just systemd itself (src/basic/time-util.c @@ get_timezone), but also others like icu::TimeZone
diff --git a/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch b/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
deleted file mode 100644
index 813a6317dfd5..000000000000
--- a/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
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
diff --git a/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
new file mode 100644
index 000000000000..5af1a845f4cf
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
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
+index 78659062136..c41b42aec0c 100644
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
diff --git a/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
new file mode 100644
index 000000000000..09773b5b3fdf
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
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
+index 8872a224b25..bc736e2ef89 100644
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
diff --git a/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
deleted file mode 100644
index b0b2c5384b9b..000000000000
--- a/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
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
diff --git a/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
deleted file mode 100644
index 445b08d2289f..000000000000
--- a/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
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
diff --git a/pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch b/pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
deleted file mode 100644
index 0724cd661fd5..000000000000
--- a/pkgs/os-specific/linux/systemd/0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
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
-index 5e0d13023a..1bfe0b1e6f 100644
---- a/src/timesync/timesyncd.c
-+++ b/src/timesync/timesyncd.c
-@@ -22,6 +22,11 @@
- #include "timesyncd-bus.h"
- #include "timesyncd-conf.h"
- #include "timesyncd-manager.h"
-+#include "env-util.h"
-+
-+struct traced_file;
-+extern void __nss_disable_nscd(void (*)(size_t, struct traced_file *));
-+static void register_traced_file(size_t dbidx, struct traced_file *finfo) {}
- 
- static int advance_tstamp(int fd, usec_t epoch) {
-         assert(fd >= 0);
-@@ -169,6 +174,12 @@ static int run(int argc, char *argv[]) {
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
index 958c424ba30e..9c1f2a7196ac 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -35,7 +35,6 @@
   lz4,
   openssl,
   libucontext,
-  libgcrypt,
   libidn2,
   curl,
   zlib,
@@ -101,7 +100,6 @@
   withEfi ? stdenv.hostPlatform.isEfi,
   withFido2 ? true,
   withFirstboot ? true,
-  withGcrypt ? true,
   withHomed ? true,
   withHostnamed ? true,
   withHwdb ? true,
@@ -186,7 +184,7 @@ assert withHomed -> withPam;
 assert withHomed -> withOpenSSL;
 assert withFido2 -> withOpenSSL;
 assert withSysupdate -> withOpenSSL;
-assert withImportd -> (withGcrypt || withOpenSSL);
+assert withImportd -> withOpenSSL;
 assert withUkify -> (withEfi && withBootloader);
 assert withRepart -> withCryptsetup;
 assert withBootloader -> withEfi;
@@ -203,13 +201,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "261.3";
+  version = "262";
 
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "systemd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W3E6QUxr+x5jt4KJlHWbP4unyQCI7yA5oymgz6la1ng=";
+    hash = "sha256-oGzFW2dD8abLXBwDczr1hvl712s03CHTUqOz6uPfhmQ=";
   };
 
   # PATCH POLICY
@@ -236,12 +234,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./0001-Don-t-try-to-unmount-nix-or-nix-store.patch
     ./0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
-    ./0003-add-rootprefix-to-lookup-dir-paths.patch
-    ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
-    ./0005-core-don-t-taint-on-unmerged-usr.patch
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
-    ./0006-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
+    ./0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+    ./0004-core-don-t-taint-on-unmerged-usr.patch
   ];
 
   postPatch = ''
@@ -336,9 +330,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isMusl [
     libucontext
   ]
-  ++ lib.optionals withGcrypt [
-    libgcrypt
-  ]
   ++ lib.optionals withOpenSSL [ openssl ]
   ++ lib.optional withTests glib
   ++ lib.optional withAcl acl
@@ -502,7 +493,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "acl" withAcl)
     (lib.mesonEnable "audit" withAudit)
     (lib.mesonEnable "apparmor" withApparmor)
-    (lib.mesonEnable "gcrypt" withGcrypt)
     (lib.mesonEnable "importd" withImportd)
     (lib.mesonEnable "imds" withImds)
     (lib.mesonEnable "homed" withHomed)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4271c227fa46..71947500b430 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7857,7 +7857,6 @@ with pkgs;
     withDocumentation = false;
     withEfi = false;
     withFido2 = false;
-    withGcrypt = false;
     withHostnamed = false;
     withHomed = false;
     withHwdb = false;
