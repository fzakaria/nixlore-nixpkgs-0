From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Sun, 04 Jan 2026 18:39:08 +0000
Message-ID: <476278.c3708322114@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3708322114
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been trying to get the libpqxx tests working after failing at packaging sqlsmith (seemed like a nice small package that depends on libpqxx, but it fails to build due to API changes).

Seems like I got the tests mostly running now, but it seems to ultimately end in the same way, with a double-free failure at the end.

AddressSanitizer failure
```
libpqxx> Running: test_zview_literal
libpqxx> Ran 237 test(s).
libpqxx> *** 2 test(s) failed: ***
libpqxx>        test_stream_from_parses_awkward_strings
libpqxx>        test_stream_parses_awkward_strings
libpqxx> =================================================================
libpqxx> ==4659==ERROR: AddressSanitizer: attempting double-free on 0x7c2ff59e0130 in thread T0:
libpqxx>     #0 0x7ffff79231d3 in operator delete(void*) (/nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib/libasan.so.8+0x1231d3)
libpqxx>     #1 0x7ffff70441fb in __cxa_finalize (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x441fb) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d)
libpqxx>     #2 0x7ffff76e93a6  (/build/source/src/.libs/libpqxx-7.10.so+0x523a6)
libpqxx> 
libpqxx> 0x7c2ff59e0130 is located 0 bytes inside of 19-byte region [0x7c2ff59e0130,0x7c2ff59e0143)
libpqxx> freed by thread T0 here:
libpqxx>     #0 0x7ffff79231d3 in operator delete(void*) (/nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib/libasan.so.8+0x1231d3)
libpqxx>     #1 0x7ffff7044790 in __run_exit_handlers (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x44790) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d)
libpqxx>     #2 0x7ffff704485d in __GI_exit (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x4485d) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d)
libpqxx>     #3 0x7ffff702a4cb in __libc_start_call_main (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x2a4cb) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d)
libpqxx>     #4 0x7ffff702a577 in __libc_start_main_alias_1 (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x2a577) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d)
libpqxx>     #5 0x5555556987d4 in _start (/build/source/test/.libs/lt-runner+0x1447d4)
libpqxx> 
libpqxx> previously allocated by thread T0 here:
libpqxx>     #0 0x7ffff792273b in operator new(unsigned long) (/nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib/libasan.so.8+0x12273b)
libpqxx>     #1 0x7ffff7783ef0 in void std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::_M_construct<char const*>(char const*, char const*, std::forward_iterator_tag) /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.tcc:235
libpqxx>     #2 0x7ffff778432e in std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> >::basic_string<std::allocator<char> >(char const*, std::allocator<char> const&) /nix/store/qarrb8yfby1yyypm32vabzgxgq3w41ma-gcc-15.2.0/include/c++/15.2.0/bits/basic_string.h:714
libpqxx>     #3 0x7ffff778432e in pqxx::internal::demangle_type_name[abi:cxx11](char const*) /build/source/src/strconv.cxx:249
libpqxx>     #4 0x555555684dbe in __static_initialization_and_destruction_0 ../include/pqxx/strconv.hxx:80
libpqxx>     #5 0x555555684dbe in _GLOBAL__sub_I_test00.cxx /build/source/test/test00.cxx:106
libpqxx>     #6 0x7ffff702a5f3 in __libc_start_main_alias_1 (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x2a5f3) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d)
libpqxx>     #7 0x5555556987d4 in _start (/build/source/test/.libs/lt-runner+0x1447d4)
libpqxx> 
libpqxx> SUMMARY: AddressSanitizer: double-free (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x441fb) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d) in __cxa_finalize
libpqxx> ==4659==ABORTING
```
The patch I applied to libpqxx/package.nix
```patch
diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index c0c7e0c38db1..43e2ee56b530 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   libpq,
   python3,
+  postgresql,
+  postgresqlTestHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
     libpq
   ];
 
+  nativeCheckInputs = [
+    postgresql
+    postgresqlTestHook
+  ];
+
   postPatch = ''
     patchShebangs ./tools/splitconfig.py
   '';
@@ -39,6 +46,17 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-shared"
   ];
 
+  doCheck = true;
+
+  __structuredAttrs = true;
+
+  env = {
+    ASAN_OPTIONS = "detect_leaks=0";
+    NIX_CFLAGS_COMPILE = toString [
+      "-fsanitize=address"
+    ];
+  };
+
   strictDeps = true;
 
   meta = {
```
Investigating further...
