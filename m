From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iocaine: init at 2.5.1
Date: Sat, 18 Oct 2025 17:37:59 +0000
Message-ID: <441137.c3418688427@nixpkgs.nixlore.dev>
In-Reply-To: <441137@nixpkgs.nixlore.dev>
References: <441137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441137#issuecomment-3418688427
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, FTBFS on Darwin when OfBorg last tried to build this…
```
error: linking with `/nix/store/fk99cziyah7im2bahq2gw71cj90hwcq6-clang-wrapper-19.1.7/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/fk99cziyah7im2bahq2gw71cj90hwcq6-clang-wrapper-19.1.7/bin/cc" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/rustch53nqC/symbols.o" "<1 object files omitted>" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/rustch53nqC/{libtikv_jemalloc_sys-9d5003914229a333.rlib,libcapstone_sys-4123f619731f8789.rlib,libmlua_sys-52b02d7daabbd5ba.rlib}.rlib" "<sysroot>/lib/rustlib/x86_64-apple-darwin/lib/{libcompiler_builtins-*}.rlib" "-lcurl" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "x86_64" "-mmacosx-version-min=11.3.0" "-L" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/source/target/x86_64-apple-darwin/release/build/libz-sys-082bec7ecbbb22a3/out/lib" "-L" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/source/target/x86_64-apple-darwin/release/build/libz-sys-082bec7ecbbb22a3/out/lib" "-L" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/source/target/x86_64-apple-darwin/release/build/mlua-sys-6bfde47173474663/out/lib" "-L" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/source/target/x86_64-apple-darwin/release/build/capstone-sys-e5d605ce4d88345a/out" "-L" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/source/target/x86_64-apple-darwin/release/build/tikv-jemalloc-sys-b3701e5a8aace6b9/out/build/lib" "-o" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/source/target/x86_64-apple-darwin/release/deps/iocaine-c72a5819002bf53f" "-Wl,-dead_strip" "-nodefaultlibs" "/private/tmp/nix-build-iocaine-2.5.1.drv-0/source/target/x86_64-apple-darwin/release/deps/iocaine_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: library not found for -lcurl
          clang: error: linker command failed with exit code 1 (use -v to see invocation)
          
error: could not compile `iocaine` (bin "iocaine") due to 1 previous error
error: builder for '/nix/store/4gcwpl6mkhay4vysg591f2wclh4876v3-iocaine-2.5.1.drv' failed with exit code 101;
```
@sugar700 Do you have a Darwin machine to (or if not, want to blindly¹) debug & fix this? Otherwise, it's prolly fine to just add:
```diff
 {
+  stdenv,
   lib,
   rustPlatform,
   fetchFromGitea,
 }:

 # ...

 meta = {
     # ...
     mainProgram = "iocaine";
+    # FTBFS, lacking OS access to fix
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
```
[¹]: Really unsure if OfBorg still has the resources available to run builds on this, so I really wouldn't recommend it…
