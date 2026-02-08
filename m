From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] systemd: drop 0015-tpm2_context_init-fix-driver-name-checking.patch
Date: Sun, 08 Feb 2026 22:21:00 +0000
Message-ID: <488508.patch.ab1dc94dd392@nixpkgs.nixlore.dev>
In-Reply-To: <488508@nixpkgs.nixlore.dev>
References: <488508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488508/commits/ab1dc94dd392784b368511840ed103386385a550
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed when we switched to patching dlopen.
---
 ...ontext_init-fix-driver-name-checking.patch | 41 -------------------
 pkgs/os-specific/linux/systemd/default.nix    |  1 -
 2 files changed, 42 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0015-tpm2_context_init-fix-driver-name-checking.patch

diff --git a/pkgs/os-specific/linux/systemd/0015-tpm2_context_init-fix-driver-name-checking.patch b/pkgs/os-specific/linux/systemd/0015-tpm2_context_init-fix-driver-name-checking.patch
deleted file mode 100644
index 2cf174823605..000000000000
--- a/pkgs/os-specific/linux/systemd/0015-tpm2_context_init-fix-driver-name-checking.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Sun, 15 Jan 2023 20:15:55 +0800
-Subject: [PATCH] tpm2_context_init: fix driver name checking
-
-https://github.com/systemd/systemd/commit/542dbc623e introduced
-additional checks for tpm2 driver names, namely ensuring the driver
-name, when concated with "libtss2-tcti-" and ".so.0", generates a valid
-filename (with no '/' inside).
-
-For example, if the driver is name "device", the line
-  fn = strjoina("libtss2-tcti-", driver, ".so.0")
-would yield "libtss2-tcti-device.so.0", passing the check. And the
-filename is then passed to dlopen for loading the driver.
-
-Our current approach for systemd to correctly locate these dynamically
-loaded libraries is to patch the filenames to include their absolute
-path. Thus the line mentioned above is patched into
-  fn = strjoina("/nix/store/xxxxxxx-tpm2-tss-3.2.0/lib/libtss2-tcti-", driver, ".so.0")
-yielding "/nix/store/xxxxxxx-tpm2-tss-3.2.0/lib/libtss2-tcti-device.so.0",
-tripping the check.
-
-This patch relaxes the check to also accept absolute paths, by replacing
-filename_is_valid with path_is_valid.
----
- src/shared/tpm2-util.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/shared/tpm2-util.c b/src/shared/tpm2-util.c
-index 9e05c847ed..c0dd773eee 100644
---- a/src/shared/tpm2-util.c
-+++ b/src/shared/tpm2-util.c
-@@ -918,7 +918,7 @@ int tpm2_context_new(const char *device, Tpm2Context **ret_context) {
-                         return log_oom_debug();
- 
-                 /* Better safe than sorry, let's refuse strings that cannot possibly be valid driver early, before going to disk. */
--                if (!filename_is_valid(fn))
-+                if (!path_is_valid(fn))
-                         return log_debug_errno(SYNTHETIC_ERRNO(EINVAL), "TPM2 driver name '%s' not valid, refusing.", driver);
- 
-                 const char *dle = NULL;
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 5db5d9136c1f..583836a8769e 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -242,7 +242,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./0009-add-rootprefix-to-lookup-dir-paths.patch
     ./0012-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
     ./0014-core-don-t-taint-on-unmerged-usr.patch
-    ./0015-tpm2_context_init-fix-driver-name-checking.patch
     ./0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
 
     # systemd tries to link the systemd-ssh-proxy ssh config snippet with tmpfiles
