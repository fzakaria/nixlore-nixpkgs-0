From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hydra
Date: Mon, 05 Jan 2026 22:37:12 +0000
Message-ID: <476278.c3712326097@nixpkgs.nixlore.dev>
In-Reply-To: <476278@nixpkgs.nixlore.dev>
References: <476278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476278#issuecomment-3712326097
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read online that enabling address sanitizer and LTO at the same time may dig up ODR violations. Presto! This could very well be related.

```diff
diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
index ac8fcf07a24f..6eefc1ca0650 100644
--- a/pkgs/by-name/li/libpqxx/package.nix
+++ b/pkgs/by-name/li/libpqxx/package.nix
@@ -68,6 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
+  env = {
+    ASAN_OPTIONS = "detect_leaks=0";
+    NIX_CFLAGS_COMPILE = toString [
+      "-fsanitize=address"
+      "-flto"
+    ];
+  };
+
   strictDeps = true;
 
   meta = {
```

```
libpqxx> =================================================================
libpqxx> ==5178==ERROR: AddressSanitizer: odr-violation (0x555555b41360):
libpqxx>   [1] size=32 'type_name' ../include/pqxx/strconv.hxx:80:19 in /build/source/test/.libs/lt-runner
libpqxx>   [2] size=32 'type_name' ../include/pqxx/strconv.hxx:80:19 in /build/source/src/.libs/libpqxx-7.10.so
libpqxx> These globals were registered at these points:
libpqxx>   [1]:
libpqxx>     #0 0x7ffff7856b18 in __asan_register_globals.part.0 (/nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib/libasan.so.8+0x56b18)
libpqxx>     #1 0x7ffff702a5f3 in __libc_start_main_alias_1 (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/libc.so.6+0x2a5f3) (BuildId: 0fc9ba30a7b9cd2461e00da735b7d368d66c4e3d)
libpqxx>     #2 0x5555556fd294 in _start (/build/source/test/.libs/lt-runner+0x1a9294)
libpqxx> 
libpqxx>   [2]:
libpqxx>     #0 0x7ffff7856b18 in __asan_register_globals.part.0 (/nix/store/xc0ga87wdclrx54qjaryahkkmkmqi9qz-gcc-15.2.0-lib/lib/libasan.so.8+0x56b18)
libpqxx>     #1 0x7ffff7fca74e in call_init (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/ld-linux-x86-64.so.2+0x474e) (BuildId: 6023187b99d19874a17cb411cdc17bff52de0c51)
libpqxx>     #2 0x7ffff7fca84c in _dl_init (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/ld-linux-x86-64.so.2+0x484c) (BuildId: 6023187b99d19874a17cb411cdc17bff52de0c51)
libpqxx>     #3 0x7ffff7fe3e5f  (/nix/store/j193mfi0f921y0kfs8vjc1znnr45ispv-glibc-2.40-66/lib/ld-linux-x86-64.so.2+0x1de5f) (BuildId: 6023187b99d19874a17cb411cdc17bff52de0c51)
libpqxx> 
libpqxx> ==5178==HINT: if you don't care about these errors you may set ASAN_OPTIONS=detect_odr_violation=0
libpqxx> SUMMARY: AddressSanitizer: odr-violation: global 'type_name' at ../include/pqxx/strconv.hxx:80:19 in /build/source/test/.libs/lt-runner
libpqxx> ==5178==ABORTING
libpqxx> FAIL: runner
libpqxx> ====================================
libpqxx> 1 of 1 test failed
libpqxx> Please report to Jeroen T. Vermeulen
libpqxx> ====================================
```

Unfortunately upstream believes this is a false positive and also suggests moving to version 8 (as soon as it is released). So we may have to wait for that release and fixup whatever is needed in hydra for that.
