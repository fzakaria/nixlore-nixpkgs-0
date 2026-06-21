From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] buildRustyV8: fix version 147 and rework patches
Date: Sun, 21 Jun 2026 14:24:40 +0000
Message-ID: <533935.patch.a29d7ac8e2fd@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935/commits/a29d7ac8e2fdf332d19a7c021b9cb46997c7f1e4
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Always include the "no-downloads" patch, irrespective of version, as
  it is needed since six years or so.
- Only do the adler -> adler2 dance on affected versions to fix versions
  < 145.
- Include the darwin rust_no_alloc_shim_is_unstable_v2 patch since
  version 139, as this symbol was introduced there.
- remove version-specific LLVM 22 compiler flag patches in favor of
  substituteInPlace invocations, which work across versions. This fixes
  the compilation of version 147, which is the current upstream required
  version of codex-acp.
- Rename the patches to include the version they are first required at.
---
 ...-__rust_no_alloc_shim_is_unstable_v2.patch |  13 +++
 .../build-rusty-v8/149-gn_inputs_fix.patch    | 105 ++++++++++++++++++
 pkgs/build-support/build-rusty-v8/default.nix |  40 ++++---
 .../build-rusty-v8/gn_inputs_fix.patch        | 105 ------------------
 ...-__rust_no_alloc_shim_is_unstable_v2.patch |  13 ---
 .../build-support/build-rusty-v8/llvm22.patch |  60 ----------
 6 files changed, 142 insertions(+), 194 deletions(-)
 create mode 100644 pkgs/build-support/build-rusty-v8/139-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
 create mode 100644 pkgs/build-support/build-rusty-v8/149-gn_inputs_fix.patch
 delete mode 100644 pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch
 delete mode 100644 pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
 delete mode 100644 pkgs/build-support/build-rusty-v8/llvm22.patch

