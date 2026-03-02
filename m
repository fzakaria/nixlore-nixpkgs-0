From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clickhouse 26.2.1.1139-stable
Date: Mon, 02 Mar 2026 23:22:36 +0000
Message-ID: <495034.c3987588793@nixpkgs.nixlore.dev>
In-Reply-To: <495034@nixpkgs.nixlore.dev>
References: <495034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495034#issuecomment-3987588793
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Later fails with:
```console
[6358/15532] Building CXX object base/widechar_width/CMakeFiles/widechar_width.dir/widechar_width.cpp.o
FAILED: [code=1] base/widechar_width/CMakeFiles/widechar_width.dir/widechar_width.cpp.o
/nix/store/y8xj70yyzsml4z3aa5gsn9pvpx4za1py-clang-wrapper-21.1.8/bin/clang++ --target=x86_64-linux-gnu --sysroot=/build/source/cmake/linux/../../contrib/sysroot/linux-x86_64/x86_64-linux-gnu/libc -DSTD_EXCEPTION_HAS_STACK_TRACE=1 -D_LIBCPP_ENABLE_THREAD_SAFETY_ANNOTATIONS -D_LIBCPP_REMOVE_TRANSITIVE_INCLUDES=1 -D_LIBUNWIND_IS_NATIVE_ONLY -I/build/source/build/includes/configs -I/build/source/base/widechar_width -I/build/source/build/contrib/llvm-project/libcxx/include/c++/v1 -I/build/source/contrib/llvm-project/libc -I/build/source/base/glibc-compatibility/memcpy -isystem /build/source/contrib/llvm-project/compiler-rt/include -isystem /build/source/contrib/llvm-project/libcxx/include -isystem /build/source/contrib/llvm-project/libcxxabi/include -isystem /build/source/contrib/llvm-project/libunwind/include --gcc-toolchain=/build/source/cmake/linux/../../contrib/sysroot/linux-x86_64 -fdiagnostics-color=always  -pipe -march=x86-64-v2 -mpclmul -fasynchronous-unwind-tables -ffile-prefix-map=/build/source=. -falign-functions=64 -mbranches-within-32B-boundaries -ffp-contract=off  -fdiagnostics-absolute-paths -fstrict-vtable-pointers -D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST -Wall -Wextra -Wframe-larger-than=65536 -Weverything -Wpedantic -Wno-return-type-c-linkage -Wno-zero-length-array -Wno-c++98-compat-pedantic -Wno-c++20-compat -Wno-sign-conversion -Wno-deprecated-declarations -Wno-disabled-macro-expansion -Wno-documentation-unknown-command -Wno-double-promotion -Wno-exit-time-destructors -Wno-float-equal -Wno-global-constructors -Wno-missing-prototypes -Wno-missing-variable-declarations -Wno-padded -Wno-switch-enum -Wno-undefined-func-template -Wno-unused-template -Wno-weak-template-vtables -Wno-weak-vtables -Wno-thread-safety-negative -Wno-unsafe-buffer-usage -Wno-switch-default -Wno-nrvo -Wno-missing-noreturn -Wno-c2y-extensions -Wno-c23-extensions -O3 -DNDEBUG -std=c++23   -D OS_LINUX -Werror -nostdinc++ -MD -MT base/widechar_width/CMakeFiles/widechar_width.dir/widechar_width.cpp.o -MF base/widechar_width/CMakeFiles/widechar_width.dir/widechar_width.cpp.o.d -o base/widechar_width/CMakeFiles/widechar_width.dir/widechar_width.cpp.o -c /build/source/base/widechar_width/widechar_width.cpp
Warning: supplying the --target x86_64-linux-gnu != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
In file included from <built-in>:500:
<command line>:6:9: error: '_LIBCPP_HARDENING_MODE' macro redefined [-Werror,-Wmacro-redefined]
    6 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
      |         ^
<command line>:1:9: note: previous definition is here
    1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_EXTENSIVE
      |         ^
1 error generated.
```
