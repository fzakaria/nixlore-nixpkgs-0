From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: fix darwin build
Date: Fri, 30 Jan 2026 13:52:39 +0000
Message-ID: <485174.c3823875664@nixpkgs.nixlore.dev>
In-Reply-To: <485174@nixpkgs.nixlore.dev>
References: <485174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485174#issuecomment-3823875664
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Contingent on my current build passing I'm happy with this. I assume the Linux issue you hit was #462451 again?

I'm not sure those existing issues quote the exact same error, but it's the same as what's currently failing on hydra:

https://cache.nixos.org/log/fmb75d6z1ziwmfcdplkj6w2xdz4mrhbp-swift-5.10.1.drv
```
FAILED: lib/Support/CMakeFiles/LLVMSupport.dir/Base64.cpp.o
/nix/store/6n5r46icm0bl55s9p5z2zgcv93m39r5l-clang-wrapper-21.1.8/bin/clang++ -DGTEST_HAS_RTTI=0 -D_GNU_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/build/llvm/lib/Support -
I/build/src/llvm-project/llvm/lib/Support -I/build/build/llvm/include -I/build/src/llvm-project/llvm/include -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -Werror=unguarded-availa
bility-new -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -pedantic -Wno-long-long -Wc++98-compat-extra-semi -Wimplicit-fallthrough -Wcovered-switch-default -Wno-noexc
ept-type -Wnon-virtual-dtor -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wstring-conversion -Wmisleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -
Werror=global-constructors -O3 -DNDEBUG -std=c++17  -fno-exceptions -fno-rtti -MD -MT lib/Support/CMakeFiles/LLVMSupport.dir/Base64.cpp.o -MF lib/Support/CMakeFiles/LLVMSupport.dir/Base64.cpp.o.d -o lib/Support/CM
akeFiles/LLVMSupport.dir/Base64.cpp.o -c /build/src/llvm-project/llvm/lib/Support/Base64.cpp
In file included from /build/src/llvm-project/llvm/lib/Support/Base64.cpp:10:
In file included from /build/src/llvm-project/llvm/include/llvm/Support/Base64.h:16:
In file included from /build/src/llvm-project/llvm/include/llvm/Support/Error.h:17:
/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:109:62: error: use of undeclared identifier 'uint64_t'
  109 |     std::conditional_t<sizeof(T) < 4 && sizeof(void *) >= 8, uint64_t,
      |                                                              ^~~~~~~~
```