diff --git a/pkgs/build-support/build-rusty-v8/139-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch b/pkgs/build-support/build-rusty-v8/139-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
new file mode 100644
index 000000000000..8a01b8beadb3
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/139-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
@@ -0,0 +1,13 @@
+Submodule build contains modified content
+diff --git a/build/rust/allocator/lib.rs b/build/rust/allocator/lib.rs
+index 4b834e322..1970d664e 100644
+--- a/build/rust/allocator/lib.rs
++++ b/build/rust/allocator/lib.rs
+@@ -87,7 +87,6 @@ mod both_allocators {
+     /// rustc-generated shims we must define this symbol, since we are opting in
+     /// to unstable functionality. See https://github.com/rust-lang/rust/issues/123015
+     #[rustc_std_internal_symbol]
+-    #[linkage = "weak"]
+     fn __rust_no_alloc_shim_is_unstable_v2() {}
+ 
+     #[cfg(not(RUST_ALLOCATOR_NIGHTLY_CAPABILITY))]
diff --git a/pkgs/build-support/build-rusty-v8/149-gn_inputs_fix.patch b/pkgs/build-support/build-rusty-v8/149-gn_inputs_fix.patch
new file mode 100644
index 000000000000..19a8a7a86a0a
--- /dev/null
+++ b/pkgs/build-support/build-rusty-v8/149-gn_inputs_fix.patch
@@ -0,0 +1,105 @@
+Submodule build contains modified content
+diff --git a/build/toolchain/gcc_toolchain.gni b/build/toolchain/gcc_toolchain.gni
+index b9b5b0d76..4004f306e 100644
+--- a/build/toolchain/gcc_toolchain.gni
++++ b/build/toolchain/gcc_toolchain.gni
+@@ -712,7 +712,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_rlib") {
+@@ -745,7 +744,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_bin") {
+@@ -767,7 +765,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_cdylib") {
+@@ -790,7 +787,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_dylib") {
+@@ -815,7 +811,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_macro") {
+@@ -838,7 +833,6 @@ template("single_gcc_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+     }
+ 
+diff --git a/build/toolchain/apple/toolchain.gni b/build/toolchain/apple/toolchain.gni
+index 0aa4e736f..e3f59728d 100644
+--- a/build/toolchain/apple/toolchain.gni
++++ b/build/toolchain/apple/toolchain.gni
+@@ -325,7 +325,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS $bin_flag RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_rlib") {
+@@ -359,7 +358,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_bin") {
+@@ -392,7 +390,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_cdylib") {
+@@ -427,7 +424,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_dylib") {
+@@ -464,7 +460,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+ 
+       tool("rust_macro") {
+@@ -499,7 +494,6 @@ template("single_apple_toolchain") {
+             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
+         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${_cxx}\" {{source}} LDFLAGS $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
+         rust_sysroot = rust_sysroot_relative
+-        inputs = rustc_wrapper_inputs
+       }
+     }
+ 
diff --git a/pkgs/build-support/build-rusty-v8/default.nix b/pkgs/build-support/build-rusty-v8/default.nix
index 07a203a56ef1..1659b799e7db 100644
--- a/pkgs/build-support/build-rusty-v8/default.nix
+++ b/pkgs/build-support/build-rusty-v8/default.nix
@@ -26,6 +26,7 @@
   extraPatches ? [ ],
 }:
 {
+  fetchpatch,
   lib,
   stdenv,
   rustPlatform,
@@ -96,19 +97,15 @@ let
   };
 
   # Patches enabled based on rusty-v8 version.
-  versionedPatches =
-    lib.optionals (lib.versionAtLeast version "130.0.0") [
-      ./librusty_v8_no_downloads.patch
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "149.0.0") [
-      ./llvm22.patch
-    ]
-    ++ lib.optionals (lib.versionAtLeast version "149.0.0") [
-      ./gn_inputs_fix.patch
-    ]
-    ++ lib.optionals (stdenv.targetPlatform.isDarwin && lib.versionAtLeast version "140.0.0") [
-      ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
-    ];
+  versionedPatches = [
+    ./librusty_v8_no_downloads.patch
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "149.0.0") [
+    ./149-gn_inputs_fix.patch
+  ]
+  ++ lib.optionals (stdenv.targetPlatform.isDarwin && lib.versionAtLeast version "139.0.0") [
+    ./139-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
+  ];
 
   derivation = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "rusty-v8";
@@ -116,8 +113,6 @@ let
 
     inherit src cargoHash;
 
-    patches = versionedPatches ++ extraPatches;
-
     nativeBuildInputs = [
       llvmPackages.clang
       python3
@@ -140,8 +135,21 @@ let
       apple-sdk_15
     ];
 
+    patches = versionedPatches ++ extraPatches;
+
     postPatch = ''
+      # Provide the rust toolchain at the expected location
       ln -sv ${rustToolchain} third_party/rust-toolchain
+    ''
+    + lib.optionalString (lib.versionOlder llvmPackages.clang.version "22") ''
+      # Remove LLVM 22 compiler flags unknown to LLVM 21
+      substituteInPlace build/config/compiler/BUILD.gn \
+        --replace-quiet '-fno-lifetime-dse' "" \
+        --replace-quiet '-fdiagnostics-show-inlining-chain' "" \
+        --replace-quiet '-Wno-unsafe-buffer-usage-in-static-sized-array' "" \
+        --replace-quiet '-fsanitize-ignore-for-ubsan-feature=array-bounds' ""
+      substituteInPlace build/config/sanitizers/sanitizers.gni \
+        --replace-quiet '-fsanitize-ignore-for-ubsan-feature=''${invoker.sanitizer}' ""
     '';
 
     env = {
@@ -161,7 +169,7 @@ let
         ]
         # For older rusty-v8 versions, the V8 build submodule does not handle
         # the adler->adler2 Rust std lib transition natively.
-        ++ lib.optionals (lib.versionOlder version "149.0.0") [
+        ++ lib.optionals (lib.versionAtLeast version "145.0.0" && lib.versionOlder version "149.0.0") [
           "use_chromium_rust_toolchain=true"
           "removed_rust_stdlib_libs=[\"adler\"]"
           "added_rust_stdlib_libs=[\"adler2\"]"
diff --git a/pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch b/pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch
deleted file mode 100644
index 19a8a7a86a0a..000000000000
--- a/pkgs/build-support/build-rusty-v8/gn_inputs_fix.patch
+++ /dev/null
@@ -1,105 +0,0 @@
-Submodule build contains modified content
-diff --git a/build/toolchain/gcc_toolchain.gni b/build/toolchain/gcc_toolchain.gni
-index b9b5b0d76..4004f306e 100644
---- a/build/toolchain/gcc_toolchain.gni
-+++ b/build/toolchain/gcc_toolchain.gni
-@@ -712,7 +712,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_rlib") {
-@@ -745,7 +744,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_bin") {
-@@ -767,7 +765,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_cdylib") {
-@@ -790,7 +787,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_dylib") {
-@@ -815,7 +811,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_macro") {
-@@ -838,7 +833,6 @@ template("single_gcc_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS {{ldflags}} ${extra_ldflags} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
-     }
- 
-diff --git a/build/toolchain/apple/toolchain.gni b/build/toolchain/apple/toolchain.gni
-index 0aa4e736f..e3f59728d 100644
---- a/build/toolchain/apple/toolchain.gni
-+++ b/build/toolchain/apple/toolchain.gni
-@@ -325,7 +325,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS $bin_flag RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_rlib") {
-@@ -359,7 +358,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $rlibname -- -Clinker=\"$_cxx\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_bin") {
-@@ -392,7 +390,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $exename -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_cdylib") {
-@@ -427,7 +424,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_dylib") {
-@@ -464,7 +460,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$linker_driver_env $rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link,metadata=$rmetaname -o $dllname -- -Clinker=\"$linker_driver\" {{source}} LDFLAGS $linker_driver_args {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
- 
-       tool("rust_macro") {
-@@ -499,7 +494,6 @@ template("single_apple_toolchain") {
-             "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
-         command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $dllname -- -Clinker=\"${_cxx}\" {{source}} LDFLAGS $bin_flag {{ldflags}} RUSTENV {{rustenv}}"
-         rust_sysroot = rust_sysroot_relative
--        inputs = rustc_wrapper_inputs
-       }
-     }
- 
diff --git a/pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch b/pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
deleted file mode 100644
index 8a01b8beadb3..000000000000
--- a/pkgs/build-support/build-rusty-v8/librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-Submodule build contains modified content
-diff --git a/build/rust/allocator/lib.rs b/build/rust/allocator/lib.rs
-index 4b834e322..1970d664e 100644
---- a/build/rust/allocator/lib.rs
-+++ b/build/rust/allocator/lib.rs
-@@ -87,7 +87,6 @@ mod both_allocators {
-     /// rustc-generated shims we must define this symbol, since we are opting in
-     /// to unstable functionality. See https://github.com/rust-lang/rust/issues/123015
-     #[rustc_std_internal_symbol]
--    #[linkage = "weak"]
-     fn __rust_no_alloc_shim_is_unstable_v2() {}
- 
-     #[cfg(not(RUST_ALLOCATOR_NIGHTLY_CAPABILITY))]
diff --git a/pkgs/build-support/build-rusty-v8/llvm22.patch b/pkgs/build-support/build-rusty-v8/llvm22.patch
deleted file mode 100644
index aafc7e322e63..000000000000
--- a/pkgs/build-support/build-rusty-v8/llvm22.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-Submodule build contains modified content
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 1b53cb1d4..724f867f5 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -1916,7 +1916,6 @@ ubsan_hardening("c_array_bounds") {
-   # the related warning about "unsafe-buffer-usage-in-static-sized-array",
-   # since we know that the array bounds sanitizing will catch any out-of-
-   # bounds accesses.
--  cflags = [ "-Wno-unsafe-buffer-usage-in-static-sized-array" ]
- }
- 
- # Enable UBSan subset to ensure we always hit `return` statement in non-void
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 1b53cb1d4..51367ceb2 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -601,7 +601,6 @@ config("compiler") {
-     # Flags for diagnostics.
-     cflags += [ "-fcolor-diagnostics" ]
-     if (!is_win) {
--      cflags += [ "-fdiagnostics-show-inlining-chain" ]
-     } else {
-       # Combine after https://github.com/llvm/llvm-project/pull/192241
-       cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
-diff --git a/build/config/sanitizers/sanitizers.gni b/build/config/sanitizers/sanitizers.gni
-index 329a2fc8b..083b635e3 100644
---- a/build/config/sanitizers/sanitizers.gni
-+++ b/build/config/sanitizers/sanitizers.gni
-@@ -535,12 +535,6 @@ template("ubsan_hardening") {
-         "-fsanitize=${invoker.sanitizer}",
-         "-fsanitize-trap=${invoker.sanitizer}",
- 
--        # Prevents `__has_feature(undefined_behavior_sanitizer)`
--        # from evaluating true. Configs defined here are intended to
--        # be usable even in release builds, i.e. as widely as possible.
--        # It's important not to have full-on UBSan workarounds activate
--        # just because we built support for a specific sanitizer.
--        "-fsanitize-ignore-for-ubsan-feature=${invoker.sanitizer}",
-       ]
-       if (defined(invoker.cflags)) {
-         cflags += invoker.cflags
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index ff8022f04..59699e1d4 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -625,13 +625,6 @@ config("compiler") {
-       ]
-     }
- 
--    # The performance improvement does not seem worth the risk. See
--    # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
--    # for discussion.
--    if (!is_wasm) {
--      cflags += [ "-fno-lifetime-dse" ]
--    }
--
-     # TODO(hans): Remove this once Clang generates better optimized debug info
-     # by default. https://crbug.com/765793
-     cflags += [
