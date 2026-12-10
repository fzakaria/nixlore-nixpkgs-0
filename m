From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: drop the unmerged-usr taint patch
Date: Thu, 10 Dec 2026 12:33:23 +0000
Message-ID: <600327.patch.5633dd826aec@nixpkgs.nixlore.dev>
In-Reply-To: <600327@nixpkgs.nixlore.dev>
References: <600327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600327/commits/5633dd826aec5b71b33ce3881ef3670c19b29933
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #582670 /bin is a symlink to usr/bin on the host and in the
initrd so the patch is not needed anymore.
---
 .../appliance-repart-image-verity-store.nix   |  3 ++
 ...005-core-don-t-taint-on-unmerged-usr.patch | 39 -------------------
 pkgs/os-specific/linux/systemd/default.nix    |  1 -
 3 files changed, 3 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch

diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index b56954a57001..efa1b3816159 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -102,6 +102,9 @@
         with subtest("/bin/sh comes from the image"):
           machine.succeed("/bin/sh -c true")
 
+        with subtest("systemd is not tainted"):
+          assert "Tainted" not in machine.succeed("systemctl status")
+
       tmp_disk_machine = create_disk_image(
         "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img",
         "${nodes.machine.system.build.image}/${nodes.machine.image.filePath}",
diff --git a/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
deleted file mode 100644
index b247477da11f..000000000000
--- a/pkgs/os-specific/linux/systemd/0005-core-don-t-taint-on-unmerged-usr.patch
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
-index 9dca625..0492446 100644
---- a/src/core/taint.c
-+++ b/src/core/taint.c
-@@ -44,16 +44,6 @@ char** taint_strv(void) {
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
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 769f3fc14135..eec70da83c40 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -249,7 +249,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
     ./0003-add-rootprefix-to-lookup-dir-paths.patch
     ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
-    ./0005-core-don-t-taint-on-unmerged-usr.patch
   ];
 
   postPatch = ''
