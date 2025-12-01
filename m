From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deadbeef
Date: Mon, 01 Dec 2025 10:30:00 +0000
Message-ID: <466710.c3595787686@nixpkgs.nixlore.dev>
In-Reply-To: <466710@nixpkgs.nixlore.dev>
References: <466710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466710#issuecomment-3595787686
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after some very wishful testing just adding a couple extra libs, which didn't do anything :sob:, I've determined this is an overall swift issue. `swift-corelibs-libdispatch` itself doesn't build either. (and technically the error trace shows this too, but I was optimistic)
```nix
         /nix/store/zaim8qrl9hdrgxzx33pi6k7xm2xz17xb-swift-5.10.1-dev
       Last 25 log lines:
       > /build/src/llvm-project/llvm/include/llvm/Support/type_traits.h:35:13: error: missing '#include <type_traits>'; 'is_class' must be defined before it is used
       >       !std::is_class<UnderlyingT>::value && // Filter conversion operators.
       >             ^
       > /build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:351:36: note: in instantiation of template class 'llvm::is_integral_or_enum<const void *>' requested here
       >   : std::integral_constant<bool, ((is_integral_or_enum<T>::value ||
       >                                    ^
       > /build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:368:18: note: in instantiation of template class 'llvm::hashing::detail::is_hashable_data<const void *>' requested here
       > std::enable_if_t<is_hashable_data<T>::value, T>
       >                  ^
       > /build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:560:63: note: while substituting deduced template arguments into function template 'get_hashable_data' [with T = const void *]
       >     buffer_ptr = combine_data(length, buffer_ptr, buffer_end, get_hashable_data(arg));
       >                                                               ^
       > /build/src/llvm-project/llvm/include/llvm/ADT/Hashing.h:608:17: note: in instantiation of function template specialization 'llvm::hashing::detail::hash_combine_recursive_helper::combine<const void *, const void *>' requested here
       >   return helper.combine(0, helper.buffer, helper.buffer + 64, args...);
       >                 ^
       > /build/src/swift/include/swift/Basic/SourceLoc.h:291:12: note: in instantiation of function template specialization 'llvm::hash_combine<const void *, const void *>' requested here
       >     return hash_combine(Val.Start.getOpaquePointerValue(),
       >            ^
       > /nix/store/kzq78n13l8w24jn8bx4djj79k5j717f1-gcc-14.3.0/include/c++/14.3.0/type_traits:635:12: note: definition here is not reachable
       >     struct is_class
       >            ^
       > /build/src/swift/SwiftCompilerSources/Sources/Basic/SourceLoc.swift:13:8: error: could not build C module 'BasicBridging'
       > import BasicBridging
       >        ^
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/33m904x85vrh1lmpdyn1nr8qi7z6096n-swift-5.10.1.drv
error: Cannot build '/nix/store/hlihky6n08d0cr2cnr19qjdixzwggfw5-swift-wrapper-5.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2x50gvw3sjxdjwzldpxf8i4ihymzj36v-swift-wrapper-5.10.1-man
         /nix/store/ijmjryl23y52xp7pz5mld8g3m0zbvdix-swift-wrapper-5.10.1
error: Cannot build '/nix/store/56f7s358cjwgp88qi7gb43niyqrz95fr-swift-corelibs-libdispatch-5.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6afyz21qns4hqxs4f2i95f8dgjcz8xq7-swift-corelibs-libdispatch-5.10.1-man
         /nix/store/6ll0azi2lbvyk060b8aa98gimzih1qb0-swift-corelibs-libdispatch-5.10.1
         /nix/store/q2yna8h02vr7zdpiixdkljyvd4qz9vs7-swift-corelibs-libdispatch-5.10.1-dev
```
which looks like another instance of https://github.com/NixOS/nixpkgs/issues/462451 to me
