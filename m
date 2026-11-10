From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rust_1_99: drop
Date: Tue, 10 Nov 2026 13:31:55 +0000
Message-ID: <586088.patch.8f517a68fcdc@nixpkgs.nixlore.dev>
In-Reply-To: <586088@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088/commits/8f517a68fcdc45b87d08f11829d7283e09109a6b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...en-stack-size-to-llvm-worker-threads.patch | 208 ------------------
 pkgs/development/compilers/rust/1_99.nix      | 118 ----------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 328 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch
 delete mode 100644 pkgs/development/compilers/rust/1_99.nix

diff --git a/pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch b/pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch
deleted file mode 100644
index e95cae8f7900..000000000000
--- a/pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch
+++ /dev/null
@@ -1,208 +0,0 @@
-From 0f125fae31e2edec291b23707f0ee9eed9753202 Mon Sep 17 00:00:00 2001
-From: Paul Murphy <murp@redhat.com>
-Date: Thu, 24 Sep 2026 14:07:24 -0500
-Subject: [PATCH] Ensure llvm worker threads have sufficient stack space
-
-The rustc driver sets the default stack size to 16MB, however
-worker threads spawned by the backend will use std's default
-stack size (usually 2MB).
-
-Pass through the stack size chosen by the driver to the backend,
-and explicitly request the stack size.
-
-[OPNA2608]: Backported to 1.99.
----
- compiler/rustc_codegen_ssa/src/back/write.rs | 23 ++++++++++++++++++--
- compiler/rustc_interface/src/interface.rs    |  3 +++
- compiler/rustc_interface/src/util.rs         |  2 +-
- compiler/rustc_session/src/config.rs         |  5 +++++
- compiler/rustc_session/src/options.rs        |  1 +
- 5 files changed, 31 insertions(+), 3 deletions(-)
-
-diff --git a/compiler/rustc_codegen_ssa/src/back/write.rs b/compiler/rustc_codegen_ssa/src/back/write.rs
-index 147e4c43c7103..6f74218fc4085 100644
---- a/compiler/rustc_codegen_ssa/src/back/write.rs
-+++ b/compiler/rustc_codegen_ssa/src/back/write.rs
-@@ -998,6 +998,7 @@ fn do_thin_lto<B: WriteBackendMethods>(
-     exported_symbols_for_lto: &[String],
-     each_linked_rlib_for_lto: &[PathBuf],
-     needs_thin_lto: Vec<ThinLtoInput<B>>,
-+    stack_size: usize,
- ) -> Vec<CompiledModule> {
-     let _timer = prof.verbose_generic_activity("LLVM_thinlto");
- 
-@@ -1088,6 +1089,7 @@ fn do_thin_lto<B: WriteBackendMethods>(
-                     Arc::clone(&tm_factory),
-                     coordinator_send.clone(),
-                     item,
-+                    stack_size,
-                 );
-                 used_token_count += 1;
-             }
-@@ -1280,6 +1282,8 @@ fn start_executing_work<B: WriteBackendMethods>(
-         None
-     };
- 
-+    let stack_size = sess.opts.recommended_stack_size;
-+
-     let cgcx = CodegenContext {
-         crate_types: tcx.crate_types().to_vec(),
-         lto: sess.lto(),
-@@ -1542,6 +1546,7 @@ fn start_executing_work<B: WriteBackendMethods>(
-                             coordinator_send.clone(),
-                             &mut llvm_start_time,
-                             item,
-+                            stack_size,
-                         );
-                     }
-                 }
-@@ -1567,6 +1572,7 @@ fn start_executing_work<B: WriteBackendMethods>(
-                                 coordinator_send.clone(),
-                                 &mut llvm_start_time,
-                                 item,
-+                                stack_size,
-                             );
-                         } else {
-                             // There is no unstarted work, so let the main thread
-@@ -1610,6 +1616,7 @@ fn start_executing_work<B: WriteBackendMethods>(
-                         coordinator_send.clone(),
-                         &mut llvm_start_time,
-                         item,
-+                        stack_size,
-                     );
-                     running_with_own_token += 1;
-                 }
-@@ -1778,6 +1785,7 @@ fn start_executing_work<B: WriteBackendMethods>(
-                     &exported_symbols_for_lto,
-                     &[],
-                     needs_thin_lto,
-+                    stack_size,
-                 ));
-             } else {
-                 if let Some(allocator_module) = allocator_module.take() {
-@@ -1873,6 +1881,7 @@ fn spawn_work<'a, B: WriteBackendMethods>(
-     coordinator_send: Sender<Message<B>>,
-     llvm_start_time: &mut Option<VerboseTimingGuard<'a>>,
-     work: WorkItem<B>,
-+    stack_size: usize,
- ) {
-     if llvm_start_time.is_none() {
-         *llvm_start_time = Some(prof.verbose_generic_activity("LLVM_passes"));
-@@ -1906,7 +1915,11 @@ fn spawn_work<'a, B: WriteBackendMethods>(
-         };
-         drop(coordinator_send.send(msg));
-     };
--    std::thread::Builder::new().name(name).spawn(f).expect("failed to spawn work thread");
-+    std::thread::Builder::new()
-+        .name(name)
-+        .stack_size(stack_size)
-+        .spawn(f)
-+        .expect("failed to spawn work thread");
- }
- 
- fn spawn_thin_lto_work<B: WriteBackendMethods>(
-@@ -1916,6 +1929,7 @@ fn spawn_thin_lto_work<B: WriteBackendMethods>(
-     tm_factory: TargetMachineFactoryFn<B>,
-     coordinator_send: Sender<ThinLtoMessage>,
-     work: ThinLtoWorkItem<B>,
-+    stack_size: usize,
- ) {
-     let cgcx = cgcx.clone();
-     let prof = prof.clone();
-@@ -1948,7 +1962,11 @@ fn spawn_thin_lto_work<B: WriteBackendMethods>(
-         };
-         drop(coordinator_send.send(msg));
-     };
--    std::thread::Builder::new().name(name).spawn(f).expect("failed to spawn work thread");
-+    std::thread::Builder::new()
-+        .name(name)
-+        .stack_size(stack_size)
-+        .spawn(f)
-+        .expect("failed to spawn work thread");
- }
- 
- enum SharedEmitterMessage {
-@@ -2189,6 +2207,7 @@ impl<B: WriteBackendMethods> OngoingCodegen<B> {
-                         &crate_info.exported_symbols_for_lto,
-                         &crate_info.each_linked_rlib_file_for_lto,
-                         needs_thin_lto,
-+                        sess.opts.recommended_stack_size,
-                     ),
-                     allocator_module: None,
-                 }
-diff --git a/compiler/rustc_interface/src/interface.rs b/compiler/rustc_interface/src/interface.rs
-index 3e73bdbf5985f..7a6a49f37278a 100644
---- a/compiler/rustc_interface/src/interface.rs
-+++ b/compiler/rustc_interface/src/interface.rs
-@@ -432,6 +432,9 @@ pub fn run_compiler<R: Send>(config: Config, f: impl FnOnce(&Compiler) -> R + Se
-                 config.using_internal_features,
-             );
- 
-+            // STACK_SIZE is setup in run_in_thread_pool_with_globals, before arriving here.
-+            sess.opts.recommended_stack_size = *util::STACK_SIZE.get().unwrap();
-+
-             let codegen_backend = match config.make_codegen_backend {
-                 None => util::get_codegen_backend(
-                     &early_dcx,
-diff --git a/compiler/rustc_interface/src/util.rs b/compiler/rustc_interface/src/util.rs
-index 912f13929a349..d58b7bfddfc6d 100644
---- a/compiler/rustc_interface/src/util.rs
-+++ b/compiler/rustc_interface/src/util.rs
-@@ -21,6 +21,7 @@ use rustc_metadata::{DylibError, EncodedMetadata, load_symbol_from_dylib};
- use rustc_middle::dep_graph::WorkProductMap;
- use rustc_middle::ty::{CurrentGcx, TyCtxt};
- use rustc_query_impl::{CollectActiveJobsKind, collect_active_query_jobs};
-+pub use rustc_session::config::DEFAULT_STACK_SIZE;
- use rustc_session::config::{
-     Cfg, Jobs, OutFileName, OutputFilenames, OutputTypes, Sysroot, host_tuple,
- };
-@@ -142,7 +143,6 @@ pub(crate) fn check_abi_required_features(sess: &Session) {
- }
- 
- pub static STACK_SIZE: OnceLock<usize> = OnceLock::new();
--pub const DEFAULT_STACK_SIZE: usize = 17 * 1024 * 1024;
- 
- fn init_stack_size(early_dcx: &EarlyDiagCtxt) -> usize {
-     // Obey the environment setting or default
-diff --git a/compiler/rustc_session/src/config.rs b/compiler/rustc_session/src/config.rs
-index 753a4ed0d779a..798dcaf969965 100644
---- a/compiler/rustc_session/src/config.rs
-+++ b/compiler/rustc_session/src/config.rs
-@@ -51,6 +51,9 @@ mod native_libs;
- mod print_request;
- pub mod sigpipe;
- 
-+/// A recommended stack size for worker threads spawned within a session.
-+pub const DEFAULT_STACK_SIZE: usize = 17 * 1024 * 1024;
-+
- /// Special CPU name requesting the CPU of the current host.
- pub const NATIVE_CPU: &str = "native";
- 
-@@ -1516,6 +1519,7 @@ impl Default for Options {
-             target_modifiers: BTreeMap::default(),
-             mitigation_coverage_map: Default::default(),
-             jobs: Jobs { frontend: None, backend: None, linker: LinkerJobs::Default },
-+            recommended_stack_size: DEFAULT_STACK_SIZE,
-         }
-     }
- }
-@@ -3074,6 +3078,7 @@ pub fn build_session_options(early_dcx: &mut EarlyDiagCtxt, matches: &getopts::M
-         target_modifiers: collected_options.target_modifiers,
-         mitigation_coverage_map: collected_options.mitigations,
-         jobs,
-+        recommended_stack_size: DEFAULT_STACK_SIZE,
-     }
- }
- 
-diff --git a/compiler/rustc_session/src/options.rs b/compiler/rustc_session/src/options.rs
-index 13fc598d86bfa..5333bec0d58f4 100644
---- a/compiler/rustc_session/src/options.rs
-+++ b/compiler/rustc_session/src/options.rs
-@@ -438,6 +438,7 @@ top_level_options!(
-         color: ColorConfig [UNTRACKED],
-         verbose: bool [TRACKED_NO_CRATE_HASH],
-         jobs: Jobs [UNTRACKED],
-+        recommended_stack_size: usize [UNTRACKED],
-     }
- );
- 
diff --git a/pkgs/development/compilers/rust/1_99.nix b/pkgs/development/compilers/rust/1_99.nix
deleted file mode 100644
index a0428956482b..000000000000
--- a/pkgs/development/compilers/rust/1_99.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-# New rust versions should first go to staging.
-# Things to check after updating:
-# 1. Rustc should produce rust binaries on x86_64-linux, aarch64-linux and x86_64-darwin:
-#    i.e. nix-shell -p fd or @GrahamcOfBorg build fd on github
-#    This testing can be also done by other volunteers as part of the pull
-#    request review, in case platforms cannot be covered.
-# 2. The LLVM version used for building should match with rust upstream.
-#    Check the version number in the src/llvm-project git submodule in:
-#    https://github.com/rust-lang/rust/blob/<version-tag>/.gitmodules
-
-# Note: The way this is structured is:
-# 1. Import default.nix, and apply arguments as needed for the file-defined function
-# 2. Implicitly, all arguments to this file are applied to the function that is imported.
-#    if you want to add an argument to default.nix's top-level function, but not the function
-#    it instantiates, add it to the `removeAttrs` call below.
-{
-  stdenv,
-  lib,
-  newScope,
-  callPackage,
-  pkgsBuildTarget,
-  pkgsBuildBuild,
-  pkgsBuildHost,
-  pkgsHostTarget,
-  pkgsTargetTarget,
-  makeRustPlatform,
-  wrapRustcWith,
-  llvmPackages_23,
-  llvm,
-  cargo-auditable,
-  wrapCCWith,
-  overrideCC,
-  fetchpatch,
-}@args:
-let
-  llvmSharedFor =
-    pkgSet:
-    pkgSet.llvmPackages_23.libllvm.override (
-      {
-        enableSharedLibraries = true;
-      }
-      // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
-        # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
-        stdenv = pkgSet.stdenv.override {
-          allowedRequisites = null;
-          cc = pkgSet.pkgsBuildHost.llvmPackages_23.clangUseLLVM;
-        };
-      }
-    );
-in
-import ./default.nix
-  {
-    rustcVersion = "1.99.1";
-    rustcSha256 = "sha256-21a7xk20kc7aa3iigRptEhxjkziQb9lE9yAonL0CJFw=";
-
-    llvmSharedForBuild = llvmSharedFor pkgsBuildBuild;
-    llvmSharedForHost = llvmSharedFor pkgsBuildHost;
-    llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
-    llvmPackages = llvmPackages_23;
-
-    inherit cargo-auditable;
-
-    # For use at runtime
-    llvmShared = llvmSharedFor pkgsHostTarget;
-
-    # Note: the version MUST be the same version that we are building. Upstream
-    # ensures that each released compiler can compile itself:
-    # https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2438244363
-    bootstrapVersion = "1.99.1";
-
-    # fetch hashes by running `print-hashes.sh ${bootstrapVersion}`
-    bootstrapHashes = {
-      i686-unknown-linux-gnu = "4ec7d2dece30bbf56c2423c24b87c50dd556fd08e3c803c6c300bcb3343bc42c";
-      x86_64-unknown-linux-gnu = "aded4e6c1d580415e7b594a3080d8e23e9cbe06f159f97e300aa6875211f71bf";
-      x86_64-unknown-linux-musl = "553f0b4f8789da1552514e99a23d5733e2afb62059c56b8965c8e4b03e6f70a3";
-      arm-unknown-linux-gnueabihf = "3ae3d8424847bfa7376b83a576f223e55028cb16f9c8e8b3e20b00450b5c6f9e";
-      armv7-unknown-linux-gnueabihf = "60e6c555137de78d29ddfc1cc8a879f418da462ab28ce97701b93a581b1a5ab0";
-      aarch64-unknown-linux-gnu = "703b190f0d723ae68985797f3bb5f62f01b1723f138464c6f30f32b766eb0abf";
-      aarch64-unknown-linux-musl = "83dc2ff5a720b3d7665dde0524b9d8d5cabb893b8c52ca3485d28702741ec384";
-      x86_64-apple-darwin = "ca9900354aeaa5d31c47ce8e07ac90e9fb7377b39ca10e3981a85d6008679522";
-      aarch64-apple-darwin = "b73b6a78c4e7171a8fe1b4bee5342273605c5c9a9a4997554c15bb3ce2753b6a";
-      powerpc64-unknown-linux-gnu = "3b37ee1866ff6657139d77c0046c2071299e698487da29ab11ded59989b81c67";
-      powerpc64le-unknown-linux-gnu = "efed6b2c054100a8fe3d333e4f09941fb2d72daf2d4d6a73baa11be9e355f032";
-      powerpc64le-unknown-linux-musl = "3ff2a27b4b7ee1ae0e75450f4e446cd4b27685b2e229a82bee633f3df28dd41c";
-      riscv64gc-unknown-linux-gnu = "b66f5a0ce75cab10fa38b6f1ec989d0b2f4310da5efd24f3dd2573e6fae2dfd3";
-      s390x-unknown-linux-gnu = "6998cd09229d60468ee2002d3c3bb0db4084e1a6582ef551b3322b520bc3127d";
-      loongarch64-unknown-linux-gnu = "cb387b33f097fe9e2c64dd1d3a18200dc36910124eb2aa121b8e406344fb972d";
-      loongarch64-unknown-linux-musl = "72ff7e74b93cb78ecb4109dbded6cc50d1a22d8a2c89d6b7ca74e33878b2a5f9";
-      x86_64-unknown-freebsd = "ae86ea93813f33003fc329b404bcd9343502621a7a6a0a6f758bfcd16a1f5d87";
-    };
-
-    selectRustPackage = pkgs: pkgs.rust_1_99;
-
-    rustcPatches = [
-      # https://github.com/rust-lang/rust/pull/161767
-      (fetchpatch {
-        name = "0001-rustc-DEFAULT_STACK_SIZE-17MiB.patch";
-        url = "https://github.com/rust-lang/rust/commit/d3a3f135a353104f5e413c1cdced76e06f73d999.patch";
-        hash = "sha256-YpA5RPSHZ0x5Jfa3Ev0VFdnqxtzmvcfJwOtv9nVNOJg=";
-      })
-
-      # https://github.com/rust-lang/rust/pull/163289
-      # Backported to 1.99 (would otherwise require pulling in https://github.com/rust-lang/rust/commit/51673f89e1d7ff9a0753baa8836177c1052942bc)
-      ./0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch
-    ];
-  }
-
-  (
-    removeAttrs args [
-      "llvmPackages_23"
-      "llvm"
-      "wrapCCWith"
-      "overrideCC"
-      "pkgsHostTarget"
-      "fetchpatch"
-      "cargo-auditable"
-    ]
-  )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d10767969446..768aa0b9f585 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3690,14 +3690,12 @@ with pkgs;
   wrapRustcWith = { rustc-unwrapped, ... }@args: callPackage ../build-support/rust/rustc-wrapper args;
   wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
 
-  rust_1_99 = callPackage ../development/compilers/rust/1_99.nix { };
   rust_1_100 = callPackage ../development/compilers/rust/1_100.nix { };
   rust = rust_1_100;
 
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix { };
 
-  rustPackages_1_99 = rust_1_99.packages.stable;
   rustPackages_1_100 = rust_1_100.packages.stable;
   rustPackages = rustPackages_1_100;
 
