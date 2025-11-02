From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.90.0 -> 1.91.0
Date: Sun, 02 Nov 2025 01:06:17 +0000
Message-ID: <457185.c3477037225@nixpkgs.nixlore.dev>
In-Reply-To: <457185@nixpkgs.nixlore.dev>
References: <457185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457185#issuecomment-3477037225
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get `nix-build -A rustc -A cargo -A tests.buildRustCrate.tests -A fd` to build on x86_64-linux and aarch64-darwin with
```patch
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 463c0133015f..c708e5be377e 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -62,12 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     passthru.isReleaseTarball = true;
   };
 
-  hardeningDisable = optionals stdenv.cc.isClang [
-    # remove once https://github.com/NixOS/nixpkgs/issues/318674 is
-    # addressed properly
-    "zerocallusedregs"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   # rustc complains about modified source files otherwise
@@ -238,6 +232,11 @@ stdenv.mkDerivation (finalAttrs: {
       # doesn't work) to build a linker.
       "--disable-llvm-bitcode-linker"
     ]
+    ++ optionals (!fastCross && stdenv.targetPlatform.config != "wasm32-unknown-none") [
+      # See https://github.com/rust-lang/rust/issues/132802
+      "--set=target.wasm32-unknown-unknown.optimized-compiler-builtins=false"
+      "--set=target.wasm32v1-none.optimized-compiler-builtins=false"
+    ]
     ++ optionals (stdenv.targetPlatform.isLinux && !(stdenv.targetPlatform.useLLVM or false)) [
       "--enable-profiler" # build libprofiler_builtins
     ]
```

and disabling tests for a few packages in staging (diffutils, gnugrep) on aarch64-darwin (macOS 26).

One exception, on aarch64-darwin, `tests.buildRustCrate.tests.crateBinWithPath` errors with:
```
ERROR: Difference in expected output files in /nix/store/nvbn51xrf0zbndx9f79rd7n68qs8am8n-rust_nixtestcrate-0.1.0
=== Got:
  ./bin/test_binary1
  ./bin/test_binary1.dSYM/Contents/Info.plist
  ./bin/test_binary1.dSYM/Contents/Resources/DWARF/test_binary1
  ./bin/test_binary1.dSYM/Contents/Resources/Relocations/aarch64/test_binary1.yml
=== Expected:
  ./bin/test_binary1
  ./bin/test_binary1.dSYM/Contents/Info.plist
  ./bin/test_binary1.dSYM/Contents/Resources/DWARF/test_binary1
=== Diff:
  @@ -1,3 +1,4 @@
   ./bin/test_binary1
   ./bin/test_binary1.dSYM/Contents/Info.plist
   ./bin/test_binary1.dSYM/Contents/Resources/DWARF/test_binary1
  +./bin/test_binary1.dSYM/Contents/Resources/Relocations/aarch64/test_binary1.yml
  ```
