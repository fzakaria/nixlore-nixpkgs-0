From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc-unwrapped: Fix build on powerpc64-linux
Date: Mon, 26 Oct 2026 13:59:26 +0000
Message-ID: <579230.patch.af3bbef9f1d9@nixpkgs.nixlore.dev>
In-Reply-To: <579230@nixpkgs.nixlore.dev>
References: <579230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579230/commits/af3bbef9f1d9195a94ef5b1e55f9813ae75cf688
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...en-stack-size-to-llvm-worker-threads.patch | 208 ++++++++++++++++++
 pkgs/development/compilers/rust/1_99.nix      |  13 ++
 pkgs/development/compilers/rust/rustc.nix     |   6 +
 3 files changed, 227 insertions(+)
 create mode 100644 pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch

diff --git a/pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch b/pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch
new file mode 100644
index 000000000000..e95cae8f7900
--- /dev/null
+++ b/pkgs/development/compilers/rust/0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch
@@ -0,0 +1,208 @@
+From 0f125fae31e2edec291b23707f0ee9eed9753202 Mon Sep 17 00:00:00 2001
+From: Paul Murphy <murp@redhat.com>
+Date: Thu, 24 Sep 2026 14:07:24 -0500
+Subject: [PATCH] Ensure llvm worker threads have sufficient stack space
+
+The rustc driver sets the default stack size to 16MB, however
+worker threads spawned by the backend will use std's default
+stack size (usually 2MB).
+
+Pass through the stack size chosen by the driver to the backend,
+and explicitly request the stack size.
+
+[OPNA2608]: Backported to 1.99.
+---
+ compiler/rustc_codegen_ssa/src/back/write.rs | 23 ++++++++++++++++++--
+ compiler/rustc_interface/src/interface.rs    |  3 +++
+ compiler/rustc_interface/src/util.rs         |  2 +-
+ compiler/rustc_session/src/config.rs         |  5 +++++
+ compiler/rustc_session/src/options.rs        |  1 +
+ 5 files changed, 31 insertions(+), 3 deletions(-)
+
+diff --git a/compiler/rustc_codegen_ssa/src/back/write.rs b/compiler/rustc_codegen_ssa/src/back/write.rs
+index 147e4c43c7103..6f74218fc4085 100644
+--- a/compiler/rustc_codegen_ssa/src/back/write.rs
++++ b/compiler/rustc_codegen_ssa/src/back/write.rs
+@@ -998,6 +998,7 @@ fn do_thin_lto<B: WriteBackendMethods>(
+     exported_symbols_for_lto: &[String],
+     each_linked_rlib_for_lto: &[PathBuf],
+     needs_thin_lto: Vec<ThinLtoInput<B>>,
++    stack_size: usize,
+ ) -> Vec<CompiledModule> {
+     let _timer = prof.verbose_generic_activity("LLVM_thinlto");
+ 
+@@ -1088,6 +1089,7 @@ fn do_thin_lto<B: WriteBackendMethods>(
+                     Arc::clone(&tm_factory),
+                     coordinator_send.clone(),
+                     item,
++                    stack_size,
+                 );
+                 used_token_count += 1;
+             }
+@@ -1280,6 +1282,8 @@ fn start_executing_work<B: WriteBackendMethods>(
+         None
+     };
+ 
++    let stack_size = sess.opts.recommended_stack_size;
++
+     let cgcx = CodegenContext {
+         crate_types: tcx.crate_types().to_vec(),
+         lto: sess.lto(),
+@@ -1542,6 +1546,7 @@ fn start_executing_work<B: WriteBackendMethods>(
+                             coordinator_send.clone(),
+                             &mut llvm_start_time,
+                             item,
++                            stack_size,
+                         );
+                     }
+                 }
+@@ -1567,6 +1572,7 @@ fn start_executing_work<B: WriteBackendMethods>(
+                                 coordinator_send.clone(),
+                                 &mut llvm_start_time,
+                                 item,
++                                stack_size,
+                             );
+                         } else {
+                             // There is no unstarted work, so let the main thread
+@@ -1610,6 +1616,7 @@ fn start_executing_work<B: WriteBackendMethods>(
+                         coordinator_send.clone(),
+                         &mut llvm_start_time,
+                         item,
++                        stack_size,
+                     );
+                     running_with_own_token += 1;
+                 }
+@@ -1778,6 +1785,7 @@ fn start_executing_work<B: WriteBackendMethods>(
+                     &exported_symbols_for_lto,
+                     &[],
+                     needs_thin_lto,
++                    stack_size,
+                 ));
+             } else {
+                 if let Some(allocator_module) = allocator_module.take() {
+@@ -1873,6 +1881,7 @@ fn spawn_work<'a, B: WriteBackendMethods>(
+     coordinator_send: Sender<Message<B>>,
+     llvm_start_time: &mut Option<VerboseTimingGuard<'a>>,
+     work: WorkItem<B>,
++    stack_size: usize,
+ ) {
+     if llvm_start_time.is_none() {
+         *llvm_start_time = Some(prof.verbose_generic_activity("LLVM_passes"));
+@@ -1906,7 +1915,11 @@ fn spawn_work<'a, B: WriteBackendMethods>(
+         };
+         drop(coordinator_send.send(msg));
+     };
+-    std::thread::Builder::new().name(name).spawn(f).expect("failed to spawn work thread");
++    std::thread::Builder::new()
++        .name(name)
++        .stack_size(stack_size)
++        .spawn(f)
++        .expect("failed to spawn work thread");
+ }
+ 
+ fn spawn_thin_lto_work<B: WriteBackendMethods>(
+@@ -1916,6 +1929,7 @@ fn spawn_thin_lto_work<B: WriteBackendMethods>(
+     tm_factory: TargetMachineFactoryFn<B>,
+     coordinator_send: Sender<ThinLtoMessage>,
+     work: ThinLtoWorkItem<B>,
++    stack_size: usize,
+ ) {
+     let cgcx = cgcx.clone();
+     let prof = prof.clone();
+@@ -1948,7 +1962,11 @@ fn spawn_thin_lto_work<B: WriteBackendMethods>(
+         };
+         drop(coordinator_send.send(msg));
+     };
+-    std::thread::Builder::new().name(name).spawn(f).expect("failed to spawn work thread");
++    std::thread::Builder::new()
++        .name(name)
++        .stack_size(stack_size)
++        .spawn(f)
++        .expect("failed to spawn work thread");
+ }
+ 
+ enum SharedEmitterMessage {
+@@ -2189,6 +2207,7 @@ impl<B: WriteBackendMethods> OngoingCodegen<B> {
+                         &crate_info.exported_symbols_for_lto,
+                         &crate_info.each_linked_rlib_file_for_lto,
+                         needs_thin_lto,
++                        sess.opts.recommended_stack_size,
+                     ),
+                     allocator_module: None,
+                 }
+diff --git a/compiler/rustc_interface/src/interface.rs b/compiler/rustc_interface/src/interface.rs
+index 3e73bdbf5985f..7a6a49f37278a 100644
+--- a/compiler/rustc_interface/src/interface.rs
++++ b/compiler/rustc_interface/src/interface.rs
+@@ -432,6 +432,9 @@ pub fn run_compiler<R: Send>(config: Config, f: impl FnOnce(&Compiler) -> R + Se
+                 config.using_internal_features,
+             );
+ 
++            // STACK_SIZE is setup in run_in_thread_pool_with_globals, before arriving here.
++            sess.opts.recommended_stack_size = *util::STACK_SIZE.get().unwrap();
++
+             let codegen_backend = match config.make_codegen_backend {
+                 None => util::get_codegen_backend(
+                     &early_dcx,
+diff --git a/compiler/rustc_interface/src/util.rs b/compiler/rustc_interface/src/util.rs
+index 912f13929a349..d58b7bfddfc6d 100644
+--- a/compiler/rustc_interface/src/util.rs
++++ b/compiler/rustc_interface/src/util.rs
+@@ -21,6 +21,7 @@ use rustc_metadata::{DylibError, EncodedMetadata, load_symbol_from_dylib};
+ use rustc_middle::dep_graph::WorkProductMap;
+ use rustc_middle::ty::{CurrentGcx, TyCtxt};
+ use rustc_query_impl::{CollectActiveJobsKind, collect_active_query_jobs};
++pub use rustc_session::config::DEFAULT_STACK_SIZE;
+ use rustc_session::config::{
+     Cfg, Jobs, OutFileName, OutputFilenames, OutputTypes, Sysroot, host_tuple,
+ };
+@@ -142,7 +143,6 @@ pub(crate) fn check_abi_required_features(sess: &Session) {
+ }
+ 
+ pub static STACK_SIZE: OnceLock<usize> = OnceLock::new();
+-pub const DEFAULT_STACK_SIZE: usize = 17 * 1024 * 1024;
+ 
+ fn init_stack_size(early_dcx: &EarlyDiagCtxt) -> usize {
+     // Obey the environment setting or default
+diff --git a/compiler/rustc_session/src/config.rs b/compiler/rustc_session/src/config.rs
+index 753a4ed0d779a..798dcaf969965 100644
+--- a/compiler/rustc_session/src/config.rs
++++ b/compiler/rustc_session/src/config.rs
+@@ -51,6 +51,9 @@ mod native_libs;
+ mod print_request;
+ pub mod sigpipe;
+ 
++/// A recommended stack size for worker threads spawned within a session.
++pub const DEFAULT_STACK_SIZE: usize = 17 * 1024 * 1024;
++
+ /// Special CPU name requesting the CPU of the current host.
+ pub const NATIVE_CPU: &str = "native";
+ 
+@@ -1516,6 +1519,7 @@ impl Default for Options {
+             target_modifiers: BTreeMap::default(),
+             mitigation_coverage_map: Default::default(),
+             jobs: Jobs { frontend: None, backend: None, linker: LinkerJobs::Default },
++            recommended_stack_size: DEFAULT_STACK_SIZE,
+         }
+     }
+ }
+@@ -3074,6 +3078,7 @@ pub fn build_session_options(early_dcx: &mut EarlyDiagCtxt, matches: &getopts::M
+         target_modifiers: collected_options.target_modifiers,
+         mitigation_coverage_map: collected_options.mitigations,
+         jobs,
++        recommended_stack_size: DEFAULT_STACK_SIZE,
+     }
+ }
+ 
+diff --git a/compiler/rustc_session/src/options.rs b/compiler/rustc_session/src/options.rs
+index 13fc598d86bfa..5333bec0d58f4 100644
+--- a/compiler/rustc_session/src/options.rs
++++ b/compiler/rustc_session/src/options.rs
+@@ -438,6 +438,7 @@ top_level_options!(
+         color: ColorConfig [UNTRACKED],
+         verbose: bool [TRACKED_NO_CRATE_HASH],
+         jobs: Jobs [UNTRACKED],
++        recommended_stack_size: usize [UNTRACKED],
+     }
+ );
+ 
diff --git a/pkgs/development/compilers/rust/1_99.nix b/pkgs/development/compilers/rust/1_99.nix
index 0e05d4a92f52..87566ca5c005 100644
--- a/pkgs/development/compilers/rust/1_99.nix
+++ b/pkgs/development/compilers/rust/1_99.nix
@@ -89,6 +89,19 @@ import ./default.nix
     };
 
     selectRustPackage = pkgs: pkgs.rust_1_99;
