From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xcp: fix darwin tests
Date: Thu, 05 Nov 2026 08:39:40 +0000
Message-ID: <583515.patch.8d77210d03d8@nixpkgs.nixlore.dev>
In-Reply-To: <583515@nixpkgs.nixlore.dev>
References: <583515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583515/commits/8d77210d03d83398225938985b3a1e85f5d5b4d9
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcp 0.24.9 bumped test-case from 3.3.1 to 3.4.0, which prefixes the
generated test names with the case number, e.g.
`test_socket_file::test_case_1_test_with_parallel_file_driver`.
The existing `--skip` filters no longer matched, so the socket tests
failed again on darwin.

Use upstream's `test_no_sockets` feature on darwin instead, as their
macOS CI does, and match the remaining skip on the test function only.

Resolves #583491

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xc/xcp/package.nix | 26 ++++++--------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
index 94d998c6660d..c759811d3f20 100644
--- a/pkgs/by-name/xc/xcp/package.nix
+++ b/pkgs/by-name/xc/xcp/package.nix
@@ -34,32 +34,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "test_no_acl"
     "test_no_xattr"
     "test_no_perms"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # socket copy is not supported on macOS, upstream CI enables this as well
+    "test_no_sockets"
   ];
 
   # had concurrency issues on 64 cores, also tests are quite fast compared to build
   dontUseCargoParallelTests = true;
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    # ---- test_socket_file::test_with_parallel_file_driver stdout ----
-    # STDOUT: 12:20:56 [WARN] Socket copy not supported by this OS: /private/tmp/nix-build-xcp-0.24.1.drv-0/source/targ>
-    #
-    # STDERR:
-    #
-    # thread 'test_socket_file::test_with_parallel_file_driver' panicked at tests/common.rs:1149:5:
-    # assertion failed: to.exists()
-    # note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
-    "--skip=test_socket_file::test_with_parallel_file_driver"
-
-    # ---- test_sockets_dir::test_with_parallel_file_driver stdout ----
-    # STDOUT: 12:20:56 [WARN] Socket copy not supported by this OS: /private/tmp/nix-build-xcp-0.24.1.drv-0/source/targ>
-    #
-    # STDERR:
-    #
-    # thread 'test_sockets_dir::test_with_parallel_file_driver' panicked at tests/common.rs:1178:5:
-    # assertion failed: to.exists()
-    "--skip=test_sockets_dir::test_with_parallel_file_driver"
-
     # failing in sandbox
-    "--skip=dir_copy_deref_symlinks::test_with_parallel_file_driver"
+    # match on the test function only, test-case >= 3.4 prefixes generated names with `test_case_<n>_`
+    "--skip=dir_copy_deref_symlinks::"
   ];
 
   postInstall = ''
