From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: 260.5 -> 260.7
Date: Sat, 07 Nov 2026 20:54:40 +0000
Message-ID: <584684.patch.085be0faac67@nixpkgs.nixlore.dev>
In-Reply-To: <584684@nixpkgs.nixlore.dev>
References: <584684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584684/commits/085be0faac6758c6c7a35c55b6fc5a9fac079730
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...Don-t-try-to-unmount-nix-or-nix-store.patch |  2 +-
 ...ge-usr-share-zoneinfo-to-etc-zoneinfo.patch |  2 +-
 ...0005-core-don-t-taint-on-unmerged-usr.patch | 18 ++++++++++--------
 pkgs/os-specific/linux/systemd/default.nix     |  4 ++--
 4 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
index 7c3d9cc01821..388406fda03a 100644
--- a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
+++ b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
@@ -27,7 +27,7 @@ index a4f5e348ab..d506b5598e 100644
                          "/etc"))
                  return true;
 diff --git a/src/shutdown/umount.c b/src/shutdown/umount.c
-index 7729a1d415..744abeee23 100644
+index bab495d175..a425198b59 100644
 --- a/src/shutdown/umount.c
 +++ b/src/shutdown/umount.c
 @@ -178,8 +178,10 @@ int mount_points_list_get(FILE *f, MountPoint **head) {
diff --git a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
index e12f00b328b6..36359ff060e8 100644
--- a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+++ b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
@@ -103,7 +103,7 @@ index ba96a749c6..f64e22faf1 100644
                  return log_error_errno(r, "Failed to create /etc/localtime symlink: %m");
  
 diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
-index d9bde47c8e..8c32e3ae99 100644
+index a1253d01d3..307a9fd6a4 100644
 --- a/src/nspawn/nspawn.c
 +++ b/src/nspawn/nspawn.c
 @@ -1856,8 +1856,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
diff --git a/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
index 445b08d2289f..461c686d2308 100644
--- a/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
+++ b/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
@@ -13,25 +13,27 @@ so showing the taint isn't really helpful.
 
 See also: https://github.com/systemd/systemd/issues/24191
 ---
- src/core/taint.c | 8 --------
- 1 file changed, 8 deletions(-)
+ src/core/taint.c | 10 ----------
+ 1 file changed, 10 deletions(-)
 
 diff --git a/src/core/taint.c b/src/core/taint.c
-index 8872a224b2..bc736e2ef8 100644
+index 9dca625598..0492446f6b 100644
 --- a/src/core/taint.c
 +++ b/src/core/taint.c
-@@ -42,14 +42,6 @@ char** taint_strv(void) {
+@@ -44,16 +44,6 @@ char** taint_strv(void) {
  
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
index 66cec5f951f3..0a3161363778 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -201,13 +201,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "260.5";
+  version = "260.7";
 
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "systemd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QLQad4pKkaf99k+ABOaooKi5TSX0iHH9XtMn/fy1rfE=";
+    hash = "sha256-xIXTd+ES1yDwT2XUsaYaZzUygr4t/3f+k9xrq6GvlDw=";
   };
 
   # PATCH POLICY
