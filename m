From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: fix linux build
Date: Fri, 30 Jan 2026 18:45:58 +0000
Message-ID: <485380.c3825145496@nixpkgs.nixlore.dev>
In-Reply-To: <485380@nixpkgs.nixlore.dev>
References: <485380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485380#issuecomment-3825145496
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ /tmp/nix-shell.xJTBcD/build/swift/bootstrapping0/bin/swiftc -c -o /tmp/nix-shell.xJTBcD/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o -I /tmp/nix-shell.xJTBcD/build/swift/bootstrapping0/bin/../lib -I /usr/lib -target x86_64-unknown-linux-gnu -module-name Basic -emit-module -emit-module-path /tmp/nix-shell.xJTBcD/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftmodule -parse-as-library /tmp/nix-shell.xJTBcD/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift /tmp/nix-shell.xJTBcD/src/swift/SwiftCompilerSources/Sources/Basic/Utils.swift -wmo -Xfrontend -validate-tbd-against-ir=none -Xfrontend -enable-experimental-cxx-interop -Xcc -std=c++17 -Xcc -UIBOutlet -Xcc -UIBAction -Xcc -UIBInspectable -Xfrontend -disable-implicit-string-processing-module-import -O -cross-module-optimization -Xcc -DNDEBUG -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/build/llvm/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/src/llvm-project/clang/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/build/llvm/tools/clang/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/src/swift/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/build/swift/SwiftCompilerSources/../include -I /tmp/nix-shell.xJTBcD/build/swift/bootstrapping1/SwiftCompilerSources
<unknown>:0: warning: the '-enable-experimental-cxx-interop' flag is deprecated; please pass '-cxx-interoperability-mode=' instead
<unknown>:0: note: Swift will maintain source compatibility for imported APIs based on the selected compatibility mode, so updating the Swift compiler will not change how APIs are imported
<unknown>:0: warning: libstdc++ not found for 'x86_64-unknown-linux-gnu'; C++ stdlib may be unavailable
<unknown>:0: warning: unable to perform implicit import of "_Concurrency" module: no such module found
/tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include/llvm/CAS/CASReference.h:12:2: note: in module 'LLVM_Utils' imported from /tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include/llvm/CAS/CASReference.h:12:
#include "llvm/ADT/ArrayRef.h"
 ^
/tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include/llvm/Support/type_traits.h:35:13: error: missing '#include <type_traits>'; 'is_class' must be defined before it is used
      !std::is_class<UnderlyingT>::value && // Filter conversion operators.
            ^
/tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:351:36: note: in instantiation of template class 'llvm::is_integral_or_enum<const void *>' requested here
  : std::integral_constant<bool, ((is_integral_or_enum<T>::value ||
                                   ^
/tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:368:18: note: in instantiation of template class 'llvm::hashing::detail::is_hashable_data<const void *>' requested here
std::enable_if_t<is_hashable_data<T>::value, T>
                 ^
/tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:560:63: note: while substituting deduced template arguments into function template 'get_hashable_data' [with T = const void *]
    buffer_ptr = combine_data(length, buffer_ptr, buffer_end, get_hashable_data(arg));
                                                              ^
/tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:608:17: note: in instantiation of function template specialization 'llvm::hashing::detail::hash_combine_recursive_helper::combine<const void *, const void *>' requested here
  return helper.combine(0, helper.buffer, helper.buffer + 64, args...);
                ^
/tmp/nix-shell.xJTBcD/src/swift/include/swift/Basic/SourceLoc.h:291:12: note: in instantiation of function template specialization 'llvm::hash_combine<const void *, const void *>' requested here
    return hash_combine(Val.Start.getOpaquePointerValue(),
           ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/type_traits:654:12: note: definition here is not reachable
    struct is_class
           ^
/tmp/nix-shell.xJTBcD/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift:13:8: error: could not build C module 'BasicBridging'
import BasicBridging
       ^
```
this is bad:

> unknown>:0: warning: libstdc++ not found for 'x86_64-unknown-linux-gnu'; C++ stdlib may be unavailable

If I add the gcc C++ headers with -isystem I seem to get a bit further:
```
$ /tmp/nix-shell.xJTBcD/build/swift/bootstrapping0/bin/swiftc -c -o /tmp/nix-shell.xJTBcD/build/swift/bootstrapping1/SwiftCompilerSources/Basic.o -I /tmp/nix-shell.xJTBcD/build/swift/bootstrapping0/bin/../lib -I /usr/lib -target x86_64-unknown-linux-gnu -module-name Basic -emit-module -emit-module-path /tmp/nix-shell.xJTBcD/build/swift/bootstrapping1/SwiftCompilerSources/Basic.swiftmodule -parse-as-library /tmp/nix-shell.xJTBcD/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift /tmp/nix-shell.xJTBcD/src/swift/SwiftCompilerSources/Sources/Basic/Utils.swift -wmo -Xfrontend -validate-tbd-against-ir=none -Xfrontend -enable-experimental-cxx-interop -Xcc -std=c++17 -Xcc -UIBOutlet -Xcc -UIBAction -Xcc -UIBInspectable -Xfrontend -disable-implicit-string-processing-module-import -O -cross-module-optimization -Xcc -DNDEBUG -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/src/llvm-project/llvm/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/build/llvm/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/src/llvm-project/clang/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/build/llvm/tools/clang/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/src/swift/include -Xcc -I -Xcc /tmp/nix-shell.xJTBcD/build/swift/SwiftCompilerSources/../include -I /tmp/nix-shell.xJTBcD/build/swift/bootstrapping1/SwiftCompilerSources -Xcc -isystem -Xcc /nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0
<unknown>:0: warning: the '-enable-experimental-cxx-interop' flag is deprecated; please pass '-cxx-interoperability-mode=' instead
<unknown>:0: note: Swift will maintain source compatibility for imported APIs based on the selected compatibility mode, so updating the Swift compiler will not change how APIs are imported
<unknown>:0: warning: unable to perform implicit import of "_Concurrency" module: no such module found
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:1690:7: error: 'std::variant::swap' from module 'std' is not present in definition of 'variant<_Types...>' in module 'LLVM_Utils.ADT.DenseMapInfo'
      swap(variant& __rhs)
      ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:1690:7: note: declaration of 'swap' does not match
      swap(variant& __rhs)
      ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:348:29: error: 'std::__detail::__variant::_Traits' has different definitions in different modules; first difference is definition in module 'LLVM_Utils.ADT.DenseMapInfo' found data member '_S_copy_ctor' with an initializer
      static constexpr bool _S_copy_ctor =
                            ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:348:29: note: but in 'std' found data member '_S_copy_ctor' with a different initializer
      static constexpr bool _S_copy_ctor =
                            ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:1927:5: error: 'std::visit' has different definitions in different modules; definition in module 'std' first difference is function body
    visit(_Visitor&& __visitor, _Variants&&... __variants)
    ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:1927:5: note: but in 'LLVM_Utils.ADT.DenseMapInfo' found a different body
    visit(_Visitor&& __visitor, _Variants&&... __variants)
    ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:454:20: error: 'std::__detail::__variant::__never_valueless' has different definitions in different modules; definition in module 'std' first difference is function body
    constexpr bool __never_valueless()
                   ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/variant:454:20: note: but in 'LLVM_Utils.ADT.DenseMapInfo' found a different body
    constexpr bool __never_valueless()
                   ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/mutex:700:5: error: 'std::lock' has different definitions in different modules; definition in module 'LLVM_Utils.Support.FileCollector' first difference is function body
    lock(_L1& __l1, _L2& __l2, _L3&... __l3)
    ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/mutex:700:5: note: but in 'std' found a different body
    lock(_L1& __l1, _L2& __l2, _L3&... __l3)
    ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/mutex:586:7: error: 'std::__detail::__try_lock_impl' has different definitions in different modules; definition in module 'LLVM_Utils.Support.FileCollector' first difference is function body
      __try_lock_impl(_L0& __l0, _Lockables&... __lockables)
      ^
/nix/store/mjf8jlq9grydcdvyw6hb063x5c34g5gf-gcc-15.2.0/include/c++/15.2.0/mutex:586:7: note: but in 'std' found a different body
      __try_lock_impl(_L0& __l0, _Lockables&... __lockables)
      ^
```There are a few interesting upstream issues I'm reading through.
