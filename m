From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sydbox: fix and update skipped tests
Date: Tue, 13 Oct 2026 17:19:00 +0000
Message-ID: <573693.patch.98e2486e8d99@nixpkgs.nixlore.dev>
In-Reply-To: <573693@nixpkgs.nixlore.dev>
References: <573693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573693/commits/98e2486e8d9963718261937fc221bf6e18baaf8d
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stray positional argument in checkFlags acted as a test filter, so
no tests were run at all. Drop skips for tests which no longer exist or
pass now and skip the remaining ones which fail either in the build
sandbox or without it. Use --exact so that skipping e.g.
test_canonicalize_8 does not also skip test_canonicalize_80 and friends.

Assisted-By: Claude Opus 5.5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/sy/sydbox/package.nix | 54 ++++++++++++++++++++++--------
 1 file changed, 40 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index cfdfc83dff2c..e9e8453c2743 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -40,23 +40,49 @@ rustPlatform.buildRustPackage (finalAttrs: {
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   checkFlags = [
-    # rm -rf tmpdir: Os { code: 2, kind: NotFound, message: "No such file or directory" }
-    "--skip=fs::tests::test_relative_symlink_resolution"
-    # Failed to write C source file!: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
-    "--skip=proc::tests::test_proc_set_at_secure_test_32bit_dynamic"
-    # Flakey. May only fail on OfBorg/Hydra
-    # Failed to write C source file!: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
-    "proc::tests::test_proc_set_at_secure_test_32bit_static"
-    # Failed to write C source file!: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
-    "--skip=proc::tests::test_proc_set_at_secure_test_32bit_static_pie"
+    "--exact"
+
     # /bin/false: Os { code: 2, kind: NotFound, message: "No such file or directory" }
     "--skip=syd_test"
 
-    # Endlessly stall or use "invalid arguments". Maybe a sandbox issue?
-    "--skip=caps"
-    "--skip=landlock"
-    "--skip=proc::proc_cmdline"
-    "--skip=proc::proc_comm"
+    # No block devices in /dev in the build sandbox
+    "--skip=fd::tests::test_fd_name_8"
+
+    # Fail without the build sandbox, e.g. with daemonless Nix in a container
+    # memfd_secret(2) may fail with EACCES depending on the host, only ENOSYS is expected
+    "--skip=fd::tests::test_fd_name_4"
+    "--skip=sealbox::tests::test_secret_box_1"
+    "--skip=sealbox::tests::test_secret_box_2"
+    "--skip=sealbox::tests::test_secret_box_3"
+    "--skip=sealbox::tests::test_secret_box_4"
+    "--skip=sealbox::tests::test_secret_box_6"
+    "--skip=sealbox::tests::test_secret_mem_box_5"
+    # The procfs of the host is rejected with EXDEV
+    "--skip=proc::util::tests::test_proc_overflowgid_1"
+    "--skip=proc::util::tests::test_proc_overflowuid_1"
+    # Toggling some sandbox flags fails with ENOSYS
+    "--skip=sandbox::tests::test_sandbox_config_lock_3"
+
+    # /usr does not exist in the build sandbox
+    "--skip=landlock::ruleset::ignore_abi_v2_with_abi_v1"
+    "--skip=landlock::ruleset::ruleset_compat_dummy"
+    "--skip=landlock::ruleset::ruleset_created_attr"
+    "--skip=lookup::tests::test_canonicalize_8"
+    "--skip=lookup::tests::test_canonicalize_75"
+    "--skip=lookup::tests::test_canonicalize_76"
+    "--skip=lookup::tests::test_canonicalize_77"
+    "--skip=lookup::tests::test_canonicalize_156"
+    "--skip=lookup::tests::test_canonicalize_157"
+    # Canonicalizing ".." in the build directory does not yield an owned fd
+    "--skip=lookup::tests::test_canonicalize_238"
+    # VFS device minor mismatch
+    "--skip=unix::tests::test_unix_get_vfs_id_1"
+    # assertion failed: has_vdso_symbol(c"__vdso_gettimeofday")
+    "--skip=dl::tests::test_has_vdso_symbol_1"
+  ];
+
+  cargoTestFlags = [
+    "--no-fail-fast"
   ];
 
   # TODO: Have these directories be created upstream similar to the vim files
