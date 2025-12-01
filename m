From: "l-raider" <l-raider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: deadbeef
Date: Mon, 01 Dec 2025 02:06:19 +0000
Message-ID: <466710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466710
X-GitHub-Login: l-raider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Just upgraded from 25.05 to 25.11, had to disable the "deadbeef" package as it fail to build on 25.11.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/build/315276376

### Relevant log output
```console
/build/src/swift/include/swift/SIL/SILInstruction.h:1150:17: warning: 'offsetof' on non-standard-layout type 'NonSingleValueInstruction' [-Winvalid-offsetof]
 1150 |                 offsetof(NonSingleValueInstruction, kind),
      |                 ^                                   ~~~~
/nix/store/sqlnjj8c3n3si3sjnadhdbcwgrk97g2w-clang-wrapper-21.1.2/resource-root/include/__stddef_offsetof.h:16:24: note: expanded from macro 'offsetof'
   16 | #define offsetof(t, d) __builtin_offsetof(t, d)
      |                        ^                     ~
7 warnings generated.
[1183/1339] Linking CXX static library lib/libSourceKitSwiftLang.a
[1184/1339] Generating /build/build/swift/bootstrapping0/lib/swift/linux/Swift.swiftmodule/x86_64-unknown-linux-gnu.swiftmodule
/build/src/swift/stdlib/public/core/SIMDVector.swift:63:17: warning: protocol 'SIMDScalar' should be declared to refine 'Decodable' due to a same-type constraint on 'Self'
public protocol SIMDScalar {
                ^
/build/src/swift/stdlib/public/core/SIMDVector.swift:63:17: warning: protocol 'SIMDScalar' should be declared to refine 'Encodable' due to a same-type constraint on 'Self'
public protocol SIMDScalar {
                ^
/build/src/swift/stdlib/public/core/SIMDVector.swift:63:17: warning: protocol 'SIMDScalar' should be declared to refine 'Hashable' due to a same-type constraint on 'Self'
public protocol SIMDScalar {
                ^
[1185/1339] Compiling /build/build/swift/bootstrapping0/stdlib/public/core/LINUX/x86_64/Swift.o
/build/src/swift/stdlib/public/core/SIMDVector.swift:63:17: warning: protocol 'SIMDScalar' should be declared to refine 'Decodable' due to a same-type constraint on 'Self'
public protocol SIMDScalar {
                ^
/build/src/swift/stdlib/public/core/SIMDVector.swift:63:17: warning: protocol 'SIMDScalar' should be declared to refine 'Encodable' due to a same-type constraint on 'Self'
public protocol SIMDScalar {
                ^
/build/src/swift/stdlib/public/core/SIMDVector.swift:63:17: warning: protocol 'SIMDScalar' should be declared to refine 'Hashable' due to a same-type constraint on 'Self'
public protocol SIMDScalar {
                ^
[1186/1339] Building C object stdlib/public/core/CMakeFiles/swiftCore-bootstrapping0.dir/__/__/linker-support/magic-symbols-for-install-name.c.o
[1187/1339] Linking CXX shared library bootstrapping0/lib/swift/linux/libswiftCore.so
clang-16-unwrapped: warning: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
[1188/1339] Building swift module Basic
FAILED: bootstrapping1/SwiftCompilerSources/Basic.o /build/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o
cd /build/src/swift/SwiftCompilerSources && /build/build/swift/bootstrapping0/bin/swiftc -c -o /build/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o -I /build/build/swift/bootstrapping0/bin/../lib -I /usr/lib -target x86_64-unknown-linux-gnu -module-name Basic -emit-module -emit-module-path /build/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftmodule -parse-as-library /build/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift /build/src/swift/SwiftCompilerSources/Sources/Basic/Utils.swift -wmo -Xfrontend -validate-tbd-against-ir=none -Xfrontend -enable-experimental-cxx-interop -Xcc -std=c++17 -Xcc -UIBOutlet -Xcc -UIBAction -Xcc -UIBInspectable -Xfrontend -disable-implicit-string-processing-module-import -O -cross-module-optimization -Xcc -DNDEBUG -Xcc -I -Xcc /build/src/llvm-project/llvm/include -Xcc -I -Xcc /build/build/llvm/include -Xcc -I -Xcc /build/src/llvm-project/clang/include -Xcc -I -Xcc /build/build/llvm/tools/clang/include -Xcc -I -Xcc /build/src/swift/include -Xcc -I -Xcc /build/build/swift/SwiftCompilerSources/../include -I /build/build/swift/bootstrapping1/SwiftCompilerSources
<unknown>:0: warning: the '-enable-experimental-cxx-interop' flag is deprecated; please pass '-cxx-interoperability-mode=' instead
<unknown>:0: note: Swift will maintain source compatibility for imported APIs based on the selected compatibility mode, so updating the Swift compiler will not change how APIs are imported
<unknown>:0: warning: libstdc++ not found for 'x86_64-unknown-linux-gnu'; C++ stdlib may be unavailable
<unknown>:0: warning: unable to perform implicit import of "_Concurrency" module: no such module found
/build/src/llvm-project/llvm/include/llvm/CAS/CASReference.h:12:2: note: in module 'LLVM_Utils' imported from /build/src/llvm-project/llvm/include/llvm/CAS/CASReference.h:12:
#include "llvm/ADT/ArrayRef.h"
 ^
/build/src/llvm-project/llvm/include/llvm/Support/type_traits.h:35:13: error: missing '#include <type_traits>'; 'is_class' must be defined before it is used
      !std::is_class<UnderlyingT>::value && // Filter conversion operators.
            ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:351:36: note: in instantiation of template class 'llvm::is_integral_or_enum<const void *>' requested here
  : std::integral_constant<bool, ((is_integral_or_enum<T>::value ||
                                   ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:368:18: note: in instantiation of template class 'llvm::hashing::detail::is_hashable_data<const void *>' requested here
std::enable_if_t<is_hashable_data<T>::value, T>
                 ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:560:63: note: while substituting deduced template arguments into function template 'get_hashable_data' [with T = const void *]
    buffer_ptr = combine_data(length, buffer_ptr, buffer_end, get_hashable_data(arg));
                                                              ^
/build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:608:17: note: in instantiation of function template specialization 'llvm::hashing::detail::hash_combine_recursive_helper::combine<const void *, const void *>' requested here
  return helper.combine(0, helper.buffer, helper.buffer + 64, args...);
                ^
/build/src/swift/include/swift/Basic/SourceLoc.h:291:12: note: in instantiation of function template specialization 'llvm::hash_combine<const void *, const void *>' requested here
    return hash_combine(Val.Start.getOpaquePointerValue(),
           ^
/nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/include/c++/14.3.0/type_traits:635:12: note: definition here is not reachable
    struct is_class
           ^
/build/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift:13:8: error: could not build C module 'BasicBridging'
import BasicBridging
       ^
ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/insrscp4rqk4gqr4k1acsqbg551cm76m-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6i4r5c15sjf175kc9iav84z43y0p4s1p-swift-5.10.1
         /nix/store/d70am86gnwslmhah17vsxdwanah7bm2x-swift-5.10.1-doc
         /nix/store/f5y744sh1caiwq1h689my11v83k87b5x-swift-5.10.1-lib
         /nix/store/irryx7pzm9fs7rbhhh25lv00k1jvhynm-swift-5.10.1-man
         /nix/store/zaim8qrl9hdrgxzx33pi6k7xm2xz17xb-swift-5.10.1-dev
error: Cannot build '/nix/store/insrscp4rqk4gqr4k1acsqbg551cm76m-swift-5.10.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6i4r5c15sjf175kc9iav84z43y0p4s1p-swift-5.10.1
         /nix/store/d70am86gnwslmhah17vsxdwanah7bm2x-swift-5.10.1-doc
         /nix/store/f5y744sh1caiwq1h689my11v83k87b5x-swift-5.10.1-lib
         /nix/store/irryx7pzm9fs7rbhhh25lv00k1jvhynm-swift-5.10.1-man
         /nix/store/zaim8qrl9hdrgxzx33pi6k7xm2xz17xb-swift-5.10.1-dev
error: Cannot build '/nix/store/zr28343js993pm130gq0026zvka2dsa1-swift-wrapper-5.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2x50gvw3sjxdjwzldpxf8i4ihymzj36v-swift-wrapper-5.10.1-man
         /nix/store/ijmjryl23y52xp7pz5mld8g3m0zbvdix-swift-wrapper-5.10.1
error: Cannot build '/nix/store/9bfv6wab0kjwdiqssfl5i3b8jp3sxwpj-swift-corelibs-libdispatch-5.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6afyz21qns4hqxs4f2i95f8dgjcz8xq7-swift-corelibs-libdispatch-5.10.1-man
         /nix/store/6ll0azi2lbvyk060b8aa98gimzih1qb0-swift-corelibs-libdispatch-5.10.1
         /nix/store/q2yna8h02vr7zdpiixdkljyvd4qz9vs7-swift-corelibs-libdispatch-5.10.1-dev
error: Cannot build '/nix/store/v3sckc4sn1nb1ayzs1pplr699zfwfrb9-deadbeef-1.10.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qa1qsfcszyb5z81238ygbyjvdnc653v7-deadbeef-1.10.0
error: Cannot build '/nix/store/ngqjvhh86qqvcm2mn33ip2ab32q57sh6-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qpgz12gl4cda004smnvgqpjdiwjbq1nl-system-path
error: Cannot build '/nix/store/5aav2iygjlibzybn1a0spnl9zngly05v-nixos-system-gpc-25.11.461.9561691c9f45.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2cwyzsc347d7897wlapaxk9hqyhcrwjn-nixos-system-gpc-25.11.461.9561691c9f45
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.461.9561691c9f45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/cx5yp6zfm9gvr86gbljszp2qi73x7hxc-nixos-25.11/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/466710
