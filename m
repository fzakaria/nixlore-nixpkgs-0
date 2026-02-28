From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: clickhouse 26.2.1.1139-stable
Date: Sat, 28 Feb 2026 00:07:10 +0000
Message-ID: <495034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495034
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

ClickHouse 26.2.1.1139-stable fails to build with the attached error (after changing to `llvmPackages_21`).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
clickhouse> [229/235] Building CXX object lib/xray/CMakeFiles/RTXray.x86_64.dir/xray_log_interface.cpp.o
clickhouse> Warning: supplying the --target x86_64-linux-gnu != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clickhouse> [230/235] Building CXX object lib/xray/CMakeFiles/RTXray.x86_64.dir/xray_init.cpp.o
clickhouse> FAILED: [code=1] lib/xray/CMakeFiles/RTXray.x86_64.dir/xray_init.cpp.o
clickhouse> /nix/store/y8xj70yyzsml4z3aa5gsn9pvpx4za1py-clang-wrapper-21.1.8/bin/clang++ --target=x86_64-linux-gnu --sysroot=/build/source/cmake/linux/../../contrib/sysroot/linux-x86_64/x86_64-linux-gnu/libc -DSANITIZER_COMMON_NO_REDEFINE_BUILTINS -DXRAY_HAS_EXCEPTIONS=1 -DXRAY_SUPPORTED=1 -I/build/source/contrib/llvm-project/compiler-rt/lib/xray/.. -I/build/source/contrib/llvm-project/compiler-rt/lib/xray/../../include --gcc-toolchain=/build/source/cmake/linux/../../contrib/sysroot/linux-x86_64 -Wall -Wno-unused-parameter -O3 -DNDEBUG -std=c++17 -m64 -isystem /build/source/contrib/llvm-project/compiler-rt/../libcxx/include -fPIC -fno-builtin -fno-exceptions -fomit-frame-pointer -funwind-tables -fno-stack-protector -fno-sanitize=safe-stack -fvisibility=hidden -fno-lto -Wthread-safety -Wthread-safety-reference -Wthread-safety-beta -O3 -gline-tables-only -Wno-gnu -Wno-variadic-macros -Wno-c99-extensions -ftrivial-auto-var-init=pattern -Wno-format -fno-rtti -MD -MT lib/xray/CMakeFiles/RTXray.x86_64.dir/xray_init.cpp.o -MF lib/xray/CMakeFiles/RTXray.x86_64.dir/xray_init.cpp.o.d -o lib/xray/CMakeFiles/RTXray.x86_64.dir/xray_init.cpp.o -c /build/source/contrib/llvm-project/compiler-rt/lib/xray/xray_init.cpp
clickhouse> Warning: supplying the --target x86_64-linux-gnu != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/lib/xray/xray_init.cpp:20:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/lib/xray/xray_allocator.h:29:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/lib/xray/xray_utils.h:20:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/utility:291:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/compare:171:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/cmath:331:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/math.h:304:
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:38:7: error: no member named 'abs' in namespace 'std'; did you mean 'std::__math::abs'?
clickhouse>    38 | using std::abs;
clickhouse>       |       ^~~~~
clickhouse> /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/__math/abs.h:39:52: note: 'std::__math::abs' declared here
clickhouse>    39 | [[__nodiscard__]] _LIBCPP_HIDE_FROM_ABI inline int abs(int __x) _NOEXCEPT {
clickhouse>       |                                                    ^
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/lib/xray/xray_init.cpp:20:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/lib/xray/xray_allocator.h:29:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/lib/xray/xray_utils.h:20:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/utility:291:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/compare:171:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/cmath:331:
clickhouse> In file included from /build/source/contrib/llvm-project/compiler-rt/../libcxx/include/math.h:304:
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:39:12: error: no member named 'acos' in namespace 'std'
clickhouse>    39 | using std::acos;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:40:12: error: no member named 'asin' in namespace 'std'
clickhouse>    40 | using std::asin;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:41:12: error: no member named 'atan' in namespace 'std'
clickhouse>    41 | using std::atan;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:42:12: error: no member named 'atan2' in namespace 'std'
clickhouse>    42 | using std::atan2;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:43:12: error: no member named 'cos' in namespace 'std'
clickhouse>    43 | using std::cos;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:44:12: error: no member named 'sin' in namespace 'std'
clickhouse>    44 | using std::sin;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:45:12: error: no member named 'tan' in namespace 'std'
clickhouse>    45 | using std::tan;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:46:12: error: no member named 'cosh' in namespace 'std'
clickhouse>    46 | using std::cosh;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:47:12: error: no member named 'sinh' in namespace 'std'
clickhouse>    47 | using std::sinh;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:48:12: error: no member named 'tanh' in namespace 'std'
clickhouse>    48 | using std::tanh;
clickhouse>       |       ~~~~~^
clickhouse> /nix/store/sca0pf46jmxva40qahkcwys5c1lvk6n2-gcc-15.2.0/include/c++/15.2.0/math.h:49:7: error: no member named 'exp' in namespace 'std'; did you mean 'std::__math::exp'?
clickhouse>    49 | using std::exp;
clickhouse>       |       ^~~~~
```

### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@thevar1able 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495034
