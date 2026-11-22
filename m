From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wasmtime: checks fail with `error: linker lld not found` (on `x86-64-v2` or higher)
Date: Sun, 22 Nov 2026 09:39:28 +0000
Message-ID: <575846.c7077286539@nixpkgs.nixlore.dev>
In-Reply-To: <575846@nixpkgs.nixlore.dev>
References: <575846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575846#issuecomment-7077286539
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Atemu. I could confirm your patch fixes the build issues of the wasmtime test suite and with some adaptations, tests pass (except for one I skipped).

```diff
diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 06461fe74b89..fe66cbdd4531 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -2,12 +2,17 @@
   lib,
   stdenv,
   rustPlatform,
+  makeRustPlatform,
+  buildEnv,
+  runCommand,
+  pkgsCross,
   fetchFromGitHub,
   buildPackages,
   cmake,
   pkg-config,
   zstd,
   installShellFiles,
+  writableTmpDirAsHomeHook,
   versionCheckHook,
   _experimental-update-script-combinators,
   nix-update-script,
@@ -37,8 +42,30 @@ let
   source = sources.${variant};
   # there is no LTS version of python3Packages.wasmtime yet
   hasPythonBinding = variant == "main";
+
+  # The test suite compiles guest programs for wasm32-wasip1, whose
+  # standard library is not part of the default rustc sysroot. Extend
+  # the sysroot with the std built by the wasi32 cross toolchain.
+  wasiTarget = pkgsCross.wasi32.stdenv.hostPlatform.rust.rustcTargetSpec;
+  rustc-wasi = buildPackages.rustc.override {
+    sysroot = buildEnv {
+      pname = "rustc-sysroot-wasi";
+      inherit (buildPackages.rustc.unwrapped) version;
+      paths = [
+        buildPackages.rustc.unwrapped
+        (runCommand "rust-std-${wasiTarget}" { } ''
+          mkdir -p $out/lib/rustlib
+          ln -s ${pkgsCross.wasi32.buildPackages.rustc.unwrapped}/lib/rustlib/${wasiTarget} $out/lib/rustlib/
+        '')
+      ];
+    };
+  };
+  rustPlatform' = makeRustPlatform {
+    inherit (buildPackages) cargo;
+    rustc = rustc-wasi;
+  };
 in
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform'.buildRustPackage (finalAttrs: {
   pname = "wasmtime";
   version = source.version;
 
@@ -77,6 +104,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ zstd ];
 
+  # wasm targets are linked with lld, which rustc looks up in PATH.
+  nativeCheckInputs = [
+    buildPackages.rustc.llvmPackages.lld
+    writableTmpDirAsHomeHook
+  ];
+
   doCheck =
     with stdenv.buildPlatform;
     # SIMD tests are only executed on platforms that support all
@@ -88,6 +121,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # error: linker `rust-lld` not found
       !isAarch64;
 
+  checkFlags = [
+    # Sets RLIMIT_DATA on the test process and fails to grow memory at
+    # all inside the build sandbox.
+    "--skip=custom_limiter_detect_os_oom_failure"
+  ];
+
   postInstall =
     let
       inherit (stdenv.hostPlatform.rust) cargoShortTarget;
```

This issue is also mentioned in other derivations such as `wasm-component-ld`: https://github.com/NixOS/nixpkgs/blob/3b0e47a213e7c62168391bdd4a1e5e98d143d932/pkgs/by-name/wa/wasm-component-ld/package.nix#L22-L24

I didn't want to add all this logic to the wasmtime derivation because it would need to be duplicated on other derivations that want something similar, this is why I just opened https://github.com/NixOS/nixpkgs/pull/575716, that I think we should merge until we have a better option.

One option could be to have at the rust builder something along the lines of `rustPlatform.withExtraTargets [ pkgsCross.wasi32 ]`.
