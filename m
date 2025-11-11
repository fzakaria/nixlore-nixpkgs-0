From: "worldofgeese" <worldofgeese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvm
Date: Tue, 11 Nov 2025 17:54:15 +0000
Message-ID: <460725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460725
X-GitHub-Login: worldofgeese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I usually don't open bug reports for build failures on unstable because they tend to resolve themselves after a short period, but this one has been haunting me for a month or more.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/skljdrkpym5wpzi4p5m7k6h1wfy1gzgx-llvm-src-21.1.2
source root is llvm-src-21.1.2/llvm
unpackPhase completed in 5 minutes 4 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/cvqzr3i3m5b3xgni0bv8iby7b6m5lm0n-gnu-install-dirs.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 1201 (offset 48 lines).
patching file cmake/modules/AddLLVM.cmake
Hunk #2 succeeded at 2263 (offset 5 lines).
Hunk #3 succeeded at 2539 (offset 5 lines).
patching file cmake/modules/AddOCaml.cmake
patching file cmake/modules/CMakeLists.txt
patching file tools/llvm-config/BuildVariables.inc.in
patching file tools/llvm-config/llvm-config.cpp
applying patch /nix/store/jh2pda7psaasq85b2rrigmkjdbl8d0a1-llvm-lit-cfg-add-libs-to-dylib-path.patch
patching file test/Unit/lit.cfg.py
Hunk #2 succeeded at 64 with fuzz 1 (offset 8 lines).
patching file test/lit.cfg.py
Hunk #1 succeeded at 41 with fuzz 2 (offset -1 lines).
Hunk #2 succeeded at 488 (offset 150 lines).
applying patch /nix/store/jqg6d73zcfi5qz70qvnr4raxr336mb1c-lit-shell-script-runner-set-dyld-library-path.patch
patching file utils/lit/lit/TestRunner.py
Hunk #1 succeeded at 1221 (offset 38 lines).
applying patch /nix/store/n2iajpbj02yn11j24jhbyzrb045i0wba-gnu-install-dirs-polly.patch
patching file tools/polly/cmake/polly_macros.cmake
Hunk #1 succeeded at 46 (offset 1 line).
applying patch /nix/store/gr73nf6sca9nyzl88x58y3qxrav04yhd-polly-lit-cfg-add-libs-to-dylib-path.patch
patching file tools/polly/test/lit.cfg
Hunk #1 succeeded at 46 (offset 10 lines).
patching script interpreter paths in test/BugPoint/compile-custom.ll.py
test/BugPoint/compile-custom.ll.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/sxghb9jr66b2319nn7b2prr4psxq36x1-python3-3.13.8-env/bin/python"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./cmake/config.guess
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./cmake/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0frsg83jpxvnsii1mlbiwa63h02k81pm-llvm-21.1.2/share/doc/LLVM -DCMAKE_INSTALL_INFODIR=/nix/store/0frsg83jpxvnsii1mlbiwa63h02k81pm-llvm-21.1.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0frsg83jpxvnsii1mlbiwa63h02k81pm-llvm-21.1.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/qkhpp9xsb7c0ryymgkzingqw7ajv3grn-llvm-21.1.2-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0frsg83jpxvnsii1mlbiwa63h02k81pm-llvm-21.1.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0frsg83jpxvnsii1mlbiwa63h02k81pm-llvm-21.1.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/nh14pax6dv8i8w0clbnsbh5iv7hy4xig-bootstrap-stage3-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/nh14pax6dv8i8w0clbnsbh5iv7hy4xig-bootstrap-stage3-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/nh14pax6dv8i8w0clbnsbh5iv7hy4xig-bootstrap-stage3-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/0frsg83jpxvnsii1mlbiwa63h02k81pm-llvm-21.1.2 -DLLVM_INSTALL_PACKAGE_DIR:STRING=/nix/store/qkhpp9xsb7c0ryymgkzingqw7ajv3grn-llvm-21.1.2-dev/lib/cmake/llvm -DLLVM_ENABLE_RTTI:BOOL=TRUE -DLLVM_LINK_LLVM_DYLIB:BOOL=TRUE -DLLVM_TABLEGEN:STRING=/nix/store/gwwhba95kfqi56sflrqyngwabwcbq69z-llvm-tblgen-21.1.2/bin/llvm-tblgen -DLLVM_INSTALL_UTILS:BOOL=TRUE -DLLVM_BUILD_TESTS:BOOL=TRUE -DLLVM_ENABLE_FFI:BOOL=TRUE -DLLVM_HOST_TRIPLE:STRING=aarch64-apple-darwin -DLLVM_DEFAULT_TARGET_TRIPLE:STRING=aarch64-apple-darwin -DLLVM_ENABLE_DUMP:BOOL=TRUE -DLLVM_ENABLE_TERMINFO:BOOL=TRUE -DLLVM_INCLUDE_TESTS:BOOL=TRUE -DLLVM_BINUTILS_INCDIR:STRING=/nix/store/3866gln752w34l071j5ywhha8d0gy1vh-libbfd-plugin-api-header/include -DLLVM_ENABLE_LIBCXX:BOOL=TRUE -DCAN_TARGET_i386:BOOL=FALSE -DLLVM_LIT_ARGS=--verbose\ -j10
-- The C compiler identification is Clang 21.1.2
-- The CXX compiler identification is Clang 21.1.2
-- The ASM compiler identification is Clang with GNU-like command-line
-- Found assembler: /nix/store/nh14pax6dv8i8w0clbnsbh5iv7hy4xig-bootstrap-stage3-clang-wrapper-21.1.2/bin/clang
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/nh14pax6dv8i8w0clbnsbh5iv7hy4xig-bootstrap-stage3-clang-wrapper-21.1.2/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/nh14pax6dv8i8w0clbnsbh5iv7hy4xig-bootstrap-stage3-clang-wrapper-21.1.2/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
warning: unhandled Platform key FamilyDisplayName
-- Found libtool - /nix/store/ixdhs51g13bnl3mjzh3mzripaigdn83h-apple-sdk-11.3/Toolchains/XcodeDefault.xctoolchain/usr/bin/libtool
-- Found Python3: /nix/store/sxghb9jr66b2319nn7b2prr4psxq36x1-python3-3.13.8-env/bin/python3.13 (found suitable version "3.13.8", minimum required is "3.8") found components: Interpreter
-- Performing Test CXX_COMPILER_SUPPORTS_STDLIB
-- Performing Test CXX_COMPILER_SUPPORTS_STDLIB - Success
-- Performing Test CXX_LINKER_SUPPORTS_STDLIB
-- Performing Test CXX_LINKER_SUPPORTS_STDLIB - Success
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - not found
-- Looking for valgrind/valgrind.h
-- Looking for valgrind/valgrind.h - not found
-- Looking for FE_ALL_EXCEPT
-- Looking for FE_ALL_EXCEPT - found
-- Looking for FE_INEXACT
-- Looking for FE_INEXACT - found
-- Performing Test HAVE_BUILTIN_THREAD_POINTER
-- Performing Test HAVE_BUILTIN_THREAD_POINTER - Success
-- Looking for CrashReporterClient.h
-- Looking for CrashReporterClient.h - not found
-- Performing Test HAVE_CRASHREPORTER_INFO
-- Performing Test HAVE_CRASHREPORTER_INFO - Success
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Looking for pthread_rwlock_init in pthread
-- Looking for pthread_rwlock_init in pthread - found
-- Looking for pthread_mutex_lock in pthread
-- Looking for pthread_mutex_lock in pthread - found
-- Looking for dlopen in dl
-- Looking for dlopen in dl - found
-- Looking for shm_open in rt
-- Looking for shm_open in rt - not found
-- Looking for pfm_initialize in pfm
-- Looking for pfm_initialize in pfm - not found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found ZLIB: /nix/store/vmi7nf175y5gbii3j4ig95hsd6066644-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Looking for compress2
-- Looking for compress2 - found
-- Found LibXml2: /nix/store/5hydg2pdv17hz1vir5l55kz1a4cv7pjv-libxml2-2.15.0/lib/libxml2.dylib (found version "2.15.0")
-- Looking for xmlReadMemory
-- Looking for xmlReadMemory - found
-- Looking for histedit.h
-- Looking for histedit.h - found
-- Could NOT find LibEdit (missing: LibEdit_LIBRARIES) (found version "2.11")
-- Looking for arc4random
-- Looking for arc4random - found
-- Looking for backtrace
-- Looking for backtrace - found
-- backtrace facility detected in default set of libraries
-- Found Backtrace: /nix/store/ixdhs51g13bnl3mjzh3mzripaigdn83h-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include
-- Performing Test C_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW
-- Performing Test C_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW - Success
-- Looking for __register_frame
-- Looking for __register_frame - found
-- Looking for __deregister_frame
-- Looking for __deregister_frame - found
-- Looking for __unw_add_dynamic_fde
-- Looking for __unw_add_dynamic_fde - found
-- Looking for _Unwind_Backtrace
-- Looking for _Unwind_Backtrace - found
-- Looking for getpagesize
-- Looking for getpagesize - found
-- Looking for sysconf
-- Looking for sysconf - found
-- Looking for getrusage
-- Looking for getrusage - found
-- Looking for isatty
-- Looking for isatty - found
-- Looking for futimens
-- Looking for futimens - found
-- Looking for futimes
-- Looking for futimes - found
-- Looking for getauxval
-- Looking for getauxval - not found
-- Looking for mallctl
-- Looking for mallctl - not found
-- Looking for mallinfo
-- Looking for mallinfo - not found
-- Looking for mallinfo2
-- Looking for mallinfo2 - not found
-- Looking for malloc_zone_statistics
-- Looking for malloc_zone_statistics - found
-- Looking for posix_spawn
-- Looking for posix_spawn - found
-- Looking for pread
-- Looking for pread - found
-- Looking for sbrk
-- Looking for sbrk - found
-- Looking for strerror_r
-- Looking for strerror_r - found
-- Looking for strerror_s
-- Looking for strerror_s - not found
-- Looking for setenv
-- Looking for setenv - found
-- Performing Test HAVE_STRUCT_STAT_ST_MTIMESPEC_TV_NSEC
-- Performing Test HAVE_STRUCT_STAT_ST_MTIMESPEC_TV_NSEC - Success
-- Performing Test HAVE_STRUCT_STAT_ST_MTIM_TV_NSEC
-- Performing Test HAVE_STRUCT_STAT_ST_MTIM_TV_NSEC - Failed
-- Looking for pthread_getname_np
-- Looking for pthread_getname_np - found
-- Looking for pthread_setname_np
-- Looking for pthread_setname_np - found
-- Looking for pthread_get_name_np
-- Looking for pthread_get_name_np - not found
-- Looking for pthread_set_name_np
-- Looking for pthread_set_name_np - not found
-- Looking for dlopen
-- Looking for dlopen - found
-- Performing Test HAVE_FFI_CALL
-- Performing Test HAVE_FFI_CALL - Success
-- Found FFI: /nix/store/xms07850m5aj1gywmd5lp1pvgm3j48wi-libffi-39/lib/libffi.dylib
-- Looking for proc_pid_rusage
-- Looking for proc_pid_rusage - found
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Success
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Performing Test LLVM_HAS_ATOMICS
-- Performing Test LLVM_HAS_ATOMICS - Success
-- LLVM host triple: aarch64-apple-darwin
-- Native target architecture is AArch64
-- Threads enabled.
-- Doxygen disabled.
-- Ninja version: 1.13.1
warning: unhandled Platform key FamilyDisplayName
error: tool 'ld-classic' not found
warning: unhandled Platform key FamilyDisplayName
-- Found ld64 - /nix/store/nh14pax6dv8i8w0clbnsbh5iv7hy4xig-bootstrap-stage3-clang-wrapper-21.1.2/bin/ld
-- Could NOT find OCaml (missing: OCAMLFIND OCAML_VERSION OCAML_STDLIB_PATH) 
-- Could NOT find OCaml (missing: OCAMLFIND OCAML_VERSION OCAML_STDLIB_PATH) 
-- OCaml bindings disabled.
-- Could NOT find Python module pygments
-- Could NOT find Python module pygments.lexers.c_cpp
-- Could NOT find Python module yaml
-- LLVM default target triple: aarch64-apple-darwin
-- Performing Test C_SUPPORTS_FPIC
-- Performing Test C_SUPPORTS_FPIC - Success
-- Performing Test CXX_SUPPORTS_FPIC
-- Performing Test CXX_SUPPORTS_FPIC - Success
-- Building with -fPIC
-- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
-- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Failed
-- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
-- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Failed
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG - Success
-- Performing Test C_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG
-- Performing Test C_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG - Success
-- Performing Test CXX_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG
-- Performing Test CXX_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG - Success
-- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG
-- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG - Success
-- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL
-- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL - Success
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP - Failed
-- Performing Test C_SUPPORTS_MISLEADING_INDENTATION_FLAG
-- Performing Test C_SUPPORTS_MISLEADING_INDENTATION_FLAG - Success
-- Performing Test CXX_SUPPORTS_MISLEADING_INDENTATION_FLAG
-- Performing Test CXX_SUPPORTS_MISLEADING_INDENTATION_FLAG - Success
-- Performing Test C_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG
-- Performing Test C_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG - Success
-- Performing Test CXX_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG
-- Performing Test CXX_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG - Success
-- Performing Test LINKER_SUPPORTS_COLOR_DIAGNOSTICS
-- Performing Test LINKER_SUPPORTS_COLOR_DIAGNOSTICS - Failed
-- Looking for os_signpost_interval_begin
-- Looking for os_signpost_interval_begin - found
-- Performing Test macos_signposts_usable
-- Performing Test macos_signposts_usable - Success
-- Linker detection: Apple
-- Performing Test LLVM_LINKER_SUPPORTS_NO_EXPORTED_SYMBOLS
-- Performing Test LLVM_LINKER_SUPPORTS_NO_EXPORTED_SYMBOLS - Success
-- Performing Test LLVM_LINKER_SUPPORTS_NO_WARN_DUPLICATE_LIBRARIES
-- Performing Test LLVM_LINKER_SUPPORTS_NO_WARN_DUPLICATE_LIBRARIES - Success
-- Performing Test LLVM_LINKER_SUPPORTS_B_SYMBOLIC_FUNCTIONS
-- Performing Test LLVM_LINKER_SUPPORTS_B_SYMBOLIC_FUNCTIONS - Failed
-- Performing Test HAS_WERROR_GLOBAL_CTORS
-- Performing Test HAS_WERROR_GLOBAL_CTORS - Success
-- Performing Test LLVM_HAS_NOGLOBAL_CTOR_MUTEX
-- Performing Test LLVM_HAS_NOGLOBAL_CTOR_MUTEX - Failed
-- Looking for __x86_64__
-- Looking for __x86_64__ - not found
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Looking for logf128
-- Looking for logf128 - not found
-- Targeting AArch64
-- Targeting AMDGPU
-- Targeting ARM
-- Targeting AVR
-- Targeting BPF
-- Targeting Hexagon
-- Targeting Lanai
-- Targeting LoongArch
-- Targeting Mips
-- Targeting MSP430
-- Targeting NVPTX
-- Targeting PowerPC
-- Targeting RISCV
-- Targeting Sparc
-- Targeting SPIRV
-- Targeting SystemZ
-- Targeting VE
-- Targeting WebAssembly
-- Targeting X86
-- Targeting XCore
[33mCMake Warning (dev) at tools/polly/lib/External/CMakeLists.txt:30 (elseif):
  ELSEIF called with no arguments, it will be skipped.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- ISL version: isl-0.25-193-g8621c60c
-- Performing Test HAS_ATTRIBUTE_WARN_UNUSED_RESULT
-- Performing Test HAS_ATTRIBUTE_WARN_UNUSED_RESULT - Success
-- Performing Test HAVE___ATTRIBUTE__
-- Performing Test HAVE___ATTRIBUTE__ - Success
-- Performing Test HAVE_DECL_FFS
-- Performing Test HAVE_DECL_FFS - Success
-- Performing Test HAVE_DECL___BUILTIN_FFS
-- Performing Test HAVE_DECL___BUILTIN_FFS - Success
-- Performing Test HAVE_DECL__BITSCANFORWARD
-- Performing Test HAVE_DECL__BITSCANFORWARD - Failed
-- Performing Test HAVE_DECL_STRCASECMP
-- Performing Test HAVE_DECL_STRCASECMP - Success
-- Performing Test HAVE_DECL__STRICMP
-- Performing Test HAVE_DECL__STRICMP - Failed
-- Performing Test HAVE_DECL_STRNCASECMP
-- Performing Test HAVE_DECL_STRNCASECMP - Success
-- Performing Test HAVE_DECL__STRNICMP
-- Performing Test HAVE_DECL__STRNICMP - Failed
-- Performing Test HAVE_DECL_SNPRINTF
-- Performing Test HAVE_DECL_SNPRINTF - Success
-- Performing Test HAVE_DECL__SNPRINTF
-- Performing Test HAVE_DECL__SNPRINTF - Failed
-- Performing Test HAVE_UINT8T
-- Performing Test HAVE_UINT8T - Failed
-- Performing Test HAVE_STDINT_H
-- Performing Test HAVE_STDINT_H - Success
-- Performing Test HAVE_INTTYPES_H
-- Performing Test HAVE_INTTYPES_H - Success
-- Performing Test HAVE_SYS_INTTYPES_H
-- Performing Test HAVE_SYS_INTTYPES_H - Success
-- Registering Polly as a pass plugin (static build: ON)
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/qkhpp9xsb7c0ryymgkzingqw7ajv3grn-llvm-21.1.2-dev/lib/cmake/llvm"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:96 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since "/nix/store/qkhpp9xsb7c0ryymgkzingqw7ajv3grn-llvm-21.1.2-dev/include"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:99 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/lib/$<TARGET_FILE_NAME:Polly>"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:129 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/lib/$<TARGET_FILE_NAME:PollyISL>"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:129 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/lib/$<TARGET_FILE_NAME:LLVMPolly>"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:129 (extend_path)

[0m
-- Registering ExampleIRTransforms as a pass plugin (static build: OFF)
-- Registering Bye as a pass plugin (static build: OFF)
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since "/nix/store/qkhpp9xsb7c0ryymgkzingqw7ajv3grn-llvm-21.1.2-dev/include"
  is absolute, it overrides base path: "${LLVM_INSTALL_PREFIX}".
Call Stack (most recent call first):
  cmake/modules/CMakeLists.txt:123 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/lf89zzszwyywsdvrz275k12b57b3d89k-llvm-21.1.2-lib/lib${LLVM_LIBDIR_SUFFIX}"
  is absolute, it overrides base path: "${LLVM_INSTALL_PREFIX}".
Call Stack (most recent call first):
  cmake/modules/CMakeLists.txt:133 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/qkhpp9xsb7c0ryymgkzingqw7ajv3grn-llvm-21.1.2-dev/lib/cmake/llvm"
  is absolute, it overrides base path: "${LLVM_INSTALL_PREFIX}".
Call Stack (most recent call first):
  cmake/modules/CMakeLists.txt:141 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/cmake/Modules/ExtendPath.cmake:13 (message):
  Since "/nix/store/0frsg83jpxvnsii1mlbiwa63h02k81pm-llvm-21.1.2/bin" is
  absolute, it overrides base path: "${LLVM_INSTALL_PREFIX}".
Call Stack (most recent call first):
  cmake/modules/CMakeLists.txt:142 (extend_path)

[0m
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Google Benchmark version: v0.0.0, normalized to 0.0.0
-- Looking for shm_open in rt
-- Looking for shm_open in rt - not found
-- Performing Test HAVE_CXX_FLAG_WALL
-- Performing Test HAVE_CXX_FLAG_WALL - Success
-- Performing Test HAVE_CXX_FLAG_WEXTRA
-- Performing Test HAVE_CXX_FLAG_WEXTRA - Success
-- Performing Test HAVE_CXX_FLAG_WSHADOW
-- Performing Test HAVE_CXX_FLAG_WSHADOW - Success
-- Performing Test HAVE_CXX_FLAG_WFLOAT_EQUAL
-- Performing Test HAVE_CXX_FLAG_WFLOAT_EQUAL - Success
-- Performing Test HAVE_CXX_FLAG_WOLD_STYLE_CAST
-- Performing Test HAVE_CXX_FLAG_WOLD_STYLE_CAST - Success
-- Performing Test HAVE_CXX_FLAG_WSUGGEST_OVERRIDE
-- Performing Test HAVE_CXX_FLAG_WSUGGEST_OVERRIDE - Success
-- Performing Test HAVE_CXX_FLAG_PEDANTIC
-- Performing Test HAVE_CXX_FLAG_PEDANTIC - Success
-- Performing Test HAVE_CXX_FLAG_PEDANTIC_ERRORS
-- Performing Test HAVE_CXX_FLAG_PEDANTIC_ERRORS - Success
-- Performing Test HAVE_CXX_FLAG_WSHORTEN_64_TO_32
-- Performing Test HAVE_CXX_FLAG_WSHORTEN_64_TO_32 - Success
-- Performing Test HAVE_CXX_FLAG_FSTRICT_ALIASING
-- Performing Test HAVE_CXX_FLAG_FSTRICT_ALIASING - Success
-- Performing Test HAVE_CXX_FLAG_WNO_DEPRECATED_DECLARATIONS
-- Performing Test HAVE_CXX_FLAG_WNO_DEPRECATED_DECLARATIONS - Success
-- Performing Test HAVE_CXX_FLAG_FNO_EXCEPTIONS
-- Performing Test HAVE_CXX_FLAG_FNO_EXCEPTIONS - Success
-- Performing Test HAVE_CXX_FLAG_WSTRICT_ALIASING
-- Performing Test HAVE_CXX_FLAG_WSTRICT_ALIASING - Success
-- Performing Test HAVE_CXX_FLAG_WD654
-- Performing Test HAVE_CXX_FLAG_WD654 - Failed
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY - Success
-- Enabling additional flags: -DINCLUDE_DIRECTORIES=/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/third-party/benchmark/include
-- Compiling and running to test HAVE_THREAD_SAFETY_ATTRIBUTES
-- Performing Test HAVE_THREAD_SAFETY_ATTRIBUTES -- success
-- Performing Test HAVE_CXX_FLAG_COVERAGE
-- Performing Test HAVE_CXX_FLAG_COVERAGE - Success
-- Compiling and running to test HAVE_GNU_POSIX_REGEX
-- Performing Test HAVE_GNU_POSIX_REGEX -- failed to compile
-- Compiling and running to test HAVE_POSIX_REGEX
-- Performing Test HAVE_POSIX_REGEX -- success
-- Compiling and running to test HAVE_STEADY_CLOCK
-- Performing Test HAVE_STEADY_CLOCK -- success
-- Compiling and running to test HAVE_PTHREAD_AFFINITY
-- Performing Test HAVE_PTHREAD_AFFINITY -- failed to compile
-- Configuring done (63.4s)
-- Generating done (4.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CAN_TARGET_i386
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    LLVM_ENABLE_TERMINFO

[0m
-- Build files have been written to: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 1 minutes 9 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j10
[1/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/ABIBreak.cpp.o
[2/4803] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/Demangle.cpp.o
[3/4803] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/DLangDemangle.cpp.o
[4/4803] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/MicrosoftDemangleNodes.cpp.o
[5/4803] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/RustDemangle.cpp.o
[6/4803] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/MicrosoftDemangle.cpp.o
[7/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/APFixedPoint.cpp.o
[8/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/AMDGPUMetadata.cpp.o
[9/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/ARMBuildAttributes.cpp.o
[10/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/AArch64BuildAttributes.cpp.o
[11/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/AArch64AttributeParser.cpp.o
[12/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/AutoConvert.cpp.o
[13/4803] Building CXX object lib/Demangle/CMakeFiles/LLVMDemangle.dir/ItaniumDemangle.cpp.o
[14/4803] Building CXX object lib/Support/CMakeFiles/LLVMSupport.dir/APSInt.cpp.o
NOTE some Building CXX object lines omitted to meet GitHub's maximum character size
[4467/4803] Linking CXX shared module unittests/Support/DynamicLibrary/PipSqueak.dylib
[4468/4803] Linking CXX shared module unittests/Support/DynamicLibrary/SecondLib.dylib
[4469/4803] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/xxhashTest.cpp.o
[4470/4803] Building CXX object unittests/Support/DynamicLibrary/CMakeFiles/DynamicLibraryTests.dir/DynamicLibraryTest.cpp.o
[4471/4803] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/raw_socket_stream_test.cpp.o
[4472/4803] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/raw_ostream_test.cpp.o
[4473/4803] Building CXX object unittests/Support/CommandLineInit/CMakeFiles/CommandLineInitTests.dir/CommandLineInitTest.cpp.o
[4474/4803] Building CXX object unittests/TableGen/CMakeFiles/TableGenTests.dir/CodeExpanderTest.cpp.o
[4475/4803] Building CXX object unittests/TableGen/CMakeFiles/TableGenTests.dir/ParserEntryPointTest.cpp.o
[4476/4803] Building CXX object unittests/Target/CMakeFiles/TargetMachineCTests.dir/TargetMachineOptionsTest.cpp.o
[4477/4803] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/YAMLIOTest.cpp.o
[4478/4803] Building CXX object unittests/TableGen/CMakeFiles/TableGenTests.dir/AutomataTest.cpp.o
[4479/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/AArch64InstPrinterTest.cpp.o
[4480/4803] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/VirtualFileSystemTest.cpp.o
[4481/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/DecomposeStackOffsetTest.cpp.o
[4482/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/SMEAttributesTest.cpp.o
[4483/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/AddressingModes.cpp.o
[4484/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/MatrixRegisterAliasing.cpp.o
[4485/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/InstSizes.cpp.o
[4486/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/AArch64RegisterInfoTest.cpp.o
[4487/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/AArch64SVESchedPseudoTest.cpp.o
[4488/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/Immediates.cpp.o
[4489/4803] Building CXX object unittests/Target/AArch64/CMakeFiles/AArch64Tests.dir/AArch64SelectionDAGTest.cpp.o
[4490/4803] Building CXX object unittests/Target/AMDGPU/CMakeFiles/AMDGPUTests.dir/AMDGPUUnitTests.cpp.o
[4491/4803] Building CXX object unittests/Target/AMDGPU/CMakeFiles/AMDGPUTests.dir/CSETest.cpp.o
[4492/4803] Building CXX object unittests/Target/AMDGPU/CMakeFiles/AMDGPUTests.dir/DwarfRegMappings.cpp.o
[4493/4803] Building CXX object unittests/Target/LoongArch/CMakeFiles/LoongArchTests.dir/MCInstrAnalysisTest.cpp.o
[4494/4803] Building CXX object unittests/Target/LoongArch/CMakeFiles/LoongArchTests.dir/InstSizes.cpp.o
[4495/4803] Building CXX object unittests/Target/AMDGPU/CMakeFiles/AMDGPUTests.dir/ExecMayBeModifiedBeforeAnyUse.cpp.o
[4496/4803] Building CXX object unittests/Target/PowerPC/CMakeFiles/PowerPCTests.dir/AIXRelocModelTest.cpp.o
[4497/4803] Building CXX object unittests/Target/ARM/CMakeFiles/ARMTests.dir/MachineInstrTest.cpp.o
[4498/4803] Building CXX object unittests/Target/RISCV/CMakeFiles/RISCVTests.dir/MCInstrAnalysisTest.cpp.o
[4499/4803] Building CXX object unittests/Target/AMDGPU/CMakeFiles/AMDGPUTests.dir/LiveRegUnits.cpp.o
[4500/4803] Building CXX object unittests/Target/ARM/CMakeFiles/ARMTests.dir/InstSizes.cpp.o
[4501/4803] Building CXX object unittests/Target/AMDGPU/CMakeFiles/AMDGPUTests.dir/PALMetadata.cpp.o
[4502/4803] Building CXX object unittests/Target/SPIRV/CMakeFiles/SPIRVTests.dir/SPIRVConvergenceRegionAnalysisTests.cpp.o
[4503/4803] Building CXX object unittests/Target/SPIRV/CMakeFiles/SPIRVTests.dir/SPIRVAPITest.cpp.o
[4504/4803] Building CXX object unittests/Target/SPIRV/CMakeFiles/SPIRVTests.dir/SPIRVSortBlocksTests.cpp.o
[4505/4803] Building CXX object unittests/Target/SPIRV/CMakeFiles/SPIRVTests.dir/SPIRVPartialOrderingVisitorTests.cpp.o
[4506/4803] Building CXX object unittests/TargetParser/CMakeFiles/TargetParserTests.dir/CSKYTargetParserTest.cpp.o
[4507/4803] Building CXX object unittests/Target/X86/CMakeFiles/X86Tests.dir/MachineSizeOptsTest.cpp.o
[4508/4803] Building CXX object unittests/Target/WebAssembly/CMakeFiles/WebAssemblyTests.dir/WebAssemblyExceptionInfoTest.cpp.o
[4509/4803] Building CXX object unittests/Target/VE/CMakeFiles/VETests.dir/MachineInstrTest.cpp.o
[4510/4803] Building CXX object unittests/Target/RISCV/CMakeFiles/RISCVTests.dir/RISCVInstrInfoTest.cpp.o
[4511/4803] Building CXX object unittests/TargetParser/CMakeFiles/TargetParserTests.dir/Host.cpp.o
[4512/4803] Building CXX object unittests/TargetParser/CMakeFiles/TargetParserTests.dir/RISCVTargetParserTest.cpp.o
[4513/4803] Building CXX object unittests/Target/X86/CMakeFiles/X86Tests.dir/TernlogTest.cpp.o
[4514/4803] Building CXX object unittests/Telemetry/CMakeFiles/TelemetryTests.dir/TelemetryTest.cpp.o
[4515/4803] Building CXX object unittests/Testing/ADT/CMakeFiles/TestingADTTests.dir/StringMapEntryTest.cpp.o
[4516/4803] Building CXX object unittests/TargetParser/CMakeFiles/TargetParserTests.dir/RISCVISAInfoTest.cpp.o
[4517/4803] Building CXX object unittests/Testing/ADT/CMakeFiles/TestingADTTests.dir/StringMapTest.cpp.o
[4518/4803] Building CXX object unittests/Testing/Support/CMakeFiles/TestingSupportTests.dir/TempPathTest.cpp.o
[4519/4803] Building CXX object unittests/TextAPI/CMakeFiles/TextAPITests.dir/TextStubV2Tests.cpp.o
[4520/4803] Building CXX object unittests/TextAPI/CMakeFiles/TextAPITests.dir/TextStubV1Tests.cpp.o
[4521/4803] Building CXX object unittests/Testing/Annotations/CMakeFiles/TestingAnnotationTests.dir/AnnotationsTest.cpp.o
[4522/4803] Building CXX object unittests/TextAPI/CMakeFiles/TextAPITests.dir/RecordTests.cpp.o
[4523/4803] Building CXX object unittests/TargetParser/CMakeFiles/TargetParserTests.dir/TripleTest.cpp.o
[4524/4803] Building CXX object unittests/TextAPI/CMakeFiles/TextAPITests.dir/TextStubV3Tests.cpp.o
[4525/4803] Building CXX object unittests/TextAPI/CMakeFiles/TextAPITests.dir/TextStubV4Tests.cpp.o
[4526/4803] Building CXX object unittests/TextAPI/CMakeFiles/TextAPITests.dir/TextStubV5Tests.cpp.o
[4527/4803] Building CXX object unittests/Transforms/IPO/CMakeFiles/IPOTests.dir/WholeProgramDevirt.cpp.o
[4528/4803] Building CXX object unittests/Transforms/IPO/CMakeFiles/IPOTests.dir/LowerTypeTests.cpp.o
[4529/4803] Building CXX object unittests/TargetParser/CMakeFiles/TargetParserTests.dir/TargetParserTest.cpp.o
[4530/4803] Building CXX object unittests/Transforms/Coroutines/CMakeFiles/CoroTests.dir/ExtraRematTest.cpp.o
[4531/4803] Building CXX object unittests/Transforms/IPO/CMakeFiles/IPOTests.dir/MergeFunctionsTest.cpp.o
[4532/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/ASanStackFrameLayoutTest.cpp.o
[4533/4803] Building CXX object unittests/Transforms/IPO/CMakeFiles/IPOTests.dir/ImportIDTableTests.cpp.o
[4534/4803] Building CXX object unittests/Transforms/Instrumentation/CMakeFiles/InstrumentationTests.dir/PGOInstrumentationTest.cpp.o
[4535/4803] Building CXX object unittests/Transforms/IPO/CMakeFiles/IPOTests.dir/FunctionSpecializationTest.cpp.o
[4536/4803] Building CXX object unittests/Transforms/IPO/CMakeFiles/IPOTests.dir/AttributorTest.cpp.o
[4537/4803] Building CXX object unittests/Transforms/Instrumentation/CMakeFiles/InstrumentationTests.dir/MemProfUseTest.cpp.o
[4538/4803] Building CXX object unittests/Transforms/Scalar/CMakeFiles/ScalarTests.dir/LICMTest.cpp.o
[4539/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/CodeLayoutTest.cpp.o
[4540/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/BasicBlockUtilsTest.cpp.o
[4541/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/CallPromotionUtilsTest.cpp.o
[4542/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/FunctionComparatorTest.cpp.o
[4543/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/DebugifyTest.cpp.o
[4544/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/CodeExtractorTest.cpp.o
[4545/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/CloningTest.cpp.o
[4546/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/CodeMoverUtilsTest.cpp.o
[4547/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/IntegerDivisionTest.cpp.o
[4548/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/LoopRotationUtilsTest.cpp.o
[4549/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/LoopUtilsTest.cpp.o
[4550/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/ModuleUtilsTest.cpp.o
[4551/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/LocalTest.cpp.o
[4552/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/SizeOptsTest.cpp.o
[4553/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/SSAUpdaterBulkTest.cpp.o
[4554/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/UnrollLoopTest.cpp.o
[4555/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/ScalarEvolutionExpanderTest.cpp.o
[4556/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/MemTransferLowering.cpp.o
[4557/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/ProfDataUtilTest.cpp.o
[4558/4803] Building CXX object unittests/Transforms/Utils/CMakeFiles/UtilsTests.dir/ValueMapperTest.cpp.o
[4559/4803] Building CXX object unittests/Transforms/Scalar/CMakeFiles/ScalarTests.dir/LoopPassManagerTest.cpp.o
[4560/4803] Building CXX object unittests/Transforms/Vectorize/CMakeFiles/VectorizeTests.dir/VPlanHCFGTest.cpp.o
[4561/4803] Building CXX object unittests/Transforms/Vectorize/CMakeFiles/VectorizeTests.dir/VPDomTreeTest.cpp.o
[4562/4803] Building CXX object unittests/Transforms/Vectorize/CMakeFiles/VectorizeTests.dir/VPlanPatternMatchTest.cpp.o
[4563/4803] Building CXX object unittests/Transforms/Vectorize/CMakeFiles/VectorizeTests.dir/VPlanVerifierTest.cpp.o
[4564/4803] Building CXX object unittests/Transforms/Vectorize/CMakeFiles/VectorizeTests.dir/VPlanSlpTest.cpp.o
[4565/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/InstrMapsTest.cpp.o
[4566/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/IntervalTest.cpp.o
[4567/4803] Building CXX object unittests/Transforms/Vectorize/CMakeFiles/VectorizeTests.dir/VPlanTest.cpp.o
[4568/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/DependencyGraphTest.cpp.o
[4569/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/FDRBlockIndexerTest.cpp.o
[4570/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/SandboxVectorizerTest.cpp.o
[4571/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/FDRBlockVerifierTest.cpp.o
[4572/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/LegalityTest.cpp.o
[4573/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/FDRRecordsTest.cpp.o
[4574/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/SchedulerTest.cpp.o
[4575/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/FDRRecordPrinterTest.cpp.o
[4576/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/SeedCollectorTest.cpp.o
[4577/4803] Building CXX object unittests/Transforms/Vectorize/SandboxVectorizer/CMakeFiles/SandboxVectorizerTests.dir/VecUtilsTest.cpp.o
[4578/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/FDRProducerConsumerTest.cpp.o
[4579/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/FDRTraceWriterTest.cpp.o
[4580/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/GraphTest.cpp.o
[4581/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/ProgressMeterTest.cpp.o
[4582/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/RegisterValueTest.cpp.o
[4583/4803] Building CXX object unittests/XRay/CMakeFiles/XRayTests.dir/ProfileTest.cpp.o
[4584/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/ClusteringTest.cpp.o
[4585/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/ResultAggregatorTest.cpp.o
[4586/4803] Building CXX object unittests/tools/llvm-cfi-verify/CMakeFiles/CFIVerifyTests.dir/FileAnalysis.cpp.o
[4587/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/BenchmarkRunnerTest.cpp.o
[4588/4803] Building CXX object unittests/tools/llvm-cfi-verify/CMakeFiles/CFIVerifyTests.dir/GraphBuilder.cpp.o
[4589/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/SubprocessMemoryTest.cpp.o
[4590/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/SchedClassResolutionTest.cpp.o
[4591/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/RegisterAliasingTest.cpp.o
[4592/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/BenchmarkResultTest.cpp.o
[4593/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/PowerPC/AnalysisTest.cpp.o
[4594/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/SnippetFileTest.cpp.o
[4595/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/SnippetRepetitorTest.cpp.o
[4596/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/AArch64/TargetTest.cpp.o
[4597/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/PowerPC/TargetTest.cpp.o
[4598/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/Mips/BenchmarkResultTest.cpp.o
[4599/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/SnippetGeneratorTest.cpp.o
[4600/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/X86/TargetTest.cpp.o
[4601/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/Mips/RegisterAliasingTest.cpp.o
[4602/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/PowerPC/SnippetGeneratorTest.cpp.o
[4603/4803] Building CXX object unittests/tools/llvm-mca/CMakeFiles/LLVMMCATests.dir/__/__/__/tools/llvm-mca/Views/SummaryView.cpp.o
[4604/4803] Linking CXX static library lib/libbenchmark.a
[4605/4803] Building CXX object unittests/tools/llvm-mca/CMakeFiles/LLVMMCATests.dir/MCATestBase.cpp.o
[4606/4803] Linking CXX executable bin/llvm-tblgen
[4607/4803] Building CXX object third-party/benchmark/src/CMakeFiles/benchmark_main.dir/benchmark_main.cc.o
[4608/4803] Building CXX object unittests/tools/llvm-profdata/CMakeFiles/LLVMProfdataTests.dir/OutputSizeLimitTest.cpp.o
[4609/4803] Linking CXX executable bin/FileCheck
[4610/4803] Building CXX object unittests/tools/llvm-mca/CMakeFiles/LLVMMCATests.dir/X86/TestIncrementalMCA.cpp.o
[4611/4803] Building CXX object unittests/tools/llvm-mca/CMakeFiles/LLVMMCATests.dir/X86/X86TestBase.cpp.o
[4612/4803] Linking CXX executable bin/llvm-PerfectShuffle
[4613/4803] Linking CXX executable bin/not
[4614/4803] Linking CXX executable bin/count
[4615/4803] Linking CXX executable bin/UnicodeNameMappingGenerator
[4616/4803] Linking CXX executable bin/split-file
[4617/4803] Linking CXX executable bin/yaml-bench
[4618/4803] Generating ../../bin/llvm-ranlib
[4619/4803] Generating ../../bin/llvm-lib
[4620/4803] Linking CXX executable bin/llvm-test-mustache-spec
[4621/4803] Generating ../../bin/llvm-dlltool
[4622/4803] Linking CXX shared module lib/LLVMgold.dylib
[4623/4803] Linking CXX shared library lib/libLTO.dylib
[4624/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/Mips/TargetTest.cpp.o
[4625/4803] Linking CXX executable bin/llvm-config
[4626/4803] Linking CXX executable bin/llvm-ctxprof-util
[4627/4803] Linking CXX executable bin/llvm-lto
[4628/4803] Linking CXX executable bin/llvm-profdata
[4629/4803] Linking CXX shared module lib/BugpointPasses.dylib
[4630/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/Mips/SnippetGeneratorTest.cpp.o
[4631/4803] Linking CXX executable bin/dsymutil
[4632/4803] Linking CXX executable bin/llc
[4633/4803] Building CXX object unittests/tools/llvm-profgen/CMakeFiles/LLVMProfgenTests.dir/ContextCompressionTest.cpp.o
[4634/4803] Linking CXX executable bin/lli
[4635/4803] Linking CXX executable bin/llvm-as
[4636/4803] Linking CXX executable bin/llvm-bcanalyzer
[4637/4803] Linking CXX executable bin/lli-child-target
[4638/4803] Linking CXX executable bin/llvm-c-test
[4639/4803] Linking CXX executable bin/llvm-cat
[4640/4803] Linking CXX executable bin/llvm-cfi-verify
[4641/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/RISCV/TargetTest.cpp.o
[4642/4803] Linking CXX executable bin/llvm-cgdata
[4643/4803] Linking CXX executable bin/llvm-cov
[4644/4803] Linking CXX executable bin/llvm-cvtres
[4645/4803] Linking CXX executable bin/llvm-cxxdump
[4646/4803] Linking CXX executable bin/llvm-cxxfilt
[4647/4803] Linking CXX executable bin/llvm-cxxmap
[4648/4803] Linking CXX executable bin/llvm-debuginfo-analyzer
[4649/4803] Linking CXX executable bin/llvm-debuginfod
[4650/4803] Linking CXX executable bin/llvm-debuginfod-find
[4651/4803] Building CXX object unittests/tools/llvm-exegesis/CMakeFiles/LLVMExegesisTests.dir/RISCV/SnippetGeneratorTest.cpp.o
[4652/4803] Linking CXX executable bin/llvm-dwarfutil
[4653/4803] Linking CXX executable bin/llvm-dlang-demangle-fuzzer
[4654/4803] Linking CXX executable bin/llvm-dwp
[4655/4803] Linking CXX executable bin/llvm-diff
[4656/4803] Linking CXX executable bin/llvm-dis
[4657/4803] Linking CXX executable bin/llvm-extract
[4658/4803] Linking CXX executable bin/llvm-gsymutil
[4659/4803] Linking CXX executable bin/llvm-ifs
[4660/4803] Linking CXX executable bin/llvm-isel-fuzzer
[4661/4803] Linking CXX executable bin/llvm-itanium-demangle-fuzzer
[4662/4803] Linking CXX executable bin/llvm-jitlink
[4663/4803] Linking CXX executable bin/llvm-libtool-darwin
[4664/4803] Linking CXX executable bin/llvm-jitlink-executor
[4665/4803] Generating ../../bin/llvm-ml64
[4666/4803] Linking CXX executable bin/llvm-link
[4667/4803] Linking CXX executable bin/llvm-lipo
[4668/4803] Linking CXX executable bin/llvm-exegesis
[4669/4803] Generating ../../bin/llvm-install-name-tool
[4670/4803] Linking CXX executable bin/llvm-lto2
[4671/4803] Linking CXX executable bin/llvm-mc
[4672/4803] Generating ../../bin/llvm-bitcode-strip
[4673/4803] Linking CXX executable bin/llvm-mca
[4674/4803] Generating ../../bin/llvm-strip
[4675/4803] Generating ../../bin/llvm-otool
[4676/4803] Linking CXX executable bin/llvm-microsoft-demangle-fuzzer
[4677/4803] Linking CXX executable bin/llvm-modextract
[4678/4803] Generating ../../bin/llvm-windres
[4679/4803] Linking CXX executable bin/llvm-mt
[4680/4803] Generating ../../bin/llvm-readelf
[4681/4803] Linking CXX executable bin/llvm-nm
[4682/4803] Linking CXX executable bin/llvm-opt-fuzzer
[4683/4803] Linking CXX executable bin/llvm-opt-report
[4684/4803] Linking CXX executable bin/llvm-pdbutil
[4685/4803] Linking CXX executable bin/llvm-readtapi
[4686/4803] Linking CXX executable bin/llvm-profgen
[4687/4803] Linking CXX executable bin/llvm-reduce
[4688/4803] Linking CXX executable bin/llvm-remarkutil
[4689/4803] Linking CXX executable bin/llvm-rtdyld
[4690/4803] Linking CXX executable bin/llvm-rust-demangle-fuzzer
[4691/4803] Linking CXX executable bin/llvm-sim
[4692/4803] Generating ../../bin/llvm-addr2line
[4693/4803] Linking CXX executable bin/llvm-size
[4694/4803] Linking CXX executable bin/llvm-split
[4695/4803] Linking CXX executable bin/llvm-special-case-list-fuzzer
[4696/4803] Linking CXX executable bin/llvm-strings
[4697/4803] Linking CXX executable bin/llvm-stress
[4698/4803] Linking CXX executable bin/llvm-tli-checker
[4699/4803] Linking CXX executable bin/llvm-undname
[4700/4803] Linking CXX executable bin/llvm-xray
[4701/4803] Linking CXX executable bin/llvm-yaml-numeric-parser-fuzzer
[4702/4803] Linking CXX executable bin/llvm-yaml-parser-fuzzer
[4703/4803] Linking CXX executable bin/opt
[4704/4803] Linking CXX executable bin/obj2yaml
[4705/4803] Linking CXX executable tools/polly/unittests/Isl/IslTests
[4706/4803] Linking CXX executable bin/polly-isl-test
[4707/4803] Linking CXX shared module lib/LLVMPolly.so
[4708/4803] Linking CXX executable tools/polly/unittests/Flatten/FlattenTests
[4709/4803] Linking CXX executable tools/polly/unittests/DeLICM/DeLICMTests
[4710/4803] Linking CXX executable tools/polly/unittests/ScheduleOptimizer/ScheduleOptimizerTests
[4711/4803] Linking CXX executable tools/polly/unittests/ScopPassManager/ScopPassManagerTests
[4712/4803] Linking CXX executable tools/polly/unittests/Support/ISLToolsTests
[4713/4803] Linking CXX executable bin/reduce-chunk-list
[4714/4803] Linking CXX shared library lib/libRemarks.dylib
[4715/4803] Linking CXX executable bin/sancov
[4716/4803] Linking CXX executable bin/sanstats
[4717/4803] Linking CXX executable bin/verify-uselistorder
[4718/4803] Linking CXX executable bin/yaml2obj
[4719/4803] Linking CXX shared module lib/ExampleIRTransforms.dylib
[4720/4803] Linking CXX shared module lib/Bye.dylib
[4721/4803] Linking CXX executable unittests/Analysis/AnalysisTests
[4722/4803] Linking CXX executable unittests/ADT/ADTTests
[4723/4803] Linking CXX executable unittests/AsmParser/AsmParserTests
[4724/4803] Linking CXX executable unittests/Bitcode/BitcodeTests
[4725/4803] Linking CXX executable unittests/BinaryFormat/BinaryFormatTests
[4726/4803] Linking CXX executable unittests/Bitstream/BitstreamTests
[4727/4803] Linking CXX executable unittests/CGData/CGDataTests
[4728/4803] Linking CXX executable unittests/CodeGen/CodeGenTests
[4729/4803] Linking CXX executable unittests/CodeGen/CGPluginTest/CGPluginTest
[4730/4803] Linking CXX executable unittests/CodeGen/GlobalISel/GlobalISelTests
[4731/4803] Linking CXX executable unittests/DebugInfo/CodeView/DebugInfoCodeViewTests
[4732/4803] Linking CXX executable unittests/DebugInfo/BTF/DebugInfoBTFTests
[4733/4803] Linking CXX executable unittests/DebugInfo/GSYM/DebugInfoGSYMTests
[4734/4803] Linking CXX executable unittests/DebugInfo/DWARF/DebugInfoDWARFTests
[4735/4803] Linking CXX executable unittests/DebugInfo/LogicalView/DebugInfoLogicalViewTests
[4736/4803] Linking CXX executable unittests/DebugInfo/MSF/DebugInfoMSFTests
[4737/4803] Linking CXX executable unittests/DebugInfo/Symbolizer/DebugInfoSymbolizerTests
[4738/4803] Linking CXX executable unittests/DebugInfo/PDB/DebugInfoPDBTests
[4739/4803] Linking CXX executable unittests/Debuginfod/DebuginfodTests
[4740/4803] Linking CXX executable unittests/DWARFLinkerParallel/DWARFLinkerParallelTests
[4741/4803] Linking CXX executable unittests/Demangle/DemangleTests
[4742/4803] Linking CXX executable unittests/ExecutionEngine/ExecutionEngineTests
[4743/4803] Linking CXX executable unittests/ExecutionEngine/JITLink/JITLinkTests
[4744/4803] Linking CXX executable unittests/ExecutionEngine/MCJIT/MCJITTests
[4745/4803] Linking CXX executable unittests/ExecutionEngine/Orc/OrcJITTests
[4746/4803] Linking CXX executable unittests/FileCheck/FileCheckTests
[4747/4803] Linking CXX executable unittests/InterfaceStub/InterfaceStubTests
[4748/4803] Linking CXX executable unittests/Frontend/LLVMFrontendTests
[4749/4803] Linking CXX executable unittests/FuzzMutate/FuzzMutateTests
[4750/4803] Linking CXX executable unittests/LineEditor/LineEditorTests
[4751/4803] Linking CXX executable unittests/Linker/LinkerTests
[4752/4803] Linking CXX executable unittests/MC/AMDGPU/AMDGPUMCTests
[4753/4803] Linking CXX executable unittests/IR/IRTests
[4754/4803] Linking CXX executable unittests/MC/MCTests
[4755/4803] Linking CXX executable unittests/MC/SystemZ/SystemZMCTests
[4756/4803] Linking CXX executable unittests/MIR/MIRTests
[4757/4803] Linking CXX executable unittests/MC/X86/X86MCTests
[4758/4803] Linking CXX executable unittests/MI/MITests
[4759/4803] Linking CXX executable unittests/ObjCopy/ObjCopyTests
[4760/4803] Linking CXX executable unittests/Object/ObjectTests
[4761/4803] Linking CXX executable unittests/ObjectYAML/ObjectYAMLTests
[4762/4803] Linking CXX executable unittests/Option/OptionTests
[4763/4803] Linking CXX executable unittests/Remarks/RemarksTests
[4764/4803] Linking CXX executable unittests/Passes/PassBuilderBindings/PassesBindingsTests
[4765/4803] Linking CXX executable unittests/Passes/Plugins/PluginsTests
[4766/4803] Linking CXX executable unittests/SandboxIR/SandboxIRTests
[4767/4803] Linking CXX executable unittests/ProfileData/ProfileDataTests
[4768/4803] Linking CXX executable unittests/Support/DynamicLibrary/DynamicLibraryTests
[4769/4803] Linking CXX executable unittests/Support/SupportTests
[4770/4803] Linking CXX executable unittests/Support/CommandLineInit/CommandLineInitTests
[4771/4803] Linking CXX executable unittests/TableGen/TableGenTests
[4772/4803] Linking CXX executable unittests/Target/TargetMachineCTests
[4773/4803] Linking CXX executable unittests/Target/PowerPC/PowerPCTests
[4774/4803] Linking CXX executable unittests/Target/X86/X86Tests
[4775/4803] Linking CXX executable unittests/Target/AArch64/AArch64Tests
[4776/4803] Linking CXX executable unittests/Target/ARM/ARMTests
[4777/4803] Linking CXX executable unittests/Target/LoongArch/LoongArchTests
[4778/4803] Linking CXX executable unittests/Target/AMDGPU/AMDGPUTests
[4779/4803] Linking CXX executable unittests/Target/SPIRV/SPIRVTests
[4780/4803] Linking CXX executable unittests/TargetParser/TargetParserTests
[4781/4803] Linking CXX executable unittests/Target/RISCV/RISCVTests
[4782/4803] Linking CXX executable unittests/Target/WebAssembly/WebAssemblyTests
[4783/4803] Linking CXX executable unittests/Target/VE/VETests
[4784/4803] Linking CXX executable unittests/Telemetry/TelemetryTests
[4785/4803] Linking CXX executable unittests/Testing/ADT/TestingADTTests
[4786/4803] Linking CXX executable unittests/Testing/Annotations/TestingAnnotationTests
[4787/4803] Linking CXX executable unittests/Testing/Support/TestingSupportTests
[4788/4803] Linking CXX executable unittests/TextAPI/TextAPITests
[4789/4803] Linking CXX executable unittests/Transforms/Coroutines/CoroTests
[4790/4803] Linking CXX executable unittests/Transforms/Instrumentation/InstrumentationTests
[4791/4803] Linking CXX executable unittests/Transforms/IPO/IPOTests
[4792/4803] Linking CXX executable unittests/Transforms/Scalar/ScalarTests
[4793/4803] Linking CXX executable unittests/Transforms/Utils/UtilsTests
[4794/4803] Linking CXX executable unittests/Transforms/Vectorize/VectorizeTests
[4795/4803] Linking CXX executable unittests/Transforms/Vectorize/SandboxVectorizer/SandboxVectorizerTests
[4796/4803] Linking CXX static library lib/libbenchmark_main.a
[4797/4803] Linking CXX executable unittests/XRay/XRayTests
[4798/4803] Copying llvm-locstats into /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/./bin
[4799/4803] Linking CXX executable unittests/tools/llvm-cfi-verify/CFIVerifyTests
[4800/4803] Linking CXX executable unittests/tools/llvm-profdata/LLVMProfdataTests
[4801/4803] Linking CXX executable unittests/tools/llvm-profgen/LLVMProfgenTests
[4802/4803] Linking CXX executable unittests/tools/llvm-mca/LLVMMCATests
[4803/4803] Linking CXX executable unittests/tools/llvm-exegesis/LLVMExegesisTests
buildPhase completed in 38 minutes 27 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: -j10 check-all
[1/2] Preparing lit tests
[1/2] Running all regression tests
llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/llvm/config.py:520: note: using split-file: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/bin/split-file
llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/llvm/config.py:520: note: using yaml2obj: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/bin/yaml2obj
llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/llvm/config.py:520: note: using llvm-objcopy: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/bin/llvm-objcopy
llvm-lit: /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/TestingConfig.py:157: fatal: unable to parse config file '/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/test/lit.cfg.py', traceback: Traceback (most recent call last):
  File "/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/utils/lit/lit/TestingConfig.py", line 145, in load_from_path
    exec(compile(data, path, "exec"), cfg_globals, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/test/lit.cfg.py", line 642, in <module>
    if host_unwind_supports_jit():
       ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/test/lit.cfg.py", line 618, in host_unwind_supports_jit
    "arm64" in config.host_triple
    or "x86_64" in config.host_triple
AssertionError

FAILED: [code=2] CMakeFiles/check-all /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/CMakeFiles/check-all 
cd /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build && /nix/store/sxghb9jr66b2319nn7b2prr4psxq36x1-python3-3.13.8-env/bin/python3.13 /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/./bin/llvm-lit --verbose -j10 --param polly_site_config=/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/tools/polly/test/lit.site.cfg --param polly_unit_site_config=/private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/tools/polly/test/Unit/lit.site.cfg /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/utils/mlgo-utils /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/tools/polly/test /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/utils/lit /private/tmp/nix-build-llvm-21.1.2.drv-0/llvm-src-21.1.2/llvm/build/test
ninja: build stopped: subcommand failed.
```
### Additional context
```shell
nix why-depends /nix/store/x3kpcil0hqr4v1w7d4v4m7z6qm5l2m17-stdenv-darwin.drv /nix/store/a5qaa0jhk1xd99ds2b5kbkvvrycrw2ac-llvm-21.1.2.drv
/nix/store/x3kpcil0hqr4v1w7d4v4m7z6qm5l2m17-stdenv-darwin.drv
└───/nix/store/a5qaa0jhk1xd99ds2b5kbkvvrycrw2ac-llvm-21.1.2.drv
```
### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/dktaohan/.config/nix/nix.conf:/Users/dktaohan/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/93ni93d5g2v62kz9a0v3cwn5p0qrq8nl-lix-2.91.0/share`

### Notify maintainers

@RossComputerGuy @alyssais @Ericson2314 @dtzWill @emilazy @lovek323 @rrbutani @sternenseemann

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460725
