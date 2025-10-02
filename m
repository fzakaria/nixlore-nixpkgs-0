From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen_5: init at 5.0.1
Date: Thu, 02 Oct 2025 15:40:34 +0000
Message-ID: <446866.c3361918304@nixpkgs.nixlore.dev>
In-Reply-To: <446866@nixpkgs.nixlore.dev>
References: <446866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446866#issuecomment-3361918304
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is looking better, but I guess I should give up on documentation for now: https://gitlab.com/libeigen/eigen/-/issues/2976

Also, on darwin with llvm 19:
```
fatal error: error in backend: Cannot select: 0x1075d1030: i32 = any_extend 0x11fac06d0
  0x11fac06d0: v2i32 = and 0x11fac5f20, 0x11fac5430
    0x11fac5f20: v2i32 = insert_vector_elt 0x11faf5470, 0x11faa47b0, Constant:i64<1>
      0x11faf5470: v2i32 = scalar_to_vector 0x11faf8ef0
        0x11faf8ef0: i32,ch = load<(load (s8) from %stack.25, align 2), anyext from i8> 0x11fad5660, FrameIndex:i64<25>, undef:i64
          0x11fad4000: i64 = FrameIndex<25>
          0x11faf5e10: i64 = undef
      0x11faa47b0: i32,ch = load<(load (s8) from %stack.25 + 1, basealign 2), anyext from i8> 0x11fad5660, 0x1075e51c0, undef:i64
        0x1075e51c0: i64 = or disjoint FrameIndex:i64<25>, Constant:i64<1>
          0x11fad4000: i64 = FrameIndex<25>
          0x10743a880: i64 = Constant<1>
        0x11faf5e10: i64 = undef
      0x10743a880: i64 = Constant<1>
    0x11fac5430: v2i32 = AArch64ISD::DUPLANE32 0x107558080, Constant:i64<0>
      0x107558080: v4i32 = insert_subvector undef:v4i32, 0x11fafb040, Constant:i64<0>
        0x1075f3460: v4i32 = undef
        0x11fafb040: v2i32 = xor 0x11fac1000, 0x1071c3a10
          0x11fac1000: v2i32 = AArch64ISD::CMEQ 0x11fac5c10, 0x107548980
            0x11fac5c10: v2i32 = scalar_to_vector 0x1075e3bd0
              0x1075e3bd0: i32 = and 0x1075d6110, Constant:i32<1>
                0x1075d6110: i32,ch,glue = CopyFromReg 0x107279a90, Register:i32 $w0, 0x107279a90:1
                  0x11fafa120: i32 = Register $w0
                  0x107279a90: ch,glue = callseq_end 0x1075e9e00, TargetConstant:i64<0>, TargetConstant:i64<0>, 0x1075e9e00:1



                0x1075e7a80: i32 = Constant<1>
            0x107548980: v2i32 = scalar_to_vector Constant:i32<0>
              0x1075f35b0: i32 = Constant<0>
          0x1071c3a10: v2i32 = BUILD_VECTOR Constant:i32<-1>, Constant:i32<-1>
            0x11faf4780: i32 = Constant<-1>
            0x11faf4780: i32 = Constant<-1>
        0x11fb01350: i64 = Constant<0>
      0x11fb01350: i64 = Constant<0>
In function: _Z27packetmath_boolean_mask_opsIN5Eigen4halfE19__simd128_float16_tEvv
PLEASE submit a bug report to https://github.com/llvm/llvm-project/issues/ and include the crash backtrace, preprocessed source, and associated run script.
Stack dump:
0.       Program arguments: /nix/store/50cb6vjpl9drrqmi72s6w5rbhfr6phkl-clang-19.1.7/bin/clang++ @/private/tmp/nix-build-eigen-5.0.0.drv-0/cc-params.jlqNU7
1.       <eof> parser at end of file
2.       Code generation
3.       Running pass 'Function Pass Manager' on module '/tmp/nix-build-eigen-5.0.0.drv-0/source/test/packetmath.cpp'.
4.       Running pass 'AArch64 Instruction Selection' on function '@_Z27packetmath_boolean_mask_opsIN5Eigen4halfE19__simd128_float16_tEvv'
Stack dump without symbol names (ensure you have llvm-symbolizer in your PATH or set the environment var `LLVM_SYMBOLIZER_PATH` to point to it):
0  libLLVM.dylib      0x0000000116418bc8 llvm::sys::PrintStackTrace(llvm::raw_ostream&, int) + 72
1  libLLVM.dylib      0x0000000116416b1c llvm::sys::RunSignalHandlers() + 108
2  libLLVM.dylib      0x00000001164180c8 llvm::sys::CleanupOnSignal(unsigned long) + 276
3  libLLVM.dylib      0x000000011634e500 (anonymous namespace)::CrashRecoveryContextImpl::HandleCrash(int, unsigned long) + 80
4  libLLVM.dylib      0x000000011634e4ac llvm::CrashRecoveryContext::HandleExit(int) + 20
5  libLLVM.dylib      0x00000001164134cc llvm::sys::Process::Exit(int, bool) + 48
6  clang++            0x00000001045b40f0 llvm::AliasSetTracker::~AliasSetTracker() + 0
7  libLLVM.dylib      0x000000011635ecbc llvm::report_fatal_error(llvm::Twine const&, bool) + 296
8  libLLVM.dylib      0x0000000116dd4e60 llvm::SelectionDAGISel::isOrEquivalentToAdd(llvm::SDNode const*) const + 0
9  libLLVM.dylib      0x0000000116dd4394 llvm::SelectionDAGISel::SelectCodeCommon(llvm::SDNode*, unsigned char const*, unsigned int) + 13960
10 libLLVM.dylib      0x0000000118550674 (anonymous namespace)::AArch64DAGToDAGISel::Select(llvm::SDNode*) + 9176
11 libLLVM.dylib      0x0000000116dcc6d4 llvm::SelectionDAGISel::DoInstructionSelection() + 344
12 libLLVM.dylib      0x0000000116dcbeb8 llvm::SelectionDAGISel::CodeGenAndEmitDAG() + 868
13 libLLVM.dylib      0x0000000116dcab3c llvm::SelectionDAGISel::SelectAllBasicBlocks(llvm::Function const&) + 2072
14 libLLVM.dylib      0x0000000116dc9894 llvm::SelectionDAGISel::runOnMachineFunction(llvm::MachineFunction&) + 352
15 libLLVM.dylib      0x0000000116dc84d8 llvm::SelectionDAGISelLegacy::runOnMachineFunction(llvm::MachineFunction&) + 200
16 libLLVM.dylib      0x00000001168b837c llvm::MachineFunctionPass::runOnFunction(llvm::Function&) + 572
17 libLLVM.dylib      0x00000001165c69e4 llvm::FPPassManager::runOnFunction(llvm::Function&) + 488
18 libLLVM.dylib      0x00000001165cd8f0 llvm::FPPassManager::runOnModule(llvm::Module&) + 60
19 libLLVM.dylib      0x00000001165c74a4 llvm::legacy::PassManagerImpl::run(llvm::Module&) + 2140
20 libclang-cpp.dylib 0x000000010af13f94 clang::EmitBackendOutput(clang::DiagnosticsEngine&, clang::HeaderSearchOptions const&, clang::CodeGenOptions const&, clang::TargetOptions const&, clang::LangOptions const&, llvm::StringRef, llvm::Module*, clang::BackendAction, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem>, std::__1::unique_ptr<llvm::raw_pwrite_stream, std::__1::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) + 7008
21 libclang-cpp.dylib 0x000000010b28d548 clang::BackendConsumer::HandleTranslationUnit(clang::ASTContext&) + 1852
22 libclang-cpp.dylib 0x0000000109896a1c clang::ParseAST(clang::Sema&, bool, bool) + 600
23 libclang-cpp.dylib 0x000000010bdf8dfc clang::FrontendAction::Execute() + 120
24 libclang-cpp.dylib 0x000000010bd81454 clang::CompilerInstance::ExecuteAction(clang::FrontendAction&) + 940
25 libclang-cpp.dylib 0x000000010be7a1b4 clang::ExecuteCompilerInvocation(clang::CompilerInstance*) + 512
26 clang++            0x00000001045b3d8c cc1_main(llvm::ArrayRef<char const*>, char const*, void*) + 4912
27 clang++            0x00000001045b13e0 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>&, llvm::ToolContext const&) + 1192
28 libclang-cpp.dylib 0x000000010b9fdc4c void llvm::function_ref<void ()>::callback_fn<clang::driver::CC1Command::Execute(llvm::ArrayRef<std::__1::optional<llvm::StringRef>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, bool*) const::$_0>(long) + 32
29 libLLVM.dylib      0x000000011634e470 llvm::CrashRecoveryContext::RunSafely(llvm::function_ref<void ()>) + 148
30 libclang-cpp.dylib 0x000000010b9fd398 clang::driver::CC1Command::Execute(llvm::ArrayRef<std::__1::optional<llvm::StringRef>>, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>*, bool*) const + 352
31 libclang-cpp.dylib 0x000000010b9c5790 clang::driver::Compilation::ExecuteCommand(clang::driver::Command const&, clang::driver::Command const*&, bool) const + 860
32 libclang-cpp.dylib 0x000000010b9c5a10 clang::driver::Compilation::ExecuteJobs(clang::driver::JobList const&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*>>&, bool) const + 132
33 libclang-cpp.dylib 0x000000010b9dfd80 clang::driver::Driver::ExecuteCompilation(clang::driver::Compilation&, llvm::SmallVectorImpl<std::__1::pair<int, clang::driver::Command const*>>&) + 348
34 clang++            0x00000001045b06f8 clang_main(int, char**, llvm::ToolContext const&) + 5484
35 clang++            0x00000001045bd250 main + 88
36 dyld               0x000000019aa1b154 start + 2476
clang++: error: clang frontend command failed with exit code 70 (use -v to see invocation)
clang version 19.1.7
Target: arm64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/50cb6vjpl9drrqmi72s6w5rbhfr6phkl-clang-19.1.7/bin
```
Not sure if worth reporting, because on staging / llvm 21 this is fine.

Also trivial workaround:
```nix
postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
  substituteInPlace test/CMakeLists.txt --replace-fail \
    'ei_add_test(packetmath "-DEIGEN_FAST_MATH=1")' \
    ""
'';
```