+
+    rustcPatches = [
+      # https://github.com/rust-lang/rust/pull/161767
+      (fetchpatch {
+        name = "0001-rustc-DEFAULT_STACK_SIZE-17MiB.patch";
+        url = "https://github.com/rust-lang/rust/commit/d3a3f135a353104f5e413c1cdced76e06f73d999.patch";
+        hash = "sha256-YpA5RPSHZ0x5Jfa3Ev0VFdnqxtzmvcfJwOtv9nVNOJg=";
+      })
+
+      # https://github.com/rust-lang/rust/pull/163289
+      # Backported to 1.99 (would otherwise require pulling in https://github.com/rust-lang/rust/commit/51673f89e1d7ff9a0753baa8836177c1052942bc)
+      ./0002-rustc-Pass-chosen-stack-size-to-llvm-worker-threads.patch
+    ];
   }
 
   (
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index a2cfbe1b4a9f..15b7fa52b014 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -106,6 +106,12 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     );
     RUSTDOCFLAGS = "-A rustdoc::broken-intra-doc-links";
+  }
+  // lib.optionalAttrs ((lib.versions.majorMinor rustc.version) == "1.99") {
+    # https://github.com/rust-lang/rust/issues/161742
+    # https://github.com/rust-lang/rust/issues/163272
+    # Default in built rustc is patched, still need to override the one from the unpatched prebuilt binaries
+    RUST_MIN_STACK = 17 * 1024 * 1024;
   };
 
   # We need rust to build rust. If we don't provide it, configure will try to download it.
