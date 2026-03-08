From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsRocm.whisper-cpp
Date: Sun, 08 Mar 2026 02:18:31 +0000
Message-ID: <497745.c4017989131@nixpkgs.nixlore.dev>
In-Reply-To: <497745@nixpkgs.nixlore.dev>
References: <497745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497745#issuecomment-4017989131
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a single very long running clang process when the build hangs at nearly an hour of CPU time. Likely a ROCm clang bug.
```
/nix/store/bps3vf81snq6v2bd9yvzh4vmb1rbrxza-rocm-toolchain/bin/clang -cc1 -triple x86_64-unknown-linux-gnu -aux-triple amdgcn-amd-amdhsa -O3 -emit-obj -disable-free -clear-ast-before-backend -disable-llvm-verifier -discard-value-names -main-file-name mmq.cpp -mrelocation-model pic -pic-level 2 -fhalf-no-semantic-interposition -mframe-pointer=none -fmath-errno -fno-rounding-math -mconstructor-aliases -funwind-tables=2 -target-cpu x86-64 -target-feature +sse4.2 -target-feature +f16c -target-feature +fma -target-feature +bmi2 -target-feature +avx -target-feature +avx2 -target-feature +avx512f -target-feature +avx512cd -target-feature +avx512vl -target-feature +avx512dq -target-feature +avx512bw -target-feature +avx512vbmi -target-feature +avx512vnni -target-feature +avx512bf16 -target-feature +amx-tile -target-feature +amx-int8 -tune-cpu generic -debugger-tuning=gdb -fdebug-compilation-dir=/build/source/build -fcoverage-compilation-dir=/build/source/build -resource-dir /nix/store/bps3vf81snq6v2bd9yvzh4vmb1rbrxza-rocm-toolchain/lib/clang/22 -dependency-file ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/mmq.cpp.o.d -MT ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/mmq.cpp.o -sys-header-deps -internal-isystem /nix/store/bps3vf81snq6v2bd9yvzh4vmb1rbrxza-rocm-toolchain/lib/clang/22/include/cuda_wrappers -idirafter /nix/store/bln0qa31kknsddv7fsjnx2nd5xs2w3yp-clr-7.2.0/include -include __clang_hip_runtime_wrapper.h -I /nix/store/bps3vf81snq6v2bd9yvzh4vmb1rbrxza-rocm-toolchain/bin/../include -D GGML_AMX_INT8 -D GGML_AMX_TILE -D GGML_AVX -D GGML_AVX2 -D GGML_AVX512 -D GGML_AVX512_BF16 -D GGML_AVX512_VBMI -D GGML_AVX512_VNNI -D GGML_BACKEND_BUILD -D GGML_BACKEND_DL -D GGML_BACKEND_SHARED -D GGML_BMI2 -D GGML_F16C -D GGML_FMA -D GGML_SCHED_MAX_COPIES=4 -D GGML_SHARED -D GGML_SSE42 -D GGML_USE_CPU_REPACK -D GGML_USE_OPENMP -D _GNU_SOURCE -D _XOPEN_SOURCE=600 -D ggml_cpu_sapphirerapids_EXPORTS -I /build/source/ggml/src/.. -I /build/source/ggml/src/. -I /build/source/ggml/src/ggml-cpu -I /build/source/ggml/src/../include -D NDEBUG -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/include/c++ -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/include/c++/x86_64-unknown-linux-gnu -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/include/c++/backward -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/include/c++ -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/include/c++/x86_64-unknown-linux-gnu -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/include/c++/backward -internal-isystem /nix/store/bps3vf81snq6v2bd9yvzh4vmb1rbrxza-rocm-toolchain/lib/clang/22/include -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/../../../../x86_64-unknown-linux-gnu/include -internal-isystem /nix/store/bps3vf81snq6v2bd9yvzh4vmb1rbrxza-rocm-toolchain/lib/clang/22/include -internal-isystem /nix/store/7sw72wv1qa215pjaa07h0nzf5xgnkhmm-gcc-prefix/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/../../../../x86_64-unknown-linux-gnu/include -source-date-epoch 315532800 -Wmissing-declarations -Wmissing-noreturn -Wall -Wextra -Wpedantic -Wcast-qual -Wno-unused-function -Wunreachable-code-break -Wunreachable-code-return -Wmissing-prototypes -Wextra-semi -std=gnu++17 -fdeprecated-macro -ferror-limit 19 -fopenmp -fno-openmp-target-fast -fno-openmp-target-ignore-env-vars -fopenmp-target-big-jump-loop -fopenmp-target-no-loop -fopenmp-target-xteam-reduction -fno-openmp-target-fast-reduction -fno-openmp-target-multi-device -fno-openmp-target-xteam-scan -fno-openmp-target-xteam-no-loop-scan -fopenmp-target-new-runtime -fno-openmp-assume-no-thread-state -fno-openmp-assume-no-nested-parallelism -fopenmp-allow-kernel-io -fhip-new-launch-api -fgnuc-version=4.2.1 -fskip-odr-check-in-gmf -fcxx-exceptions -fexceptions -vectorize-loops -vectorize-slp -fcuda-include-gpubinary /build/mmq-a9c848.hipfb -cuid=62882fe0f3ebd694 -fcuda-allow-variadic-functions -faddrsig -D__GCC_HAVE_DWARF2_CFI_ASM=1 -o ggml/src/CMakeFiles/ggml-cpu-sapphirerapids.dir/ggml-cpu/amx/mmq.cpp.o -x hip /build/source/ggml/src/ggml-cpu/amx/mmq.cpp
```
```
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libthread_db.so.1".
0x00007ffff1843301 in llvm::SelectionDAG::Legalize() () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0

Thread 1 (Thread 0x7ffff7f4cc40 (LWP 116020) "clang"):
#0  0x00007ffff1843301 in llvm::SelectionDAG::Legalize() () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#1  0x00007ffff19ce86b in llvm::SelectionDAGISel::CodeGenAndEmitDAG() () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#2  0x00007ffff19cdeef in llvm::SelectionDAGISel::SelectAllBasicBlocks(llvm::Function const&) () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#3  0x00007ffff19cc0bd in llvm::SelectionDAGISel::runOnMachineFunction(llvm::MachineFunction&) () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#4  0x00007ffff19ca750 in llvm::SelectionDAGISelLegacy::runOnMachineFunction(llvm::MachineFunction&) () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#5  0x00007ffff14139d0 in llvm::MachineFunctionPass::runOnFunction(llvm::Function&) () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#6  0x00007ffff10daf69 in llvm::FPPassManager::runOnFunction(llvm::Function&) () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#7  0x00007ffff10e155d in llvm::FPPassManager::runOnModule(llvm::Module&) () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#8  0x00007ffff10dbc00 in llvm::legacy::PassManagerImpl::run(llvm::Module&) () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#9  0x00007ffff6a88ce2 in clang::emitBackendOutput(clang::CompilerInstance&, clang::CodeGenOptions&, llvm::StringRef, llvm::Module*,
clang::BackendAction, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm::raw_pwrite_stream,
std::default_delete<llvm::raw_pwrite_stream> >, clang::BackendConsumer*) () from
target:/nix/store/lmcp7iiqf95wsvp0jnvgf8dlwbxybmqr-clang-22.0.0-rocm-lib/lib/libclang-cpp.so.22.0
#10 0x00007ffff6db1401 in clang::BackendConsumer::HandleTranslationUnit(clang::ASTContext&) () from
target:/nix/store/lmcp7iiqf95wsvp0jnvgf8dlwbxybmqr-clang-22.0.0-rocm-lib/lib/libclang-cpp.so.22.0
#11 0x00007ffff58cd6d9 in clang::ParseAST(clang::Sema&, bool, bool) () from
target:/nix/store/lmcp7iiqf95wsvp0jnvgf8dlwbxybmqr-clang-22.0.0-rocm-lib/lib/libclang-cpp.so.22.0
#12 0x00007ffff75c0c11 in clang::FrontendAction::Execute() () from
target:/nix/store/lmcp7iiqf95wsvp0jnvgf8dlwbxybmqr-clang-22.0.0-rocm-lib/lib/libclang-cpp.so.22.0
#13 0x00007ffff75372b4 in clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) () from
target:/nix/store/lmcp7iiqf95wsvp0jnvgf8dlwbxybmqr-clang-22.0.0-rocm-lib/lib/libclang-cpp.so.22.0
#14 0x00007ffff7649452 in clang::ExecuteCompilerInvocation(clang::CompilerInstance*) () from
target:/nix/store/lmcp7iiqf95wsvp0jnvgf8dlwbxybmqr-clang-22.0.0-rocm-lib/lib/libclang-cpp.so.22.0
#15 0x0000555555566610 in cc1_main(llvm::ArrayRef<char const*>, char const*, void*) ()
#16 0x0000555555562642 in ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>&, llvm::ToolContext const&,
llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem>) ()
#17 0x000055555556197a in clang_main(int, char**, llvm::ToolContext const&) ()
#18 0x0000555555571594 in main ()
[Inferior 1 (process 116020) detached]
```
```
Breakpoint 1, 0x00007ffff197c974 in llvm::SelectionDAG::getVectorShuffle(llvm::EVT, llvm::SDLoc const&, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#0  0x00007ffff197c974 in llvm::SelectionDAG::getVectorShuffle(llvm::EVT, llvm::SDLoc const&, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#1  0x00007ffff3b36689 in lowerShuffleAsLanePermuteAndPermute(llvm::SDLoc const&, llvm::MVT, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>, llvm::SelectionDAG&, llvm::X86Subtarget const&)::$_0::operator()(int) const () from
target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#2  0x00007ffff3b329bd in lowerShuffleAsLanePermuteAndPermute(llvm::SDLoc const&, llvm::MVT, llvm::SDValue, llvm::SDValue, llvm::ArrayRef<int>, llvm::SelectionDAG&, llvm::X86Subtarget const&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#3  0x00007ffff3b3b014 in lowerV64I8Shuffle(llvm::SDLoc const&, llvm::ArrayRef<int>, llvm::APInt const&, llvm::SDValue, llvm::SDValue, llvm::X86Subtarget const&, llvm::SelectionDAG&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#4  0x00007ffff3b0aa01 in lower512BitShuffle(llvm::SDLoc const&, llvm::ArrayRef<int>, llvm::MVT, llvm::SDValue, llvm::SDValue, llvm::APInt const&, llvm::X86Subtarget const&, llvm::SelectionDAG&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#5  0x00007ffff3a724a3 in lowerVECTOR_SHUFFLE(llvm::SDValue, llvm::X86Subtarget const&, llvm::SelectionDAG&) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#6  0x00007ffff1843d3a in (anonymous namespace)::SelectionDAGLegalize::LegalizeOp(llvm::SDNode*) () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#7  0x00007ffff1843393 in llvm::SelectionDAG::Legalize() () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
#8  0x00007ffff19ce86b in llvm::SelectionDAGISel::CodeGenAndEmitDAG() () from target:/nix/store/ix8xdgl8c048jfmhpkava354fx3zd5y8-llvm-22.0.0-rocm-lib/lib/libLLVM.so.22.0
```
Neverending loop in Legalize between vector_shuffle and bitcast.
