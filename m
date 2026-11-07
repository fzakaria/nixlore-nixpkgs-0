From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/90] systemd: 262 -> 262.1
Date: Sat, 07 Nov 2026 22:42:07 +0000
Message-ID: <584726.patch.9f62674c0e25@nixpkgs.nixlore.dev>
In-Reply-To: <584726@nixpkgs.nixlore.dev>
References: <584726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584726/commits/9f62674c0e25a3554194f0a7e96e65b82c86d9e6
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/systemd/systemd/releases/tag/v262.1
---
 ...Don-t-try-to-unmount-nix-or-nix-store.patch |  4 ++--
 ...ge-usr-share-zoneinfo-to-etc-zoneinfo.patch | 10 +++++-----
 ...d-placeholder-for-DEFAULT_PATH_NORMAL.patch |  2 +-
 ...0004-core-don-t-taint-on-unmerged-usr.patch | 18 ++++++++++--------
 pkgs/os-specific/linux/systemd/default.nix     |  4 ++--
 5 files changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
index 3cd2e16244f1..aaaf306574d1 100644
--- a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
+++ b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
@@ -14,7 +14,7 @@ Original-Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
  2 files changed, 6 insertions(+), 2 deletions(-)
 
 diff --git a/src/shared/fstab-util.c b/src/shared/fstab-util.c
-index a4f5e348ab0..d506b5598ed 100644
+index a4f5e34..d506b55 100644
 --- a/src/shared/fstab-util.c
 +++ b/src/shared/fstab-util.c
 @@ -76,6 +76,8 @@ bool fstab_is_extrinsic(const char *mount, const char *opts) {
@@ -27,7 +27,7 @@ index a4f5e348ab0..d506b5598ed 100644
                          "/etc"))
                  return true;
 diff --git a/src/shutdown/umount.c b/src/shutdown/umount.c
