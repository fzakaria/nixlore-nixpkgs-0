From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.owl: fix for GCC 15
Date: Fri, 16 Jan 2026 15:57:10 +0000
Message-ID: <479939.c3760723902@nixpkgs.nixlore.dev>
In-Reply-To: <479939@nixpkgs.nixlore.dev>
References: <479939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479939#issuecomment-3760723902
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479939`
Commit: [`5c603601b15d623b195c7f819cb030443c7de7e3`](https://github.com/NixOS/nixpkgs/commit/5c603601b15d623b195c7f819cb030443c7de7e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c603601b15d623b195c7f819cb030443c7de7e3..pull/479939/head))
Merge: [`3ad0960b2218a6bcf3e750f9b670dd7c70b164c1`](https://github.com/NixOS/nixpkgs/commit/3ad0960b2218a6bcf3e750f9b670dd7c70b164c1)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/21071826546

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- ocamlPackages.owl
- ocamlPackages.owl-base
- ocamlPackages_latest.owl
- ocamlPackages_latest.owl-base

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- ocamlPackages.owl
- ocamlPackages.owl-base
- ocamlPackages_latest.owl
- ocamlPackages_latest.owl-base

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- ocamlPackages.owl
- ocamlPackages.owl-base
- ocamlPackages_latest.owl
- ocamlPackages_latest.owl-base

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- ocamlPackages.owl
- ocamlPackages_latest.owl

  :white_check_mark: 2 packages built:

- ocamlPackages.owl-base
- ocamlPackages_latest.owl-base

---

Error logs: `aarch64-darwin`

ocamlPackages.owl
<pre>Done: 97% (1604/1637, 33 left, 1 failed) (jobs: 3)

Done: 98% (1606/1637, 31 left, 1 failed) (jobs: 3)

Done: 98% (1610/1637, 27 left, 1 failed) (jobs: 1)

Done: 98% (1612/1637, 25 left, 1 failed) (jobs: 3)

Done: 98% (1614/1637, 23 left, 1 failed) (jobs: 3)

Done: 98% (1616/1637, 21 left, 1 failed) (jobs: 3)

Done: 98% (1618/1637, 19 left, 1 failed) (jobs: 2)

Done: 99% (1622/1637, 15 left, 1 failed) (jobs: 1)

Done: 99% (1624/1637, 13 left, 1 failed) (jobs: 2)

Done: 99% (1627/1637, 10 left, 1 failed) (jobs: 1)
                                                  </pre>

ocamlPackages_latest.owl
<pre>Done: 98% (1606/1637, 31 left, 1 failed) (jobs: 2)

Done: 98% (1608/1637, 29 left, 1 failed) (jobs: 2)

Done: 98% (1610/1637, 27 left, 1 failed) (jobs: 1)

Done: 98% (1612/1637, 25 left, 1 failed) (jobs: 3)

Done: 98% (1614/1637, 23 left, 1 failed) (jobs: 3)

Done: 98% (1616/1637, 21 left, 1 failed) (jobs: 3)

Done: 98% (1620/1637, 17 left, 1 failed) (jobs: 1)

Done: 99% (1622/1637, 15 left, 1 failed) (jobs: 1)

Done: 99% (1624/1637, 13 left, 1 failed) (jobs: 2)

Done: 99% (1627/1637, 10 left, 1 failed) (jobs: 1)
                                                  </pre>

edit: i dont really know what caused clang to crash, i tried patching away [some math related configure flags](https://github.com/owlbarn/owl/blob/3e66ccb0b1d21b73fa703f3d3f416ec0107860a4/src/owl/config/configure.ml#L155) but that didnt help

here the relevant log on aarch64-darwin
<pre>Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pfz3c60x5a0hbv8qgxmz02bhafsm50ar-owl-1.2.tbz-patched
source root is owl-1.2.tbz-patched
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[1;35mWarning[0m: Cache directories could not be created: Operation not permitted;
disabling cache
[3mHint:[0m Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
created
Scanned 0 directories
                     
Scanned 700 directories
                       
Scanned 2000 directories
                        
Done: 100% (2/2, 0 left) (jobs: 0)
                                  
Done: 100% (2/2, 0 left) (jobs: 0)
                                  
Done: 100% (2/2, 0 left) (jobs: 0)
                                  
Done: 100% (2/2, 0 left) (jobs: 0)
                                  
Done: 0% (2/528, 526 left) (jobs: 0)
                                    
Done: 2% (14/528, 514 left) (jobs: 0)
                                     
Done: 3% (16/528, 512 left) (jobs: 0)
                                     
Done: 2% (16/787, 771 left) (jobs: 0)
                                     
Done: 29% (352/1194, 842 left) (jobs: 0)
                                        
Done: 25% (353/1403, 1050 left) (jobs: 0)
                                         
Done: 38% (543/1404, 861 left) (jobs: 0)
                                        
Done: 50% (769/1518, 749 left) (jobs: 0)
                                        
Done: 47% (775/1637, 862 left) (jobs: 2)
                                        
Done: 47% (776/1637, 861 left) (jobs: 1)
                                        
Done: 47% (777/1637, 860 left) (jobs: 1)
                                        
Done: 47% (778/1637, 859 left) (jobs: 1)
                                        
Done: 47% (780/1637, 857 left) (jobs: 12)
                                         
[2m(cd _build/default/src/owl && /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang -O2 -fno-strict-aliasing -fwrapv -pthread -D_FILE_OFFSET_BITS=64 -Wall -fdiagnostics-color=always -g -O3 -march=native -funroll-loops -fno-math-errno -fno-rounding-math -fno-signaling-nans -fexcess-precision=fast -DSFMT_MEXP=19937 -fno-strict-aliasing -g -I /nix/store/bmcfl11mvk4wp6bx3jw65vr9qlqgfyfc-ocaml-5.3.0/lib/ocaml -I /nix/store/bmcfl11mvk4wp6bx3jw65vr9qlqgfyfc-ocaml-5.3.0/lib/ocaml/str -I /nix/store/bmcfl11mvk4wp6bx3jw65vr9qlqgfyfc-ocaml-5.3.0/lib/ocaml/unix -I /nix/store/gk3g807nbrzhfi2fni8s20xr781hg5i7-ocaml5.3.0-stdlib-shims-0.3.0/lib/ocaml/5.3.0/site-lib/stdlib-shims -I /nix/store/h731v3z65m45f7cqp7dggr7h427qrr2l-ocaml5.3.0-integers-0.7.0/lib/ocaml/5.3.0/site-lib/integers -I /nix/store/kdync9b2q2isnilfkv0dyr86hippc2l9-ocaml5.3.0-npy-0.0.9/lib/ocaml/5.3.0/site-lib/npy -I /nix/store/sczh9fpqdq1wpvn09myp5f9ssiws4158-ocaml5.3.0-owl-base-1.2/lib/ocaml/5.3.0/site-lib/owl-base -I /nix/store/wpb5vjls07r594n4lky6bb372v9xac8f-ocaml5.3.0-camlzip-1.11/lib/ocaml/5.3.0/site-lib/zip -I /nix/store/zq7fb7vcxira7cnpzx9hw7rdwk4n633p-ocaml5.3.0-ctypes-0.24.0/lib/ocaml/5.3.0/site-lib/ctypes -I /nix/store/zq7fb7vcxira7cnpzx9hw7rdwk4n633p-ocaml5.3.0-ctypes-0.24.0/lib/ocaml/5.3.0/site-lib/ctypes/stubs -o constf.o -c constf.c)[0m
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
clang: [1;35mwarning: [0m[1moptimization flag '-fno-signaling-nans' is not supported [-Wignored-optimization-argument][0m
Done: 47% (780/1637, 857 left) (jobs: 12)
                                         
...
                                    
Done: 81% (1328/1637, 309 left) (jobs: 12)
                                          
[0;1mFile "src/owl/dune", line 70, characters 3-25:[0m
70 |    owl_ndarray_maths_stub
        ^^^^^^^^^^^^^^^^^^^^^^
[2m(cd _build/default/src/owl && /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang -O2 -fno-strict-aliasing -fwrapv -pthread -D_FILE_OFFSET_BITS=64 -Wall -fdiagnostics-color=always -g -O3 -march=native -funroll-loops -fno-math-errno -fno-rounding-math -fno-signaling-nans -fexcess-precision=fast -DSFMT_MEXP=19937 -fno-strict-aliasing -g -I /nix/store/bmcfl11mvk4wp6bx3jw65vr9qlqgfyfc-ocaml-5.3.0/lib/ocaml -I /nix/store/bmcfl11mvk4wp6bx3jw65vr9qlqgfyfc-ocaml-5.3.0/lib/ocaml/str -I /nix/store/bmcfl11mvk4wp6bx3jw65vr9qlqgfyfc-ocaml-5.3.0/lib/ocaml/unix -I /nix/store/gk3g807nbrzhfi2fni8s20xr781hg5i7-ocaml5.3.0-stdlib-shims-0.3.0/lib/ocaml/5.3.0/site-lib/stdlib-shims -I /nix/store/h731v3z65m45f7cqp7dggr7h427qrr2l-ocaml5.3.0-integers-0.7.0/lib/ocaml/5.3.0/site-lib/integers -I /nix/store/kdync9b2q2isnilfkv0dyr86hippc2l9-ocaml5.3.0-npy-0.0.9/lib/ocaml/5.3.0/site-lib/npy -I /nix/store/sczh9fpqdq1wpvn09myp5f9ssiws4158-ocaml5.3.0-owl-base-1.2/lib/ocaml/5.3.0/site-lib/owl-base -I /nix/store/wpb5vjls07r594n4lky6bb372v9xac8f-ocaml5.3.0-camlzip-1.11/lib/ocaml/5.3.0/site-lib/zip -I /nix/store/zq7fb7vcxira7cnpzx9hw7rdwk4n633p-ocaml5.3.0-ctypes-0.24.0/lib/ocaml/5.3.0/site-lib/ctypes -I /nix/store/zq7fb7vcxira7cnpzx9hw7rdwk4n633p-ocaml5.3.0-ctypes-0.24.0/lib/ocaml/5.3.0/site-lib/ctypes/stubs -o owl_ndarray_maths_stub.o -c owl_ndarray_maths_stub.c)[0m
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
clang: [1;35mwarning: [0m[1moptimization flag '-fno-signaling-nans' is not supported [-Wignored-optimization-argument][0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:1702:
[1msrc/owl/core/owl_ndarray_maths_map.h:204:12: [0m[1;35mwarning: [0m[1mvariable 'start_y' set but not used [-Wunused-but-set-variable][0m
  204 |   NUMBER1 *start_y;
      | [1;32m           ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2362:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2369:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2376:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2383:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2390:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2397:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2404:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2411:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2418:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
In file included from src/owl/core/owl_ndarray_maths_stub.c:2425:
[1msrc/owl/core/owl_ndarray_maths_fold.h:317:7: [0m[1;35mwarning: [0m[1mvariable 'outersize' set but not used [-Wunused-but-set-variable][0m
  317 |   [34mint[0m outersize = [32m1[0m;
      | [1;32m      ^[0m
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.	Program arguments: /nix/store/ywx0xix8cck7g3kvlnbh51lhwxh5xvqm-clang-21.1.7/bin/clang @/nix/var/nix/builds/nix-87906-1473579721/build_3038f1_dune/cc-params.sY9d7j
1.	<eof> parser at end of file
2.	Optimizer
3.	Running pass "function<eager-inv>(float2int,lower-constant-intrinsics,chr,loop(loop-rotate<header-duplication;no-prepare-for-lto>,loop-deletion),loop-distribute,inject-tli-mappings,loop-vectorize<no-interleave-forced-only;no-vectorize-forced-only;>,infer-alignment,loop-load-elim,instcombine<max-iterations=1;no-verify-fixpoint>,simplifycfg<bonus-inst-threshold=1;forward-switch-cond;switch-range-to-icmp;switch-to-lookup;no-keep-loops;hoist-common-insts;no-hoist-loads-stores-with-cond-faulting;sink-common-insts;speculate-blocks;simplify-cond-branch;no-speculate-unpredictables>,slp-vectorizer,vector-combine,instcombine<max-iterations=1;no-verify-fixpoint>,loop-unroll<O3>,transform-warning,sroa<preserve-cfg>,infer-alignment,instcombine<max-iterations=1;no-verify-fixpoint>,loop-mssa(licm<allowspeculation>),alignment-from-assumptions,loop-sink,instsimplify,div-rem-pairs,tailcallelim,simplifycfg<bonus-inst-threshold=1;no-forward-switch-cond;switch-range-to-icmp;no-switch-to-lookup;keep-loops;no-hoist-common-insts;hoist-loads-stores-with-cond-faulting;no-sink-common-insts;speculate-blocks;simplify-cond-branch;speculate-unpredictables>)" on module "owl_ndarray_maths_stub.c"
4.	Running pass "instcombine<max-iterations=1;no-verify-fixpoint>" on function "complex32_modf"
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.dylib            0x0000000115f26918 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 72
1  libLLVM.dylib            0x0000000115f24320 llvm::sys::RunSignalHandlers() + 164
2  libLLVM.dylib            0x0000000115f25e34 llvm::sys::CleanupOnSignal(unsigned long) + 272
3  libLLVM.dylib            0x0000000115e4baa4 CrashRecoverySignalHandler(int) + 168
4  libsystem_platform.dylib 0x00000001808f0764 _sigtramp + 56
5  libLLVM.dylib            0x0000000116152c38 llvm::StructType::checkBody(llvm::ArrayRef<llvm::Type*>) + 1316
6  libLLVM.dylib            0x0000000116152164 llvm::StructType::get(llvm::LLVMContext&, llvm::ArrayRef<llvm::Type*>, bool) + 292
7  libLLVM.dylib            0x00000001160a6274 DecodeFixedType(llvm::ArrayRef<llvm::Intrinsic::IITDescriptor>&, llvm::ArrayRef<llvm::Type*>, llvm::LLVMContext&) + 2064
8  libLLVM.dylib            0x00000001160a58d8 llvm::Intrinsic::getType(llvm::LLVMContext&, unsigned int, llvm::ArrayRef<llvm::Type*>) + 132
9  libLLVM.dylib            0x00000001160acafc llvm::Intrinsic::getOrInsertDeclaration(llvm::Module*, unsigned int, llvm::ArrayRef<llvm::Type*>) + 64
10 libLLVM.dylib            0x00000001160b365c llvm::IRBuilderBase::CreateIntrinsic(llvm::Type*, unsigned int, llvm::ArrayRef<llvm::Value*>, llvm::FMFSource, llvm::Twine const&) + 416
11 libLLVM.dylib            0x0000000117004b74 llvm::InstCombinerImpl::foldShuffledIntrinsicOperands(llvm::IntrinsicInst*) + 968
12 libLLVM.dylib            0x000000011700a41c llvm::InstCombinerImpl::visitCallInst(llvm::CallInst&) + 21704
13 libLLVM.dylib            0x0000000116fbc784 llvm::InstCombinerImpl::run() + 1516
14 libLLVM.dylib            0x0000000116fbf678 combineInstructionsOverFunction(llvm::Function&, llvm::InstructionWorklist&, llvm::AAResults*, llvm::AssumptionCache&, llvm::TargetLibraryInfo&, llvm::TargetTransformInfo&, llvm::DominatorTree&, llvm::OptimizationRemarkEmitter&, llvm::BlockFrequencyInfo*, llvm::BranchProbabilityInfo*, llvm::ProfileSummaryInfo*, llvm::InstCombineOptions const&) + 884
15 libLLVM.dylib            0x0000000116fbefa4 llvm::InstCombinePass::run(llvm::Function&, llvm::AnalysisManager<llvm::Function>&) + 860
16 libLLVM.dylib            0x0000000116130560 llvm::PassManager<llvm::Function, llvm::AnalysisManager<llvm::Function>>::run(llvm::Function&, llvm::AnalysisManager<llvm::Function>&) + 296
17 libLLVM.dylib            0x0000000116135c0c llvm::ModuleToFunctionPassAdaptor::run(llvm::Module&, llvm::AnalysisManager<llvm::Module>&) + 320
18 libLLVM.dylib            0x000000011612effc llvm::PassManager<llvm::Module, llvm::AnalysisManager<llvm::Module>>::run(llvm::Module&, llvm::AnalysisManager<llvm::Module>&) + 296
19 libclang-cpp.dylib       0x000000010a666954 (anonymous namespace)::EmitAssemblyHelper::RunOptimizationPipeline(clang::BackendAction, std::__1::unique_ptr<llvm::raw_pwrite_stream, std::__1::default_delete<llvm::raw_pwrite_stream>>&, std::__1::unique_ptr<llvm::ToolOutputFile, std::__1::default_delete<llvm::ToolOutputFile>>&, clang::BackendConsumer*) + 14320
20 libclang-cpp.dylib       0x000000010a65ee84 clang::emitBackendOutput(clang::CompilerInstance&, clang::CodeGenOptions&, llvm::StringRef, llvm::Module*, clang::BackendAction, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem>, std::__1::unique_ptr<llvm::raw_pwrite_stream, std::__1::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) + 5696
21 libclang-cpp.dylib       0x000000010a93f164 clang::BackendConsumer::HandleTranslationUnit(clang::ASTContext&) + 2680
22 libclang-cpp.dylib       0x000000010912f3c8 clang::ParseAST(clang::Sema&, bool, bool) + 552
23 libclang-cpp.dylib       0x000000010b10ba2c clang::FrontendAction::Execute() + 60
24 libclang-cpp.dylib       0x000000010b0994e0 clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 904
25 libclang-cpp.dylib       0x000000010b196664 clang::ExecuteCompilerInvocation(clang::CompilerInstance*) + 1144
26 clang-21                 0x0000000104947fcc cc1_main(llvm::ArrayRef<char const*>, char const*, void*) + 3712
27 clang-21                 0x000000010494589c ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>&, llvm::ToolContext const&) + 1192
28 libclang-cpp.dylib       0x000000010ad288e8 void llvm::function_ref<void ()>::callback_fn<clang::driver::CC1Command::Execute(llvm::ArrayRef<std::__1::optional<llvm::StringRef>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, bool*) const::$_0>(long) + 32
29 libLLVM.dylib            0x0000000115e4b768 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 148
30 libclang-cpp.dylib       0x000000010ad28190 clang::driver::CC1Command::Execute(llvm::ArrayRef<std::__1::optional<llvm::StringRef>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, bool*) const + 352
31 libclang-cpp.dylib       0x000000010acea258 clang::driver::Compilation::ExecuteCommand(clang::driver::Command const&, clang::driver::Command const*&, bool) const + 492
32 libclang-cpp.dylib       0x000000010acea450 clang::driver::Compilation::ExecuteJobs(clang::driver::JobList const&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*>>&, bool) const + 132
33 libclang-cpp.dylib       0x000000010ad08a40 clang::driver::Driver::ExecuteCompilation(clang::driver::Compilation&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*>>&) + 396
34 clang-21                 0x0000000104944a18 clang_main(int, char**, llvm::ToolContext const&) + 5188
35 clang-21                 0x00000001049521b0 main + 88
36 dyld                     0x000000018051dd54 start + 7184
clang: [1;31merror: [0m[1mclang frontend command failed with exit code 139 (use -v to see invocation)[0m
clang version 21.1.7
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/ywx0xix8cck7g3kvlnbh51lhwxh5xvqm-clang-21.1.7/bin
clang: [1;35mwarning: [0m[1moptimization flag '-fno-signaling-nans' is not supported [-Wignored-optimization-argument][0m
clang: [1;36mnote: [0mdiagnostic msg: 
********************

PLEASE ATTACH THE FOLLOWING FILES TO THE BUG REPORT:
Preprocessed source(s) and associated run script(s) are located at:
clang: [1;36mnote: [0mdiagnostic msg: /nix/var/nix/builds/nix-87906-1473579721/build_3038f1_dune/owl_ndarray_maths_stub-fb94cc.c
clang: [1;36mnote: [0mdiagnostic msg: /nix/var/nix/builds/nix-87906-1473579721/build_3038f1_dune/owl_ndarray_maths_stub-fb94cc.sh
clang: [1;36mnote: [0mdiagnostic msg: Crash backtrace is located in
clang: [1;36mnote: [0mdiagnostic msg: /homeless-shelter/Library/Logs/DiagnosticReports/clang-21_<YYYY-MM-DD-HHMMSS>_<hostname>.crash
clang: [1;36mnote: [0mdiagnostic msg: (choose the .crash file that corresponds to your crash)
clang: [1;36mnote: [0mdiagnostic msg: 

********************
Done: 81% (1328/1637, 309 left) (jobs: 12)
                                          
Done: 81% (1330/1637, 307 left, 1 failed) (jobs: 12)
                                                    
Done: 81% (1336/1637, 301 left, 1 failed) (jobs: 12)

...

</pre>
