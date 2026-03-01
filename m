From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: disable some checks for llvm targets
Date: Sun, 01 Mar 2026 21:44:51 +0000
Message-ID: <495620.patch.b78fc6c46caf@nixpkgs.nixlore.dev>
In-Reply-To: <495620@nixpkgs.nixlore.dev>
References: <495620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495620/commits/b78fc6c46caf7eb206856a4cb107004217ebb401
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tcl checks fail for pkgsLLVM.sqlite.

sqlite-x86_64-unknown-linux-gnu> Time: misc4.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: misc5.test 30 ms
sqlite-x86_64-unknown-linux-gnu> Time: misc6.test 4 ms
sqlite-x86_64-unknown-linux-gnu> Time: misc8.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: misuse.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: mjournal.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmap1.test 76 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmap2.test 79 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmap3.test 9 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmapcorrupt.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: mmapwarm.test 23 ms
sqlite-x86_64-unknown-linux-gnu> Time: multiplex.test 292 ms
sqlite-x86_64-unknown-linux-gnu> Time: multiplex2.test 51 ms
sqlite-x86_64-unknown-linux-gnu> SQLite compiled without SQLITE_ENABLE_8_3_NAMES. Skipping tests multiplex3-*.
sqlite-x86_64-unknown-linux-gnu> Time: multiplex3.test 4 ms
sqlite-x86_64-unknown-linux-gnu> Time: multiplex4.test 8 ms
sqlite-x86_64-unknown-linux-gnu> Time: mutex1.test 5 ms
sqlite-x86_64-unknown-linux-gnu> Time: nan.test 24 ms
sqlite-x86_64-unknown-linux-gnu> Time: nockpt.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: nolock.test 6 ms
sqlite-x86_64-unknown-linux-gnu> Time: normalize.test 4 ms
sqlite-x86_64-unknown-linux-gnu> Time: notify1.test 123 ms
sqlite-x86_64-unknown-linux-gnu> Running sqlite3_blocking_step test for 5 seconds
sqlite-x86_64-unknown-linux-gnu> libgcc_s.so.1 must be installed for pthread_exit to work
sqlite-x86_64-unknown-linux-gnu> make: *** [/build/sqlite-src-3510200/main.mk:1852: tcltest] Aborted (core dumped)

Module libunwind.so.1 without build-id.
Module libz.so.1 without build-id.
Module libtcl8.6.so without build-id.
Stack trace of thread 1636:
#0  0x00007ffff7b70bac __pthread_kill_implementation (libc.so.6 + 0x98bac)
#1  0x00007ffff7b19526 raise (libc.so.6 + 0x41526)
#2  0x00007ffff7b01305 abort (libc.so.6 + 0x29305)
#3  0x00007ffff7b02347 __libc_message_impl.cold (libc.so.6 + 0x2a347)
#4  0x00007ffff7b641d9 __libc_fatal (libc.so.6 + 0x8c1d9)
#5  0x00007ffff7b6ff84 pthread_exit (libc.so.6 + 0x97f84)
#6  0x00007ffff7f7ec2c TclpThreadExit (libtcl8.6.so + 0x188c2c)
#7  0x00007ffff7f5b1c4 Tcl_ExitThread (libtcl8.6.so + 0x1651c4)
#8  0x0000555555607b65 n/a (/build/sqlite-src-3510200/testfixture + 0xb3b65)
#9  0x00007ffff7b6edf0 start_thread (libc.so.6 + 0x96df0)
#10 0x00007ffff7bedfbc __clone3 (libc.so.6 + 0x115fbc)
---
 pkgs/development/libraries/sqlite/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 9c6d4d86828d..61731685b503 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -132,7 +132,9 @@ stdenv.mkDerivation rec {
   # SQLite’s tests are unreliable on Darwin. Sometimes they run successfully, but often they do not.
   doCheck = !stdenv.hostPlatform.isDarwin;
   # When tcl is not available, only run test targets that don't need it.
-  checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
+  checkTarget = lib.optionalString (
+    stdenv.hostPlatform.isStatic || stdenv.targetPlatform.useLLVM
+  ) "fuzztest sourcetest";
 
   passthru = {
     tests = {
