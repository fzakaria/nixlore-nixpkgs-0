From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Fri, 21 Nov 2025 13:09:58 +0000
Message-ID: <463349.rc2549715899@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2547710825@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2547710825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2549715899
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  preBuild = ''
> +    pushd ${finalAttrs.npmRoot}
> +    npm run build
> +    popd
> +
> +    pushd crates/core
> +    cargo build --release --target=wasm32-wasip1

I managed to make some progress towards compiling the `engine.wasm` thingy:
```diff
diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
index cbbcaf45a235a..23b1e7f555f18 100644
--- a/pkgs/by-name/ex/extism-js/package.nix
+++ b/pkgs/by-name/ex/extism-js/package.nix
@@ -7,9 +7,25 @@
   pkg-config,
   rustPlatform,
   zstd,
+  cargo,
+  makeRustPlatform,
+  pkgsCross,
+  runCommand,
+  multiStdenv,
 }:

-rustPlatform.buildRustPackage (finalAttrs: {
+let
+  rustPlatform' = makeRustPlatform {
+    inherit cargo;
+    rustc = pkgsCross.wasi32.buildPackages.rustc;
+    stdenv = multiStdenv;
+  };
+
+  clangCross = pkgsCross.wasi32.buildPackages.clang;
+  wasmlibc = pkgsCross.wasi32.stdenv.cc.libc;
+in
+
+rustPlatform'.buildRustPackage (finalAttrs: {
   pname = "extism-js";
   version = "1.5.1-unstable-2025-11-20";

@@ -26,24 +42,37 @@ rustPlatform.buildRustPackage (finalAttrs: {

   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    inherit src;
+    inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
     hash = "sha256-XrydnNXXhy/2sZXUGHuZvy+WF7dYIywrUAj8OHGlVRM=";
   };

   npmRoot = "crates/core/src/prelude";

+  # https://github.com/DelSkayn/rquickjs/blob/7e921da7637ce6c330ab206f17d9ae5d275d8755/sys/build.rs#L216-L230
+  env.WASI_SDK = runCommand "wasi-sdk" { } ''
+    mkdir -p $out/bin
+    ln -s ${clangCross}/bin/wasm32-unknown-wasi-clang $out/bin/clang
+    ln -s ${clangCross}/bin/wasm32-unknown-wasi-ar $out/bin/ar
+    mkdir -p $out/share
+    ln -s ${wasmlibc} $out/share/wasi-sysroot
+  '';
+
   nativeBuildInputs = [
     nodejs
     npmHooks.npmConfigHook
     pkg-config
-    #rustPlatform.bindgenHook
+    rustPlatform'.bindgenHook
   ];

   preBuild = ''
     pushd ${finalAttrs.npmRoot}
     npm run build
     popd
+
+    pushd crates/core
+    cargo build --release --target=wasm32-wasip1
+    popd
   '';

   buildInputs = [
@@ -55,11 +84,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };

   meta = {
-    changelog = "https://github.com/extism/js-pdk/releases/tag/${src.tag}";
+    # changelog = "https://github.com/extism/js-pdk/releases/tag/${src.tag}";
     description = "Write Extism plugins in JavaScript & TypeScript";
     homepage = "https://github.com/extism/js-pdk";
     license = lib.licenses.bsd3;
     mainProgram = "extism-js";
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
```
Unfortunately I'm now getting clang errors regarding 32 bit libs which I'm unsure how to solve (I've already tried `multiStdenv`, but doesn't seem to help):
```
error: failed to run custom build command for `rquickjs-sys v0.8.1`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/rquickjs-sys-1ac8e795cf41328a/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-env-changed=CARGO_FEATURE_BINDGEN
  cargo:rerun-if-env-changed=CARGO_FEATURE_UPDATE_BINDINGS
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_BYTECODE
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_GC
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_GC_FREE
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_FREE
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_LEAKS
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_MEM
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_OBJECTS
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_ATOMS
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_SHAPES
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_MODULE_RESOLVE
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_PROMISE
  cargo:rerun-if-env-changed=CARGO_FEATURE_DUMP_READ_OBJECT

  --- stderr
  clang version 21.1.2
  Target: wasm32-unknown-wasip1
  Thread model: posix
  InstalledDir:
  #include "..." search starts here:
  #include <...> search starts here:
   /nix/store/7n04kxlwsxf5d6anjnq9lwwaggp80i59-zstd-1.5.7-dev/include
   /nix/store/k2s6xfca52n25yb8b6f58i87kszp3m7g-clang-wrapper-21.1.2/resource-root/include
   /nix/store/dqgfdpr53ldqmdfmginb1z6kzslkzsdl-glibc-2.40-66-dev/include
  End of search list.
  warning: argument unused during compilation: '--gcc-toolchain=/nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0' [-Wunused-command-line-argument]
  /nix/store/dqgfdpr53ldqmdfmginb1z6kzslkzsdl-glibc-2.40-66-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found
  clang diag: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/68ndh04pl2hhhizsarvzwa9cnlp7zj3d-gcc-14.3.0' [-Wunused-command-line-argument]

  thread 'main' panicked at /build/extism-js-1.5.1-unstable-2025-11-20-vendor/rquickjs-sys-0.8.1/build.rs:311:39:
  Unable to generate bindings: ClangDiagnostic("/nix/store/dqgfdpr53ldqmdfmginb1z6kzslkzsdl-glibc-2.40-66-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-32.h' file not found\n")
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
(requires PR https://github.com/NixOS/nixpkgs/pull/463720)
