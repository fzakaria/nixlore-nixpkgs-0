From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: unstable-2025-11-14 -> 7.0.0
Date: Mon, 03 Aug 2026 18:31:46 +0000
Message-ID: <546860.c5170263557@nixpkgs.nixlore.dev>
In-Reply-To: <546860@nixpkgs.nixlore.dev>
References: <546860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546860#issuecomment-5170263557
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
intel-llvm> /build/source/compiler-rt/lib/sanitizer_common/sanitizer_platform_limits_posix.cpp:160:10: fatal error: linux/scc.h: No such file or directory
intel-llvm>   160 | #include <linux/scc.h>
intel-llvm>       |          ^~~~~~~~~~~~~
intel-llvm> compilation terminated.
intel-llvm> [5345/7499] Building CXX object projects/compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_procmaps_solaris.cpp.o
intel-llvm> [5346/7499] Building CXX object projects/compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_procmaps_linux.cpp.o
intel-llvm> [5347/7499] Building CXX object projects/compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_libc.cpp.o
intel-llvm> [5348/7499] Building CXX object projects/compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_procmaps_common.cpp.o
intel-llvm> [5349/7499] Building CXX object projects/compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_posix.cpp.o
intel-llvm> [5350/7499] Building CXX object projects/compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_linux.cpp.o
intel-llvm> [5351/7499] Building CXX object projects/compiler-rt/lib/sanitizer_common/CMakeFiles/RTSanitizerCommon.x86_64.dir/sanitizer_printf.cpp.o
intel-llvm> [5352/7499] Building CXX object lib/ExecutionEngine/Orc/CMakeFiles/LLVMOrcJIT.dir/UnwindInfoRegistrationPlugin.cpp.o
intel-llvm> [5353/7499] Building CXX object lib/ExecutionEngine/Orc/CMakeFiles/LLVMOrcJIT.dir/SpeculateAnalyses.cpp.o
intel-llvm> [5354/7499] Building CXX object lib/ExecutionEngine/Orc/CMakeFiles/LLVMOrcJIT.dir/JITLinkRedirectableSymbolManager.cpp.o
intel-llvm> [5355/7499] Building CXX object lib/ExecutionEngine/Orc/CMakeFiles/LLVMOrcJIT.dir/ReOptimizeLayer.cpp.o
intel-llvm> In file included from /nix/store/qrn789mrv652j7f5bcjp367npzpcyvdi-gcc-15.3.0/include/c++/15.3.0/bits/shared_ptr_atomic.h:33,
intel-llvm>                  from /nix/store/qrn789mrv652j7f5bcjp367npzpcyvdi-gcc-15.3.0/include/c++/15.3.0/memory:83,
intel-llvm>                  from /build/source/llvm/include/llvm/ADT/STLExtras.h:37,
intel-llvm>                  from /build/source/llvm/include/llvm/ADT/DenseMap.h:20,
intel-llvm>                  from /build/source/llvm/include/llvm/ADT/DenseSet.h:18,
intel-llvm>                  from /build/source/llvm/include/llvm/ExecutionEngine/Orc/Core.h:17,
intel-llvm>                  from /build/source/llvm/include/llvm/ExecutionEngine/Orc/ReOptimizeLayer.h:15,
intel-llvm>                  from /build/source/llvm/lib/ExecutionEngine/Orc/ReOptimizeLayer.cpp:1:
intel-llvm> In member function 'std::__atomic_base<_IntTp>::__int_type std::__atomic_base<_IntTp>::load(std::memory_order) const [with _ITp = long unsigned int]',
intel-llvm>     inlined from 'llvm::orc::JITDylib& llvm::orc::ResourceTracker::getJITDylib() const' at /build/source/llvm/include/llvm/ExecutionEngine/Orc/Core.h:98:56,
intel-llvm>     inlined from 'void llvm::orc::ReOptimizeLayer::rt_reoptimize(SendErrorFn, ReOptMaterializationUnitID, uint32_t)' at /build/source/llvm/lib/ExecutionEngine/Orc/ReOptimizeLayer.cpp:261:32:
intel-llvm> /nix/store/qrn789mrv652j7f5bcjp367npzpcyvdi-gcc-15.3.0/include/c++/15.3.0/bits/atomic_base.h:501:31: warning: 'long unsigned int __atomic_load_8(const volatile void*, int)' writing 8 bytes into a region of size 0 overflows the destination [-Wstringop-overflow=]
intel-llvm>   501 |         return __atomic_load_n(&_M_i, int(__m));
intel-llvm>       |                ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~
intel-llvm> In member function 'void llvm::orc::ReOptimizeLayer::rt_reoptimize(SendErrorFn, ReOptMaterializationUnitID, uint32_t)':
intel-llvm> cc1plus: note: destination object is likely at address zero
intel-llvm> ninja: build stopped: subcommand failed.
```
i've gotten this failure twice, does it work on your end?