-index 7729a1d4159..744abeee237 100644
+index 7729a1d..744abee 100644
 --- a/src/shutdown/umount.c
 +++ b/src/shutdown/umount.c
 @@ -178,8 +178,10 @@ int mount_points_list_get(FILE *f, MountPoint **head) {
diff --git a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
index bb287869d7e0..4707960ee5ea 100644
--- a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+++ b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
@@ -13,7 +13,7 @@ NixOS uses this path.
  5 files changed, 20 insertions(+), 20 deletions(-)
 
 diff --git a/man/localtime.xml b/man/localtime.xml
-index 3a13e04a27f..4fd58068a17 100644
+index 3a13e04..4fd5806 100644
 --- a/man/localtime.xml
 +++ b/man/localtime.xml
 @@ -20,7 +20,7 @@
@@ -35,7 +35,7 @@ index 3a13e04a27f..4fd58068a17 100644
      <literal>Etc/UTC</literal>. The resulting link should lead to the
      corresponding binary
 diff --git a/src/basic/time-util.c b/src/basic/time-util.c
-index 44c53067411..9772d8f331b 100644
+index 44c5306..9772d8f 100644
 --- a/src/basic/time-util.c
 +++ b/src/basic/time-util.c
 @@ -1459,7 +1459,7 @@ static int get_timezones_from_zone1970_tab(char ***ret) {
@@ -75,7 +75,7 @@ index 44c53067411..9772d8f331b 100644
                  return -EINVAL;
          if (!timezone_is_valid(e, LOG_DEBUG))
 diff --git a/src/firstboot/firstboot.c b/src/firstboot/firstboot.c
-index 34784999bd0..2e6afbfe394 100644
+index 3941618..4469dfb 100644
 --- a/src/firstboot/firstboot.c
 +++ b/src/firstboot/firstboot.c
 @@ -631,7 +631,7 @@ static int prompt_timezone(int rfd, sd_varlink **mute_console_link) {
@@ -103,7 +103,7 @@ index 34784999bd0..2e6afbfe394 100644
                  return log_error_errno(r, "Failed to create /etc/localtime symlink: %m");
  
 diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
-index 7d2a64527ca..c1d1a4ca65a 100644
+index 7d2a645..c1d1a4c 100644
 --- a/src/nspawn/nspawn.c
 +++ b/src/nspawn/nspawn.c
 @@ -1710,8 +1710,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
@@ -118,7 +118,7 @@ index 7d2a64527ca..c1d1a4ca65a 100644
  
  static bool etc_writable(void) {
 diff --git a/src/timedate/timedated.c b/src/timedate/timedated.c
-index e9c0c56d3a3..9f5a1b46d1e 100644
+index e9c0c56..35c606b 100644
 --- a/src/timedate/timedated.c
 +++ b/src/timedate/timedated.c
 @@ -270,7 +270,7 @@ static int context_read_data(Context *c) {
diff --git a/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
index 5af1a845f4cf..d05e6d26ea3e 100644
--- a/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+++ b/pkgs/os-specific/linux/systemd/0003-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
@@ -10,7 +10,7 @@ systemd itself uses extensively.
  1 file changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/src/basic/path-util.h b/src/basic/path-util.h
-index 78659062136..c41b42aec0c 100644
+index 7865906..c41b42a 100644
 --- a/src/basic/path-util.h
 +++ b/src/basic/path-util.h
 @@ -9,11 +9,11 @@
diff --git a/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
index 09773b5b3fdf..9268d1baed09 100644
--- a/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
+++ b/pkgs/os-specific/linux/systemd/0004-core-don-t-taint-on-unmerged-usr.patch
@@ -13,25 +13,27 @@ so showing the taint isn't really helpful.
 
 See also: https://github.com/systemd/systemd/issues/24191
 ---
- src/core/taint.c | 8 --------
- 1 file changed, 8 deletions(-)
+ src/core/taint.c | 10 ----------
+ 1 file changed, 10 deletions(-)
 
 diff --git a/src/core/taint.c b/src/core/taint.c
-index 8872a224b25..bc736e2ef89 100644
+index 06a31e0..e42b537 100644
 --- a/src/core/taint.c
 +++ b/src/core/taint.c
-@@ -42,14 +42,6 @@ char** taint_strv(void) {
+@@ -43,16 +43,6 @@ char** taint_strv(void) {
  
          _cleanup_free_ char *bin = NULL, *usr_sbin = NULL, *var_run = NULL;
  
--        if (readlink_malloc("/bin", &bin) < 0 || !PATH_IN_SET(bin, "usr/bin", "/usr/bin"))
+-        r = readlink_malloc("/bin", &bin);
+-        if (r != -ENOENT && (r < 0 || !PATH_IN_SET(bin, "usr/bin", "/usr/bin")))
 -                stage[n++] = "unmerged-usr";
 -
 -        /* Note that the check is different from default_PATH(), as we want to taint on uncanonical symlinks
 -         * too. */
--        if (readlink_malloc("/usr/sbin", &usr_sbin) < 0 || !PATH_IN_SET(usr_sbin, "bin", "/usr/bin"))
+-        r = readlink_malloc("/usr/sbin", &usr_sbin);
+-        if (r != -ENOENT && (r < 0 || !PATH_IN_SET(usr_sbin, "bin", "/usr/bin")))
 -                stage[n++] = "unmerged-bin";
 -
-         if (readlink_malloc("/var/run", &var_run) < 0 || !PATH_IN_SET(var_run, "../run", "/run"))
+         r = readlink_malloc("/var/run", &var_run);
+         if (r != -ENOENT && (r < 0 || !PATH_IN_SET(var_run, "../run", "/run")))
                  stage[n++] = "var-run-bad";
- 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a96b918106f8..7620186feb2f 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -211,13 +211,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "262";
+  version = "262.1";
 
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "systemd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oGzFW2dD8abLXBwDczr1hvl712s03CHTUqOz6uPfhmQ=";
+    hash = "sha256-BE94QT8jd0lTp8u/ZCi2KraeiuXJeJhnwgPhmFYKUew=";
   };
 
   # PATCH POLICY
